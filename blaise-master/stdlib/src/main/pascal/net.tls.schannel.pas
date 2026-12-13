{
  Blaise - An Object Pascal Compiler
  SPDX-License-Identifier: Apache-2.0 WITH Swift-exception
  Licensed under the Apache License v2.0 with Runtime Library Exception.
}

unit Net.Tls.SChannel;

{ Native Windows SChannel TLS provider (client-side, zero external OpenSSL DLLs).
  Lazy-loads secur32.dll via LoadLibraryA / GetProcAddress only when the first
  TLS context is created, so programs that do not initiate TLS carry zero
  secur32.dll static import or runtime overhead.

  Blaise strings are 0-based. }

interface

uses
  SysUtils, Net.Tls.Provider;

type
  TSChannelConn = class(TTlsConn)
  private
    FHostName: string;
    FVerify: Boolean;
    FCredLow: UInt64;
    FCredHigh: UInt64;
    FCtxtLow: UInt64;
    FCtxtHigh: UInt64;
    FHaveCred: Boolean;
    FHaveCtxt: Boolean;
    FHeaderSz: UInt32;
    FTrailerSz: UInt32;
    FMaxMsgSz: UInt32;
    FInBuf: PChar;
    FInLen: Int64;
    FInCap: Int64;
    FDecBuf: PChar;
    FDecLen: Int64;
    FDecOff: Int64;
    FDecCap: Int64;
    function SendAllRaw(P: Pointer; Len: Int64): Boolean;
    function RecvChunk: Int64;
    procedure AppendIn(P: Pointer; Len: Int64);
    procedure ConsumeIn(N: Int64);
    procedure SetDecrypted(P: Pointer; Len: Int64);
  public
    constructor CreateSChannel(AFd: Int; const AHostName: string; AVerify: Boolean);
    destructor Destroy; override;
    function Handshake: Boolean; override;
    function Read(AMaxBytes: Int): string; override;
    function Write(const AData: string): Boolean; override;
    procedure Close; override;
  end;

  TSChannelContext = class(TTlsContext)
  private
    FVerify: Boolean;
  public
    constructor CreateSChannel(AVerify: Boolean);
    function NewConn(AFd: Int; const AHostName: string): TTlsConn; override;
    function TrustCertFile(const APemPath: string): Boolean; override;
  end;

  TSChannelProvider = class(TTlsProvider)
  public
    constructor Create;
    function CreateClientContext(const AVerify: Boolean): TTlsContext; override;
    function CreateServerContext(const ACertPemPath, AKeyPemPath: string): TTlsContext; override;
  end;

{ Install TSChannelProvider as GTlsProvider (when nil, or always if AForce=True). }
procedure InstallSChannelProvider(AForce: Boolean = False);

implementation

uses
  async.io;

const
  SECPKG_CRED_OUTBOUND            = 2;
  SECURITY_NATIVE_DREP            = $00000010;
  SCHANNEL_CRED_VERSION           = 4;
  SCH_CRED_MANUAL_CRED_VALIDATION = $00000008;
  SCH_CRED_NO_DEFAULT_CREDS       = $00000010;
  SCH_USE_STRONG_CRYPTO           = $00400000;
  SCHANNEL_SHUTDOWN               = 1;

  ISC_REQ_REPLAY_DETECT           = $00000004;
  ISC_REQ_SEQUENCE_DETECT         = $00000008;
  ISC_REQ_CONFIDENTIALITY         = $00000010;
  ISC_REQ_ALLOCATE_MEMORY         = $00000100;
  ISC_REQ_STREAM                  = $00008000;
  ISC_REQ_MANUAL_CRED_VALIDATION  = $00080000;

  SECBUFFER_VERSION               = 0;
  SECBUFFER_EMPTY                 = 0;
  SECBUFFER_DATA                  = 1;
  SECBUFFER_TOKEN                 = 2;
  SECBUFFER_EXTRA                 = 5;
  SECBUFFER_STREAM_TRAILER        = 6;
  SECBUFFER_STREAM_HEADER         = 7;

  SECPKG_ATTR_STREAM_SIZES        = 4;

  SEC_E_OK                        = UInt32($00000000);
  SEC_I_CONTINUE_NEEDED           = UInt32($00090312);
  SEC_I_CONTEXT_EXPIRED           = UInt32($00090317);
  SEC_E_INCOMPLETE_MESSAGE        = UInt32($80090318);
  SEC_I_RENEGOTIATE               = UInt32($00090321);

type
  TSecHandle = record
    dwLower: UInt64;
    dwUpper: UInt64;
  end;

  TSecBuffer = record
    cbBuffer: UInt32;
    BufferType: UInt32;
    pvBuffer: Pointer;
  end;
  PSecBuffer = ^TSecBuffer;

  TSecBufferDesc = record
    ulVersion: UInt32;
    cBuffers: UInt32;
    pBuffers: Pointer;
  end;

  TSecPkgContextStreamSizes = record
    cbHeader: UInt32;
    cbTrailer: UInt32;
    cbMaximumMessage: UInt32;
    cBuffers: UInt32;
    cbBlockSize: UInt32;
  end;

  TSChannelCred = record
    dwVersion: UInt32;
    cCreds: UInt32;
    paCred: Pointer;
    hRootStore: Pointer;
    cMappers: UInt32;
    Pad0: UInt32;
    aphMappers: Pointer;
    cSupportedAlgs: UInt32;
    Pad1: UInt32;
    palgSupportedAlgs: Pointer;
    grbitEnabledProtocols: UInt32;
    dwMinimumCipherStrength: UInt32;
    dwMaximumCipherStrength: UInt32;
    dwSessionLifespan: UInt32;
    dwFlags: UInt32;
    dwCredFormat: UInt32;
  end;

  TFnAcquireCredentialsHandleW = function(APrincipal, APackage: Pointer;
    ACredUse: UInt32; ALogonId, AAuthData, AGetKeyFn, AGetKeyArg,
    ACred, AExpiry: Pointer): Int64; cdecl;
  TFnFreeCredentialsHandle = function(ACred: Pointer): Int64; cdecl;
  TFnInitializeSecurityContextW = function(ACred, ACtxt, ATargetName: Pointer;
    AContextReq, AReserved1, ATargetDataRep: UInt32;
    AInput: Pointer; AReserved2: UInt32;
    ANewCtxt, AOutput, AContextAttr, AExpiry: Pointer): Int64; cdecl;
  TFnDeleteSecurityContext = function(ACtxt: Pointer): Int64; cdecl;
  TFnQueryContextAttributesW = function(ACtxt: Pointer; AAttr: UInt32;
    ABuf: Pointer): Int64; cdecl;
  TFnEncryptMessage = function(ACtxt: Pointer; AFQOP: UInt32;
    AMessage: Pointer; AMsgSeqNo: UInt32): Int64; cdecl;
  TFnDecryptMessage = function(ACtxt: Pointer; AMessage: Pointer;
    AMsgSeqNo: UInt32; APFQOP: Pointer): Int64; cdecl;
  TFnApplyControlToken = function(ACtxt, AInput: Pointer): Int64; cdecl;
  TFnFreeContextBuffer = function(ABuf: Pointer): Int64; cdecl;

  PWordArray = ^UInt16;

{$IFDEF WINDOWS}
function sc_LoadLibraryA(AName: PChar): Pointer;
  external 'kernel32' name 'LoadLibraryA';
function sc_GetProcAddress(AMod: Pointer; AName: PChar): Pointer;
  external 'kernel32' name 'GetProcAddress';
{$ENDIF}

var
  GSChannelLoaded: Boolean;
  GSChannelMod: Pointer;
  c_AcquireCredentialsHandleW: TFnAcquireCredentialsHandleW;
  c_FreeCredentialsHandle: TFnFreeCredentialsHandle;
  c_InitializeSecurityContextW: TFnInitializeSecurityContextW;
  c_DeleteSecurityContext: TFnDeleteSecurityContext;
  c_QueryContextAttributesW: TFnQueryContextAttributesW;
  c_EncryptMessage: TFnEncryptMessage;
  c_DecryptMessage: TFnDecryptMessage;
  c_ApplyControlToken: TFnApplyControlToken;
  c_FreeContextBuffer: TFnFreeContextBuffer;

procedure ZeroBytes(P: Pointer; Size: Int64);
var
  B: PChar;
  I: Int64;
begin
  B := PChar(P);
  for I := 0 to Size - 1 do
    B[I] := 0;
end;

procedure CopyBytes(Dst, Src: Pointer; Size: Int64);
var
  D, S: PChar;
  I: Int64;
begin
  if Size <= 0 then Exit;
  D := PChar(Dst);
  S := PChar(Src);
  for I := 0 to Size - 1 do
    D[I] := S[I];
end;

procedure WriteWideWord(W: PChar; Idx: Int64; Val: UInt16);
begin
  W[Idx * 2] := Val and $FF;
  W[Idx * 2 + 1] := (Val shr 8) and $FF;
end;

function AllocWideZ(const AU8: string): Pointer;
var
  SLen, I, MaxW, OutIdx, CP: Int64;
  S, W: PChar;
  B0, B1, B2, B3: Int64;
begin
  SLen := Length(AU8);
  MaxW := SLen + 1;
  Result := GetMem(MaxW * 2);
  W := PChar(Result);
  S := PChar(AU8);
  I := 0;
  OutIdx := 0;
  while I < SLen do
  begin
    B0 := S[I];
    if B0 < 128 then
    begin
      WriteWideWord(W, OutIdx, UInt16(B0));
      Inc(OutIdx);
      Inc(I);
    end
    else if ((B0 and $E0) = $C0) and (I + 1 < SLen) then
    begin
      B1 := S[I + 1] and $3F;
      CP := ((B0 and $1F) shl 6) or B1;
      WriteWideWord(W, OutIdx, UInt16(CP));
      Inc(OutIdx);
      I := I + 2;
    end
    else if ((B0 and $F0) = $E0) and (I + 2 < SLen) then
    begin
      B1 := S[I + 1] and $3F;
      B2 := S[I + 2] and $3F;
      CP := ((B0 and $0F) shl 12) or (B1 shl 6) or B2;
      WriteWideWord(W, OutIdx, UInt16(CP));
      Inc(OutIdx);
      I := I + 3;
    end
    else if ((B0 and $F8) = $F0) and (I + 3 < SLen) then
    begin
      B1 := S[I + 1] and $3F;
      B2 := S[I + 2] and $3F;
      B3 := S[I + 3] and $3F;
      CP := (((B0 and $07) shl 18) or (B1 shl 12) or (B2 shl 6) or B3) - $10000;
      WriteWideWord(W, OutIdx, UInt16($D800 or (CP shr 10)));
      Inc(OutIdx);
      WriteWideWord(W, OutIdx, UInt16($DC00 or (CP and $3FF)));
      Inc(OutIdx);
      I := I + 4;
    end
    else
    begin
      WriteWideWord(W, OutIdx, UInt16(B0));
      Inc(OutIdx);
      Inc(I);
    end;
  end;
  WriteWideWord(W, OutIdx, 0);
end;

procedure EnsureSChannelLoaded;
begin
  if GSChannelLoaded then Exit;
  {$IFDEF WINDOWS}
  GSChannelMod := sc_LoadLibraryA(PChar('secur32.dll'));
  if GSChannelMod = nil then
    raise ETlsUnavailable.Create('SChannel TLS failed: cannot load secur32.dll');
  c_AcquireCredentialsHandleW := TFnAcquireCredentialsHandleW(sc_GetProcAddress(GSChannelMod, PChar('AcquireCredentialsHandleW')));
  c_FreeCredentialsHandle := TFnFreeCredentialsHandle(sc_GetProcAddress(GSChannelMod, PChar('FreeCredentialsHandle')));
  c_InitializeSecurityContextW := TFnInitializeSecurityContextW(sc_GetProcAddress(GSChannelMod, PChar('InitializeSecurityContextW')));
  c_DeleteSecurityContext := TFnDeleteSecurityContext(sc_GetProcAddress(GSChannelMod, PChar('DeleteSecurityContext')));
  c_QueryContextAttributesW := TFnQueryContextAttributesW(sc_GetProcAddress(GSChannelMod, PChar('QueryContextAttributesW')));
  c_EncryptMessage := TFnEncryptMessage(sc_GetProcAddress(GSChannelMod, PChar('EncryptMessage')));
  c_DecryptMessage := TFnDecryptMessage(sc_GetProcAddress(GSChannelMod, PChar('DecryptMessage')));
  c_ApplyControlToken := TFnApplyControlToken(sc_GetProcAddress(GSChannelMod, PChar('ApplyControlToken')));
  c_FreeContextBuffer := TFnFreeContextBuffer(sc_GetProcAddress(GSChannelMod, PChar('FreeContextBuffer')));
  if (not Assigned(c_AcquireCredentialsHandleW)) or (not Assigned(c_FreeCredentialsHandle)) or
     (not Assigned(c_InitializeSecurityContextW)) or (not Assigned(c_DeleteSecurityContext)) or
     (not Assigned(c_QueryContextAttributesW)) or (not Assigned(c_EncryptMessage)) or
     (not Assigned(c_DecryptMessage)) or (not Assigned(c_ApplyControlToken)) or
     (not Assigned(c_FreeContextBuffer)) then
    raise ETlsUnavailable.Create('SChannel TLS failed: required SSPI exports missing from secur32.dll');
  GSChannelLoaded := True;
  {$ELSE}
  raise ETlsUnavailable.Create('SChannel TLS is only available on Windows');
  {$ENDIF}
end;

{ TSChannelConn }

constructor TSChannelConn.CreateSChannel(AFd: Int; const AHostName: string; AVerify: Boolean);
begin
  inherited CreateBase(AFd, False);
  FHostName := AHostName;
  FVerify := AVerify;
  FCredLow := 0;
  FCredHigh := 0;
  FCtxtLow := 0;
  FCtxtHigh := 0;
  FHaveCred := False;
  FHaveCtxt := False;
  FHeaderSz := 0;
  FTrailerSz := 0;
  FMaxMsgSz := 16384;
  FInBuf := nil;
  FInLen := 0;
  FInCap := 0;
  FDecBuf := nil;
  FDecLen := 0;
  FDecOff := 0;
  FDecCap := 0;
end;

destructor TSChannelConn.Destroy;
begin
  Self.Close();
  if FInBuf <> nil then
  begin
    FreeMem(FInBuf);
    FInBuf := nil;
  end;
  if FDecBuf <> nil then
  begin
    FreeMem(FDecBuf);
    FDecBuf := nil;
  end;
  inherited Destroy();
end;

function TSChannelConn.SendAllRaw(P: Pointer; Len: Int64): Boolean;
var
  Off, Sent: Int64;
  B: PChar;
begin
  Off := 0;
  B := PChar(P);
  while Off < Len do
  begin
    Sent := FiberSendT(FFd, B + Off, Len - Off, FIoTimeoutMs);
    if Sent <= 0 then
      Exit(False);
    Off := Off + Sent;
  end;
  Result := True;
end;

function TSChannelConn.RecvChunk: Int64;
const
  CHUNK = 16384;
var
  Tmp: Pointer;
begin
  Tmp := GetMem(CHUNK);
  try
    Result := FiberRecvT(FFd, Tmp, CHUNK, FIoTimeoutMs);
    if Result > 0 then
      Self.AppendIn(Tmp, Result);
  finally
    FreeMem(Tmp);
  end;
end;

procedure TSChannelConn.AppendIn(P: Pointer; Len: Int64);
var
  Need, NewCap: Int64;
begin
  if Len <= 0 then Exit;
  Need := FInLen + Len;
  if Need > FInCap then
  begin
    NewCap := FInCap * 2;
    if NewCap < 4096 then NewCap := 4096;
    while NewCap < Need do
      NewCap := NewCap * 2;
    if FInBuf = nil then
      FInBuf := PChar(GetMem(NewCap))
    else
      FInBuf := PChar(ReallocMem(FInBuf, NewCap));
    FInCap := NewCap;
  end;
  CopyBytes(FInBuf + FInLen, P, Len);
  FInLen := Need;
end;

procedure TSChannelConn.ConsumeIn(N: Int64);
var
  Rem: Int64;
begin
  if N <= 0 then Exit;
  if N >= FInLen then
  begin
    FInLen := 0;
    Exit;
  end;
  Rem := FInLen - N;
  CopyBytes(FInBuf, FInBuf + N, Rem);
  FInLen := Rem;
end;

procedure TSChannelConn.SetDecrypted(P: Pointer; Len: Int64);
var
  NewCap: Int64;
begin
  if Len <= 0 then Exit;
  if Len > FDecCap then
  begin
    NewCap := FDecCap * 2;
    if NewCap < Len then NewCap := Len;
    if FDecBuf = nil then
      FDecBuf := PChar(GetMem(NewCap))
    else
      FDecBuf := PChar(ReallocMem(FDecBuf, NewCap));
    FDecCap := NewCap;
  end;
  CopyBytes(FDecBuf, P, Len);
  FDecLen := Len;
  FDecOff := 0;
end;

function TSChannelConn.Handshake: Boolean;
var
  Cred: TSChannelCred;
  Expiry: TSecHandle;
  CredH, CtxtH: TSecHandle;
  PkgW, TargetW: Pointer;
  InBufs: array[0..1] of TSecBuffer;
  OutBuf: TSecBuffer;
  InDesc, OutDesc: TSecBufferDesc;
  Flags, OutFlags: UInt32;
  Status: UInt32;
  StreamSizes: TSecPkgContextStreamSizes;
  First: Boolean;
  Extra: Int64;
begin
  EnsureSChannelLoaded();
  ZeroBytes(@Cred, SizeOf(Cred));
  Cred.dwVersion := SCHANNEL_CRED_VERSION;
  Cred.dwFlags := SCH_CRED_NO_DEFAULT_CREDS or SCH_USE_STRONG_CRYPTO;
  if not FVerify then
    Cred.dwFlags := Cred.dwFlags or SCH_CRED_MANUAL_CRED_VALIDATION;

  PkgW := AllocWideZ('Microsoft Unified Security Protocol Provider');
  TargetW := nil;
  if FHostName <> '' then
    TargetW := AllocWideZ(FHostName);
  try
    Status := UInt32(c_AcquireCredentialsHandleW(nil, PkgW, SECPKG_CRED_OUTBOUND,
      nil, @Cred, nil, nil, @CredH, @Expiry));
    if Status <> SEC_E_OK then
    begin
      FClosed := True;
      Exit(False);
    end;
    FCredLow := CredH.dwLower;
    FCredHigh := CredH.dwUpper;
    FHaveCred := True;

    Flags := ISC_REQ_SEQUENCE_DETECT or ISC_REQ_REPLAY_DETECT or
             ISC_REQ_CONFIDENTIALITY or ISC_REQ_ALLOCATE_MEMORY or ISC_REQ_STREAM;
    if not FVerify then
      Flags := Flags or ISC_REQ_MANUAL_CRED_VALIDATION;

    OutBuf.cbBuffer := 0;
    OutBuf.BufferType := SECBUFFER_TOKEN;
    OutBuf.pvBuffer := nil;
    OutDesc.ulVersion := SECBUFFER_VERSION;
    OutDesc.cBuffers := 1;
    OutDesc.pBuffers := @OutBuf;
    OutFlags := 0;

    { Step 1: ClientHello }
    Status := UInt32(c_InitializeSecurityContextW(@CredH, nil, TargetW, Flags, 0,
      SECURITY_NATIVE_DREP, nil, 0, @CtxtH, @OutDesc, @OutFlags, @Expiry));
    if (Status <> SEC_I_CONTINUE_NEEDED) and (Status <> SEC_E_OK) then
    begin
      FClosed := True;
      Exit(False);
    end;
    FCtxtLow := CtxtH.dwLower;
    FCtxtHigh := CtxtH.dwUpper;
    FHaveCtxt := True;

    if (OutBuf.pvBuffer <> nil) and (OutBuf.cbBuffer > 0) then
    begin
      First := Self.SendAllRaw(OutBuf.pvBuffer, Int64(OutBuf.cbBuffer));
      c_FreeContextBuffer(OutBuf.pvBuffer);
      OutBuf.pvBuffer := nil;
      if not First then
      begin
        FClosed := True;
        Exit(False);
      end;
    end;

    { Handshake loop }
    while Status = SEC_I_CONTINUE_NEEDED do
    begin
      if FInLen = 0 then
      begin
        if Self.RecvChunk() <= 0 then
        begin
          FClosed := True;
          Exit(False);
        end;
      end;

      while True do
      begin
        InBufs[0].cbBuffer := UInt32(FInLen);
        InBufs[0].BufferType := SECBUFFER_TOKEN;
        InBufs[0].pvBuffer := FInBuf;
        InBufs[1].cbBuffer := 0;
        InBufs[1].BufferType := SECBUFFER_EMPTY;
        InBufs[1].pvBuffer := nil;
        InDesc.ulVersion := SECBUFFER_VERSION;
        InDesc.cBuffers := 2;
        InDesc.pBuffers := @InBufs[0];

        OutBuf.cbBuffer := 0;
        OutBuf.BufferType := SECBUFFER_TOKEN;
        OutBuf.pvBuffer := nil;
        OutDesc.ulVersion := SECBUFFER_VERSION;
        OutDesc.cBuffers := 1;
        OutDesc.pBuffers := @OutBuf;
        OutFlags := 0;

        CtxtH.dwLower := FCtxtLow;
        CtxtH.dwUpper := FCtxtHigh;
        Status := UInt32(c_InitializeSecurityContextW(@CredH, @CtxtH, TargetW, Flags, 0,
          SECURITY_NATIVE_DREP, @InDesc, 0, @CtxtH, @OutDesc, @OutFlags, @Expiry));

        if Status = SEC_E_INCOMPLETE_MESSAGE then
        begin
          if (OutBuf.pvBuffer <> nil) then
            c_FreeContextBuffer(OutBuf.pvBuffer);
          if Self.RecvChunk() <= 0 then
          begin
            FClosed := True;
            Exit(False);
          end;
          Continue;
        end;

        if (OutBuf.pvBuffer <> nil) and (OutBuf.cbBuffer > 0) then
        begin
          First := Self.SendAllRaw(OutBuf.pvBuffer, Int64(OutBuf.cbBuffer));
          c_FreeContextBuffer(OutBuf.pvBuffer);
          OutBuf.pvBuffer := nil;
          if not First then
          begin
            FClosed := True;
            Exit(False);
          end;
        end
        else if OutBuf.pvBuffer <> nil then
          c_FreeContextBuffer(OutBuf.pvBuffer);

        if (Status = SEC_E_OK) or (Status = SEC_I_CONTINUE_NEEDED) then
        begin
          if InBufs[1].BufferType = SECBUFFER_EXTRA then
          begin
            Extra := Int64(InBufs[1].cbBuffer);
            Self.ConsumeIn(FInLen - Extra);
          end
          else
            FInLen := 0;
          Break;
        end;

        FClosed := True;
        Exit(False);
      end;
    end;

    ZeroBytes(@StreamSizes, SizeOf(StreamSizes));
    CtxtH.dwLower := FCtxtLow;
    CtxtH.dwUpper := FCtxtHigh;
    if UInt32(c_QueryContextAttributesW(@CtxtH, SECPKG_ATTR_STREAM_SIZES, @StreamSizes)) = SEC_E_OK then
    begin
      FHeaderSz := StreamSizes.cbHeader;
      FTrailerSz := StreamSizes.cbTrailer;
      FMaxMsgSz := StreamSizes.cbMaximumMessage;
      if FMaxMsgSz = 0 then FMaxMsgSz := 16384;
    end;
    Result := True;
  finally
    if PkgW <> nil then FreeMem(PkgW);
    if TargetW <> nil then FreeMem(TargetW);
  end;
end;

function TSChannelConn.Read(AMaxBytes: Int): string;
var
  Want, Take: Int64;
  Bufs: array[0..3] of TSecBuffer;
  Desc: TSecBufferDesc;
  CtxtH: TSecHandle;
  Status: UInt32;
  I: Int;
  Extra: Int64;
  DataPtr: Pointer;
  DataLen: Int64;
begin
  Result := '';
  if FClosed or (not FHaveCtxt) or (AMaxBytes <= 0) then Exit;

  if FDecOff < FDecLen then
  begin
    Want := FDecLen - FDecOff;
    if Want > AMaxBytes then Want := AMaxBytes;
    SetLength(Result, Want);
    CopyBytes(PChar(Result), FDecBuf + FDecOff, Want);
    FDecOff := FDecOff + Want;
    Exit;
  end;

  while True do
  begin
    if FInLen = 0 then
    begin
      if Self.RecvChunk() <= 0 then
      begin
        FClosed := True;
        Exit('');
      end;
    end;

    Bufs[0].cbBuffer := UInt32(FInLen);
    Bufs[0].BufferType := SECBUFFER_DATA;
    Bufs[0].pvBuffer := FInBuf;
    for I := 1 to 3 do
    begin
      Bufs[I].cbBuffer := 0;
      Bufs[I].BufferType := SECBUFFER_EMPTY;
      Bufs[I].pvBuffer := nil;
    end;
    Desc.ulVersion := SECBUFFER_VERSION;
    Desc.cBuffers := 4;
    Desc.pBuffers := @Bufs[0];

    CtxtH.dwLower := FCtxtLow;
    CtxtH.dwUpper := FCtxtHigh;
    Status := UInt32(c_DecryptMessage(@CtxtH, @Desc, 0, nil));
    if Status = SEC_E_INCOMPLETE_MESSAGE then
    begin
      if Self.RecvChunk() <= 0 then
      begin
        FClosed := True;
        Exit('');
      end;
      Continue;
    end;
    if Status = SEC_I_CONTEXT_EXPIRED then
    begin
      FClosed := True;
      Exit('');
    end;
    if Status <> SEC_E_OK then
    begin
      FClosed := True;
      Exit('');
    end;

    DataPtr := nil;
    DataLen := 0;
    Extra := 0;
    for I := 0 to 3 do
    begin
      if Bufs[I].BufferType = SECBUFFER_DATA then
      begin
        DataPtr := Bufs[I].pvBuffer;
        DataLen := Int64(Bufs[I].cbBuffer);
      end
      else if Bufs[I].BufferType = SECBUFFER_EXTRA then
        Extra := Int64(Bufs[I].cbBuffer);
    end;

    if DataLen > 0 then
    begin
      Take := DataLen;
      if Take > AMaxBytes then Take := AMaxBytes;
      SetLength(Result, Take);
      CopyBytes(PChar(Result), DataPtr, Take);
      if DataLen > Take then
        Self.SetDecrypted(PChar(DataPtr) + Take, DataLen - Take);
    end;

    if Extra > 0 then
      Self.ConsumeIn(FInLen - Extra)
    else
      FInLen := 0;

    if DataLen > 0 then
      Exit;
  end;
end;

function TSChannelConn.Write(const AData: string): Boolean;
var
  Total, Off, Chunk, FrameSz, EncLen: Int64;
  WorkBuf: PChar;
  SrcP: PChar;
  Bufs: array[0..3] of TSecBuffer;
  Desc: TSecBufferDesc;
  CtxtH: TSecHandle;
  Status: UInt32;
begin
  if FClosed or (not FHaveCtxt) then Exit(False);
  Total := Length(AData);
  if Total = 0 then Exit(True);
  SrcP := PChar(AData);
  FrameSz := Int64(FHeaderSz) + Int64(FMaxMsgSz) + Int64(FTrailerSz);
  WorkBuf := PChar(GetMem(FrameSz));
  try
    Off := 0;
    while Off < Total do
    begin
      Chunk := Total - Off;
      if Chunk > Int64(FMaxMsgSz) then
        Chunk := Int64(FMaxMsgSz);
      CopyBytes(WorkBuf + Int64(FHeaderSz), SrcP + Off, Chunk);

      Bufs[0].cbBuffer := FHeaderSz;
      Bufs[0].BufferType := SECBUFFER_STREAM_HEADER;
      Bufs[0].pvBuffer := WorkBuf;
      Bufs[1].cbBuffer := UInt32(Chunk);
      Bufs[1].BufferType := SECBUFFER_DATA;
      Bufs[1].pvBuffer := WorkBuf + Int64(FHeaderSz);
      Bufs[2].cbBuffer := FTrailerSz;
      Bufs[2].BufferType := SECBUFFER_STREAM_TRAILER;
      Bufs[2].pvBuffer := WorkBuf + Int64(FHeaderSz) + Chunk;
      Bufs[3].cbBuffer := 0;
      Bufs[3].BufferType := SECBUFFER_EMPTY;
      Bufs[3].pvBuffer := nil;

      Desc.ulVersion := SECBUFFER_VERSION;
      Desc.cBuffers := 4;
      Desc.pBuffers := @Bufs[0];

      CtxtH.dwLower := FCtxtLow;
      CtxtH.dwUpper := FCtxtHigh;
      Status := UInt32(c_EncryptMessage(@CtxtH, 0, @Desc, 0));
      if Status <> SEC_E_OK then
      begin
        FClosed := True;
        Exit(False);
      end;
      EncLen := Int64(Bufs[0].cbBuffer) + Int64(Bufs[1].cbBuffer) + Int64(Bufs[2].cbBuffer);
      if not Self.SendAllRaw(WorkBuf, EncLen) then
      begin
        FClosed := True;
        Exit(False);
      end;
      Off := Off + Chunk;
    end;
    Result := True;
  finally
    FreeMem(WorkBuf);
  end;
end;

procedure TSChannelConn.Close;
var
  CtxtH, CredH, Expiry: TSecHandle;
  ShutType, OutFlags: UInt32;
  InBuf, OutBuf: TSecBuffer;
  InDesc, OutDesc: TSecBufferDesc;
  Status: UInt32;
begin
  if FClosed and (not FHaveCtxt) and (not FHaveCred) then Exit;
  FClosed := True;
  if FHaveCtxt then
  begin
    CtxtH.dwLower := FCtxtLow;
    CtxtH.dwUpper := FCtxtHigh;
    CredH.dwLower := FCredLow;
    CredH.dwUpper := FCredHigh;
    ShutType := SCHANNEL_SHUTDOWN;
    InBuf.cbBuffer := 4;
    InBuf.BufferType := SECBUFFER_TOKEN;
    InBuf.pvBuffer := @ShutType;
    InDesc.ulVersion := SECBUFFER_VERSION;
    InDesc.cBuffers := 1;
    InDesc.pBuffers := @InBuf;
    if UInt32(c_ApplyControlToken(@CtxtH, @InDesc)) = SEC_E_OK then
    begin
      OutBuf.cbBuffer := 0;
      OutBuf.BufferType := SECBUFFER_TOKEN;
      OutBuf.pvBuffer := nil;
      OutDesc.ulVersion := SECBUFFER_VERSION;
      OutDesc.cBuffers := 1;
      OutDesc.pBuffers := @OutBuf;
      OutFlags := 0;
      Status := UInt32(c_InitializeSecurityContextW(@CredH, @CtxtH, nil,
        ISC_REQ_SEQUENCE_DETECT or ISC_REQ_REPLAY_DETECT or
        ISC_REQ_CONFIDENTIALITY or ISC_REQ_ALLOCATE_MEMORY or ISC_REQ_STREAM,
        0, SECURITY_NATIVE_DREP, nil, 0, @CtxtH, @OutDesc, @OutFlags, @Expiry));
      if ((Status = SEC_E_OK) or (Status = SEC_I_CONTEXT_EXPIRED)) and
         (OutBuf.pvBuffer <> nil) and (OutBuf.cbBuffer > 0) then
        Self.SendAllRaw(OutBuf.pvBuffer, Int64(OutBuf.cbBuffer));
      if OutBuf.pvBuffer <> nil then
        c_FreeContextBuffer(OutBuf.pvBuffer);
    end;
    c_DeleteSecurityContext(@CtxtH);
    FHaveCtxt := False;
  end;
  if FHaveCred then
  begin
    CredH.dwLower := FCredLow;
    CredH.dwUpper := FCredHigh;
    c_FreeCredentialsHandle(@CredH);
    FHaveCred := False;
  end;
end;

{ TSChannelContext }

constructor TSChannelContext.CreateSChannel(AVerify: Boolean);
begin
  inherited CreateBase(False);
  FVerify := AVerify;
end;

function TSChannelContext.NewConn(AFd: Int; const AHostName: string): TTlsConn;
begin
  Result := TSChannelConn.CreateSChannel(AFd, AHostName, FVerify);
end;

function TSChannelContext.TrustCertFile(const APemPath: string): Boolean;
begin
  { SChannel uses the Windows certificate store; per-file PEM pinning requires OpenSSL. }
  Result := False;
end;

{ TSChannelProvider }

constructor TSChannelProvider.Create;
begin
  { secur32.dll is loaded lazily on first CreateClientContext. }
end;

function TSChannelProvider.CreateClientContext(const AVerify: Boolean): TTlsContext;
begin
  EnsureSChannelLoaded();
  Result := TSChannelContext.CreateSChannel(AVerify);
end;

function TSChannelProvider.CreateServerContext(const ACertPemPath, AKeyPemPath: string): TTlsContext;
begin
  raise ETlsUnavailable.Create(
    'TSChannelProvider supports native Windows TLS client connections only; use TOpenSSLProvider for PEM server certificates.');
end;

procedure InstallSChannelProvider(AForce: Boolean = False);
begin
  if AForce or (GTlsProvider = nil) then
    GTlsProvider := TSChannelProvider.Create();
end;

initialization
  GSChannelLoaded := False;
  GSChannelMod := nil;

end.
