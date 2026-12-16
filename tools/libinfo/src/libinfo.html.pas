{
  libinfo.html — Offline Javadoc-style HTML/CSS/JS/SVG Documentation Site Generator
  Generates index.html, hierarchy.html, index-all.html, lib_*.html, unit_*.html,
  and assets/style.css, app.js, search_index.js with cross-library hyperlinks,
  object hierarchy SVG graphs, and copyable Pascal examples.
}
unit libinfo.html;

interface

uses
  SysUtils, Classes, Contnrs, StrUtils, streams, IO.Files,
  uIfaceObject, uUnitInterface, uAST, uSymbolTable, libinfo.explain;

type
  THtmlUnitItem = record
    MemberName: string;
    Iface: TUnitInterface;
  end;

  THtmlArchive = record
    FileName: string;
    Count: Int;
    RelSizeBytes: Int64;
    DbgSizeBytes: Int64;
    Entries: array of THtmlUnitItem;
  end;
  THtmlArchiveArray = array of THtmlArchive;

procedure ExportHtmlDocsSite(const AArchives: THtmlArchiveArray;
  const AOutDir, AUnitFilter: string;
  out AFilesWritten: Int; out ATotalBytes: Int64);
function RenderSingleUnitHtml(const AArchives: THtmlArchiveArray;
  const AUnitName: string): string;

implementation

type
  TLibRec = record
    Name: string;
    Slug: string;
    PageFile: string;
    ColorHex: string;
    UnitCount: Int;
    TypeCount: Int;
    RoutineCount: Int;
    RelSizeBytes: Int64;
    DbgSizeBytes: Int64;
  end;

  TUnitIdx = record
    LibIdx: Int;
    EntryIdx: Int;
    Name: string;
    LowName: string;
    Slug: string;
    PageFile: string;
    Iface: TUnitInterface;
  end;

  TTypeIdx = record
    Name: string;
    LowName: string;
    UnitIdx: Int;
    LibIdx: Int;
    Anchor: string;
    ParentName: string;
    KindStr: string;
    TypeParams: string;
  end;

  TSymEntry = record
    Name: string;
    LowName: string;
    Kind: string;
    UnitName: string;
    LibName: string;
    Href: string;
    SigPreview: string;
  end;

  THtmlDocGenerator = class
  private
    FLibs: array of TLibRec;
    FUnits: array of TUnitIdx;
    FTypes: array of TTypeIdx;
    FSyms: array of TSymEntry;
    FLibEdges: array of Int; { matrix [src * LibCount + dst] = count of uses edges }
    FOutDir: string;
    FUnitFilter: string;
    FFilesWritten: Int;
    FTotalBytes: Int64;

    function Slugify(const S: string): string;
    function EscHtml(const S: string): string;
    function EscJs(const S: string): string;
    function LibColorFor(const ALibName: string): string;
    function FindUnitIndex(const AUnitName: string): Int;
    function FindTypeIndex(const ATypeName: string): Int;
    function StripGenericArgs(const S: string): string;
    function UnitHref(UIdx: Int): string;
    function TypeHref(const ATypeName: string): string;
    function FormatTypeLink(const ATypeName: string): string;
    function LinkifyPascalText(const ACode: string): string;
    function VisLabel(V: TMemberVisibility): string;
    function ParamsStr(AParams: TObjectList): string;
    function CallSampleArgs(AParams: TObjectList): string;
    function MethodDeclStr(M: TMethodDecl): string;
    function RoutineSigStr(R: TRoutineSig): string;
    function PropDeclStr(P: TPropertyDecl): string;

    procedure WriteOutFile(const ARelPath, AContent: string);
    procedure CollectModel(const AArchives: THtmlArchiveArray);
    procedure SortSyms();

    procedure AppendHtmlHead(SB: TStringBuilder; const ATitle, AActiveNav: string);
    procedure AppendSidebar(SB: TStringBuilder; AActiveLib, AActiveUnit: Int);
    procedure AppendFooter(SB: TStringBuilder);

    function BuildCrossLibSvg(): string;
    function BuildLibUnitsSvg(ALibIdx: Int): string;
    function BuildUnitHierarchySvg(AUIdx: Int): string;
    function BuildGlobalHierarchySvg(): string;

    procedure EmitAssets();
    procedure EmitIndexHtml();
    procedure EmitHierarchyHtml();
    procedure EmitAllIndexHtml();
    procedure EmitErrorsHtml();
    procedure EmitDebugGuideHtml();
    procedure EmitDelphiGuideHtml();
    procedure EmitLibPage(ALibIdx: Int);
    function BuildUnitPageHtml(AUIdx: Int): string;
    procedure EmitUnitPage(AUIdx: Int);
    procedure EmitClassOrRecordHtml(SB: TStringBuilder; AUIdx: Int;
      const ATitleName, ATypeParams: string; AIsClass: Boolean;
      const AParent: string; AImpls: TStringList;
      AFields, AMethods, AProps, ASigs: TObjectList);
  public
    procedure Run(const AArchives: THtmlArchiveArray; const AOutDir, AUnitFilter: string;
      out AFilesWritten: Int; out ATotalBytes: Int64);
    function RenderUnit(const AArchives: THtmlArchiveArray; const AUnitName: string): string;
  end;

function THtmlDocGenerator.Slugify(const S: string): string;
var
  LowS: string;
  I: Int;
  Ch: Byte;
begin
  LowS := LowerCase(S);
  Result := '';
  for I := 0 to Length(LowS) - 1 do
  begin
    Ch := LowS[I];
    if ((Ch >= Ord('a')) and (Ch <= Ord('z'))) or
       ((Ch >= Ord('0')) and (Ch <= Ord('9'))) then
      Result := Result + Chr(Ch)
    else
      Result := Result + '_';
  end;
  if Result = '' then Result := 'item';
end;

function THtmlDocGenerator.EscHtml(const S: string): string;
var
  SB: TStringBuilder;
  I, StartPos, N: Int;
  Ch: Byte;
begin
  N := Length(S);
  if N = 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    StartPos := 0;
    for I := 0 to N - 1 do
    begin
      Ch := S[I];
      if (Ch = Ord('&')) or (Ch = Ord('<')) or (Ch = Ord('>')) or (Ch = Ord('"')) or (Ch = Ord('''')) then
      begin
        if I > StartPos then SB.Append(Copy(S, StartPos, I - StartPos));
        case Ch of
          Ord('&'): SB.Append('&amp;');
          Ord('<'): SB.Append('&lt;');
          Ord('>'): SB.Append('&gt;');
          Ord('"'): SB.Append('&quot;');
          Ord(''''): SB.Append('&#39;');
        end;
        StartPos := I + 1;
      end;
    end;
    if N > StartPos then SB.Append(Copy(S, StartPos, N - StartPos));
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function THtmlDocGenerator.EscJs(const S: string): string;
var
  SB: TStringBuilder;
  I, StartPos, N: Int;
  Ch: Byte;
begin
  N := Length(S);
  if N = 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    StartPos := 0;
    for I := 0 to N - 1 do
    begin
      Ch := S[I];
      if (Ch = Ord('\')) or (Ch = Ord('"')) or (Ch = 10) or (Ch = 13) or (Ch = 9) or (Ch = Ord('<')) then
      begin
        if I > StartPos then SB.Append(Copy(S, StartPos, I - StartPos));
        if Ch = Ord('\') then SB.Append('\\')
        else if Ch = Ord('"') then SB.Append('\"')
        else if Ch = 10 then SB.Append('\n')
        else if Ch = 13 then SB.Append('\r')
        else if Ch = 9 then SB.Append('\t')
        else if Ch = Ord('<') then SB.Append('\u003C');
        StartPos := I + 1;
      end;
    end;
    if N > StartPos then SB.Append(Copy(S, StartPos, N - StartPos));
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function THtmlDocGenerator.LibColorFor(const ALibName: string): string;
var
  LowN: string;
begin
  LowN := LowerCase(ALibName);
  if Pos('rtl', LowN) >= 0 then Exit('#0f766e');
  if Pos('net_mail', LowN) >= 0 then Exit('#0891b2');
  if Pos('stdlib', LowN) >= 0 then Exit('#2563eb');
  if Pos('coreui', LowN) >= 0 then Exit('#7c3aed');
  if Pos('flatui', LowN) >= 0 then Exit('#0078d4');
  if Pos('2dui', LowN) >= 0 then Exit('#db2777');
  if Pos('delphi', LowN) >= 0 then Exit('#4f46e5');
  if Pos('db', LowN) >= 0 then Exit('#059669');
  if Pos('gui', LowN) >= 0 then Exit('#d97706');
  Result := '#475569';
end;

function THtmlDocGenerator.StripGenericArgs(const S: string): string;
var
  P: Int;
begin
  Result := Trim(S);
  P := Pos('<', Result);
  if P >= 0 then Result := Trim(Copy(Result, 0, P));
  if (Pos('array of ', LowerCase(Result)) = 0) and (Length(Result) > 9) then
    Result := Trim(Copy(Result, 9, Length(Result) - 9));
  while (Length(Result) > 0) and (Result[0] = '^') do
    Result := Copy(Result, 1, Length(Result) - 1);
end;

function THtmlDocGenerator.FindUnitIndex(const AUnitName: string): Int;
var
  LowU: string;
  I: Int;
begin
  LowU := LowerCase(Trim(AUnitName));
  if LowU = '' then Exit(-1);
  for I := 0 to Length(FUnits) - 1 do
    if FUnits[I].LowName = LowU then Exit(I);
  Result := -1;
end;

function THtmlDocGenerator.FindTypeIndex(const ATypeName: string): Int;
var
  BaseN, LowT: string;
  I: Int;
begin
  BaseN := StripGenericArgs(ATypeName);
  LowT := LowerCase(BaseN);
  if LowT = '' then Exit(-1);
  for I := 0 to Length(FTypes) - 1 do
    if FTypes[I].LowName = LowT then Exit(I);
  Result := -1;
end;

function THtmlDocGenerator.UnitHref(UIdx: Int): string;
begin
  if (UIdx >= 0) and (UIdx < Length(FUnits)) then
    Result := FUnits[UIdx].PageFile
  else
    Result := '#';
end;

function THtmlDocGenerator.TypeHref(const ATypeName: string): string;
var
  TIdx: Int;
begin
  TIdx := FindTypeIndex(ATypeName);
  if TIdx < 0 then Exit('');
  Result := FUnits[FTypes[TIdx].UnitIdx].PageFile + '#' + FTypes[TIdx].Anchor;
end;

function THtmlDocGenerator.FormatTypeLink(const ATypeName: string): string;
var
  Href: string;
begin
  if Trim(ATypeName) = '' then Exit('');
  Href := TypeHref(ATypeName);
  if Href <> '' then
    Result := '<a class="type-link" href="' + Href + '">' + EscHtml(ATypeName) + '</a>'
  else
    Result := '<code>' + EscHtml(ATypeName) + '</code>';
end;

function THtmlDocGenerator.LinkifyPascalText(const ACode: string): string;
var
  SB: TStringBuilder;
  I, N, Start: Int;
  Ch: Byte;
  Tok, Href, LowTok: string;
  InStr, InComment: Boolean;

  function IsIdentStart(B: Byte): Boolean;
  begin
    Result := ((B >= Ord('a')) and (B <= Ord('z'))) or
              ((B >= Ord('A')) and (B <= Ord('Z'))) or
              (B = Ord('_'));
  end;

  function IsIdentChar(B: Byte): Boolean;
  begin
    Result := IsIdentStart(B) or ((B >= Ord('0')) and (B <= Ord('9'))) or (B = Ord('.'));
  end;

  function IsPasKeyword(const L: string): Boolean;
  begin
    Result := (L = 'unit') or (L = 'interface') or (L = 'implementation') or
      (L = 'uses') or (L = 'type') or (L = 'const') or (L = 'var') or
      (L = 'class') or (L = 'record') or (L = 'object') or (L = 'set') or
      (L = 'of') or (L = 'array') or (L = 'procedure') or (L = 'function') or
      (L = 'constructor') or (L = 'destructor') or (L = 'property') or
      (L = 'read') or (L = 'write') or (L = 'public') or (L = 'private') or
      (L = 'protected') or (L = 'published') or (L = 'virtual') or
      (L = 'override') or (L = 'abstract') or (L = 'overload') or
      (L = 'inline') or (L = 'external') or (L = 'name') or (L = 'begin') or
      (L = 'end') or (L = 'try') or (L = 'finally') or (L = 'out') or
      (L = 'default') or (L = 'operator') or (L = 'static') or (L = 'cdecl');
  end;

begin
  N := Length(ACode);
  if N = 0 then Exit('');
  SB := TStringBuilder.Create();
  try
    I := 0;
    InStr := False;
    InComment := False;
    while I < N do
    begin
      Ch := ACode[I];
      if InComment then
      begin
        if Ch = Ord('}') then
        begin
          SB.Append('}</span>');
          InComment := False;
        end
        else
          SB.Append(EscHtml(Copy(ACode, I, 1)));
        Inc(I);
        Continue;
      end;
      if InStr then
      begin
        if Ch = Ord('''') then
        begin
          SB.Append('&#39;</span>');
          InStr := False;
        end
        else
          SB.Append(EscHtml(Copy(ACode, I, 1)));
        Inc(I);
        Continue;
      end;
      if Ch = Ord('{') then
      begin
        InComment := True;
        SB.Append('<span class="tok-cmt">{');
        Inc(I);
        Continue;
      end;
      if Ch = Ord('''') then
      begin
        InStr := True;
        SB.Append('<span class="tok-str">&#39;');
        Inc(I);
        Continue;
      end;
      if IsIdentStart(Ch) then
      begin
        Start := I;
        Inc(I);
        while (I < N) and IsIdentChar(ACode[I]) do
        begin
          if (ACode[I] = Ord('.')) and ((I + 1 >= N) or (not IsIdentStart(ACode[I + 1]))) then
            Break;
          Inc(I);
        end;
        Tok := Copy(ACode, Start, I - Start);
        LowTok := LowerCase(Tok);
        if IsPasKeyword(LowTok) then
          SB.Append('<span class="tok-kw">' + EscHtml(Tok) + '</span>')
        else
        begin
          Href := TypeHref(Tok);
          if Href <> '' then
            SB.Append('<a class="tok-type" href="' + Href + '">' + EscHtml(Tok) + '</a>')
          else
          begin
            if FindUnitIndex(Tok) >= 0 then
              SB.Append('<a class="tok-unit" href="' + UnitHref(FindUnitIndex(Tok)) + '">' + EscHtml(Tok) + '</a>')
            else
              SB.Append(EscHtml(Tok));
          end;
        end;
        Continue;
      end;
      SB.Append(EscHtml(Copy(ACode, I, 1)));
      Inc(I);
    end;
    if InStr or InComment then SB.Append('</span>');
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function THtmlDocGenerator.VisLabel(V: TMemberVisibility): string;
begin
  case V of
    mvPrivate:   Result := 'private';
    mvProtected: Result := 'protected';
    mvPublished: Result := 'published';
  else
    Result := 'public';
  end;
end;

function THtmlDocGenerator.ParamsStr(AParams: TObjectList): string;
var
  I: Int;
  P: TMethodParam;
  Item: string;
begin
  Result := '';
  if AParams = nil then Exit;
  for I := 0 to AParams.Count - 1 do
  begin
    P := TMethodParam(AParams.Items[I]);
    Item := '';
    if P.IsOutParam then Item := 'out '
    else if P.IsVarParam then Item := 'var '
    else if P.IsConstParam then Item := 'const ';
    Item := Item + P.ParamName + ': ';
    if P.IsOpenArray then Item := Item + 'array of ';
    Item := Item + P.TypeName;
    if P.HasDefault then Item := Item + ' = <default>';
    if I > 0 then Result := Result + '; ';
    Result := Result + Item;
  end;
end;

function THtmlDocGenerator.CallSampleArgs(AParams: TObjectList): string;
var
  I: Int;
  P: TMethodParam;
  Arg: string;
begin
  Result := '';
  if AParams = nil then Exit;
  for I := 0 to AParams.Count - 1 do
  begin
    P := TMethodParam(AParams.Items[I]);
    if P.IsOutParam or P.IsVarParam then Arg := 'Out' + P.ParamName
    else if SameText(P.TypeName, 'string') then Arg := '''...'''
    else if SameText(P.TypeName, 'Boolean') then Arg := 'True'
    else if (Pos('Float', P.TypeName) >= 0) or (SameText(P.TypeName, 'Double')) or (SameText(P.TypeName, 'Single')) then
      Arg := '1.0'
    else if (Pos('Int', P.TypeName) >= 0) or (Pos('UInt', P.TypeName) >= 0) or (SameText(P.TypeName, 'Byte')) then
      Arg := '0'
    else Arg := 'A' + P.ParamName;
    if I > 0 then Result := Result + ', ';
    Result := Result + Arg;
  end;
end;

function THtmlDocGenerator.MethodDeclStr(M: TMethodDecl): string;
var
  Hdr, Par, Tail: string;
begin
  if M.IsConstructor then Hdr := 'constructor '
  else if M.IsOperator then Hdr := 'class operator '
  else if M.ReturnTypeName <> '' then Hdr := 'function '
  else Hdr := 'procedure ';
  if M.IsStatic and (not M.IsOperator) then Hdr := 'class ' + Hdr;
  Par := ParamsStr(M.Params);
  if Par <> '' then Par := '(' + Par + ')' else Par := '()';
  Result := Hdr + M.Name;
  if (M.TypeParams <> nil) and (M.TypeParams.Count > 0) then
    Result := Result + '<' + M.TypeParams.CommaText + '>';
  Result := Result + Par;
  if M.ReturnTypeName <> '' then Result := Result + ': ' + M.ReturnTypeName;
  Result := Result + ';';
  Tail := '';
  if M.IsAbstract then Tail := Tail + ' abstract;'
  else if M.IsVirtual then Tail := Tail + ' virtual;';
  if M.IsOverride then Tail := Tail + ' override;';
  if M.IsOverload then Tail := Tail + ' overload;';
  if M.ExternalLib <> '' then Tail := Tail + ' external ''' + M.ExternalLib + ''';';
  Result := Result + Tail;
end;

function THtmlDocGenerator.RoutineSigStr(R: TRoutineSig): string;
var
  Hdr, Par, Tail: string;
begin
  if R.IsConstructor then Hdr := 'constructor '
  else if R.IsOperator then Hdr := 'class operator '
  else if R.IsFunction then Hdr := 'function '
  else Hdr := 'procedure ';
  if R.IsStatic and (not R.IsOperator) then Hdr := 'class ' + Hdr;
  Par := ParamsStr(R.Params);
  if Par <> '' then Par := '(' + Par + ')' else Par := '()';
  Result := Hdr + R.Name;
  if (R.TypeParams <> nil) and (R.TypeParams.Count > 0) then
    Result := Result + '<' + R.TypeParams.CommaText + '>';
  Result := Result + Par;
  if R.IsFunction then Result := Result + ': ' + R.ReturnType.TypeName;
  Result := Result + ';';
  Tail := '';
  if R.IsVirtual then Tail := Tail + ' virtual;';
  if R.IsOverride then Tail := Tail + ' override;';
  if R.IsOverload then Tail := Tail + ' overload;';
  if R.IsInline then Tail := Tail + ' inline;';
  if R.CallingConv <> '' then Tail := Tail + ' ' + R.CallingConv + ';';
  if R.IsExternal then
  begin
    Tail := Tail + ' external';
    if R.ExternalLib <> '' then Tail := Tail + ' ''' + R.ExternalLib + '''';
    if R.ExternalName <> '' then Tail := Tail + ' name ''' + R.ExternalName + '''';
    Tail := Tail + ';';
  end;
  Result := Result + Tail;
end;

function THtmlDocGenerator.PropDeclStr(P: TPropertyDecl): string;
begin
  if P.IsStatic then Result := 'class property ' else Result := 'property ';
  Result := Result + P.Name;
  if P.IndexParamName <> '' then
    Result := Result + '[' + P.IndexParamName + ': ' + P.IndexTypeName + ']';
  Result := Result + ': ' + P.TypeName;
  if P.ReadName <> '' then Result := Result + ' read ' + P.ReadName;
  if P.WriteName <> '' then Result := Result + ' write ' + P.WriteName;
  Result := Result + ';';
  if P.IsDefault then Result := Result + ' default;';
end;

function EscHtmlDoc(const S: string): string;
var
  SB: TStringBuilder;
  I: Int;
  Ch: Int32;
begin
  SB := TStringBuilder.Create();
  try
    for I := 0 to Length(S) - 1 do
    begin
      Ch := S[I];
      if Ch = Ord('&') then SB.Append('&amp;')
      else if Ch = Ord('<') then SB.Append('&lt;')
      else if Ch = Ord('>') then SB.Append('&gt;')
      else if Ch = Ord('"') then SB.Append('&quot;')
      else SB.Append(Copy(S, I, 1));
    end;
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function LookupDocTextLine(AIfc: TUnitInterface; const AKind, AOwner, ASym,
  AEmitName: string; out ALine: Int): string;
var
  D: TDocEntry;
begin
  Result := '';
  ALine := 0;
  if AIfc = nil then Exit;
  D := AIfc.FindDoc(AKind, AOwner, ASym, AEmitName);
  if D <> nil then
  begin
    ALine := D.Line;
    Result := Trim(D.DocText);
  end;
end;

function FormatDocHtmlCell(AIfc: TUnitInterface; const AKind, AOwner, ASym,
  AEmitName: string): string;
var
  Txt: string;
  LnNum: Int;
begin
  Txt := LookupDocTextLine(AIfc, AKind, AOwner, ASym, AEmitName, LnNum);
  if (Txt <> '') and (LnNum > 0) then
    Result := EscHtmlDoc(Txt) + ' <span class="badge">L' + IntToStr(LnNum) + '</span>'
  else if Txt <> '' then
    Result := EscHtmlDoc(Txt)
  else if LnNum > 0 then
    Result := '<span class="badge">L' + IntToStr(LnNum) + '</span>'
  else
    Result := '<span class="muted">&mdash;</span>';
end;

procedure THtmlDocGenerator.WriteOutFile(const ARelPath, AContent: string);
var
  FullP: string;
  FS: TFileOutputStream;
begin
  FullP := IncludeTrailingPathDelimiter(FOutDir) + ARelPath;
  ForceDirectories(ExtractFilePath(ExpandFileName(FullP)));
  FS := TFileOutputStream.Create(FullP);
  try
    if Length(AContent) > 0 then
      FS.Write(PChar(AContent), Length(AContent));
  finally
    FS.Close();
    FS.Free();
  end;
  Inc(FFilesWritten);
  FTotalBytes := FTotalBytes + Int64(Length(AContent));
end;

procedure THtmlDocGenerator.CollectModel(const AArchives: THtmlArchiveArray);
var
  A, E, UIdx, TIdx, SIdx, LCount, I, TargetU, SrcL, DstL: Int;
  Ifc: TUnitInterface;
  TE: TTypeEntry;
  Cl: TClassTypeDef;
  GT: TGenericTypeDef;
  Rc: TRecordTypeDef;
  GR: TGenericRecordDef;
  RS: TRoutineSig;
  CE: TConstEntry;
  VE: TVarEntry;
  ParN, KindN, TpStr, DocSum: string;
  DocLn: Int;
begin
  SetLength(FLibs, 0);
  SetLength(FUnits, 0);
  SetLength(FTypes, 0);
  SetLength(FSyms, 0);

  for A := 0 to Length(AArchives) - 1 do
  begin
    I := Length(FLibs);
    SetLength(FLibs, I + 1);
    FLibs[I].Name := AArchives[A].FileName;
    FLibs[I].Slug := Slugify(AArchives[A].FileName);
    FLibs[I].PageFile := 'lib_' + FLibs[I].Slug + '.html';
    FLibs[I].ColorHex := LibColorFor(AArchives[A].FileName);
    FLibs[I].UnitCount := 0;
    FLibs[I].TypeCount := 0;
    FLibs[I].RoutineCount := 0;
    FLibs[I].RelSizeBytes := AArchives[A].RelSizeBytes;
    FLibs[I].DbgSizeBytes := AArchives[A].DbgSizeBytes;

    for E := 0 to AArchives[A].Count - 1 do
    begin
      Ifc := AArchives[A].Entries[E].Iface;
      if Ifc = nil then Continue;
      if (FUnitFilter <> '') and (not SameText(Ifc.Name, FUnitFilter)) then Continue;

      Inc(FLibs[I].UnitCount);
      FLibs[I].TypeCount := FLibs[I].TypeCount + Ifc.Types.Count;
      FLibs[I].RoutineCount := FLibs[I].RoutineCount + Ifc.Routines.Count;

      UIdx := Length(FUnits);
      SetLength(FUnits, UIdx + 1);
      FUnits[UIdx].LibIdx := I;
      FUnits[UIdx].EntryIdx := E;
      FUnits[UIdx].Name := Ifc.Name;
      FUnits[UIdx].LowName := LowerCase(Ifc.Name);
      FUnits[UIdx].Slug := Slugify(Ifc.Name);
      FUnits[UIdx].PageFile := 'unit_' + FUnits[UIdx].Slug + '.html';
      FUnits[UIdx].Iface := Ifc;

      SIdx := Length(FSyms);
      SetLength(FSyms, SIdx + 1);
      FSyms[SIdx].Name := Ifc.Name;
      FSyms[SIdx].LowName := FUnits[UIdx].LowName;
      FSyms[SIdx].Kind := 'unit';
      FSyms[SIdx].UnitName := Ifc.Name;
      FSyms[SIdx].LibName := FLibs[I].Name;
      FSyms[SIdx].Href := FUnits[UIdx].PageFile;
      FSyms[SIdx].SigPreview := 'unit ' + Ifc.Name + ' (' + FLibs[I].Name + ')';

      for TIdx := 0 to Ifc.Types.Count - 1 do
      begin
        TE := TTypeEntry(Ifc.Types.Items[TIdx]);
        ParN := '';
        TpStr := '';
        if TE.Def is TClassTypeDef then
        begin
          Cl := TClassTypeDef(TE.Def);
          KindN := 'class';
          ParN := Cl.ParentName;
          if ParN = '' then ParN := 'TObject';
        end
        else if TE.Def is TGenericTypeDef then
        begin
          GT := TGenericTypeDef(TE.Def);
          KindN := 'class';
          TpStr := '<' + GT.ParamNames.CommaText + '>';
          if GT.ClassDef <> nil then ParN := GT.ClassDef.ParentName else ParN := 'TObject';
        end
        else if (TE.Def is TRecordTypeDef) or (TE.Def is TGenericRecordDef) then
          KindN := 'record'
        else if (TE.Def is TInterfaceTypeDef) or (TE.Def is TGenericInterfaceDef) then
          KindN := 'interface'
        else if TE.Def is TEnumTypeDef then
          KindN := 'enum'
        else
          KindN := 'type';

        SIdx := Length(FTypes);
        SetLength(FTypes, SIdx + 1);
        FTypes[SIdx].Name := TE.Name;
        FTypes[SIdx].LowName := LowerCase(TE.Name);
        FTypes[SIdx].UnitIdx := UIdx;
        FTypes[SIdx].LibIdx := I;
        FTypes[SIdx].Anchor := 'type-' + Slugify(TE.Name);
        FTypes[SIdx].ParentName := ParN;
        FTypes[SIdx].KindStr := KindN;
        FTypes[SIdx].TypeParams := TpStr;

        SIdx := Length(FSyms);
        SetLength(FSyms, SIdx + 1);
        FSyms[SIdx].Name := TE.Name + TpStr;
        FSyms[SIdx].LowName := LowerCase(TE.Name);
        FSyms[SIdx].Kind := KindN;
        FSyms[SIdx].UnitName := Ifc.Name;
        FSyms[SIdx].LibName := FLibs[I].Name;
        FSyms[SIdx].Href := FUnits[UIdx].PageFile + '#type-' + Slugify(TE.Name);
        if KindN = 'class' then
          FSyms[SIdx].SigPreview := TE.Name + TpStr + ' = class(' + ParN + ')'
        else
          FSyms[SIdx].SigPreview := TE.Name + ' (' + KindN + ')';
        DocSum := LookupDocTextLine(Ifc, 'type', '', TE.Name, '', DocLn);
        if DocSum <> '' then
        begin
          if Length(DocSum) > 80 then DocSum := Copy(DocSum, 0, 77) + '...';
          FSyms[SIdx].SigPreview := FSyms[SIdx].SigPreview + ' — ' + DocSum;
        end;
      end;

      for TIdx := 0 to Ifc.Routines.Count - 1 do
      begin
        RS := TRoutineSig(Ifc.Routines.Items[TIdx]);
        SIdx := Length(FSyms);
        SetLength(FSyms, SIdx + 1);
        FSyms[SIdx].Name := RS.Name;
        FSyms[SIdx].LowName := LowerCase(RS.Name);
        if RS.IsFunction then FSyms[SIdx].Kind := 'function' else FSyms[SIdx].Kind := 'procedure';
        FSyms[SIdx].UnitName := Ifc.Name;
        FSyms[SIdx].LibName := FLibs[I].Name;
        FSyms[SIdx].Href := FUnits[UIdx].PageFile + '#rtn-' + Slugify(RS.Name);
        FSyms[SIdx].SigPreview := RoutineSigStr(RS);
        DocSum := LookupDocTextLine(Ifc, 'routine', '', RS.Name, RS.ResolvedEmitName, DocLn);
        if DocSum <> '' then
        begin
          if Length(DocSum) > 80 then DocSum := Copy(DocSum, 0, 77) + '...';
          FSyms[SIdx].SigPreview := FSyms[SIdx].SigPreview + ' — ' + DocSum;
        end;
      end;

      for TIdx := 0 to Ifc.Consts.Count - 1 do
      begin
        CE := TConstEntry(Ifc.Consts.Items[TIdx]);
        SIdx := Length(FSyms);
        SetLength(FSyms, SIdx + 1);
        FSyms[SIdx].Name := CE.Decl.Name;
        FSyms[SIdx].LowName := LowerCase(CE.Decl.Name);
        FSyms[SIdx].Kind := 'const';
        FSyms[SIdx].UnitName := Ifc.Name;
        FSyms[SIdx].LibName := FLibs[I].Name;
        FSyms[SIdx].Href := FUnits[UIdx].PageFile + '#consts';
        FSyms[SIdx].SigPreview := 'const ' + CE.Decl.Name;
      end;

      for TIdx := 0 to Ifc.Vars.Count - 1 do
      begin
        VE := TVarEntry(Ifc.Vars.Items[TIdx]);
        SIdx := Length(FSyms);
        SetLength(FSyms, SIdx + 1);
        FSyms[SIdx].Name := VE.Name;
        FSyms[SIdx].LowName := LowerCase(VE.Name);
        FSyms[SIdx].Kind := 'var';
        FSyms[SIdx].UnitName := Ifc.Name;
        FSyms[SIdx].LibName := FLibs[I].Name;
        FSyms[SIdx].Href := FUnits[UIdx].PageFile + '#vars';
        FSyms[SIdx].SigPreview := VE.Name + ': ' + VE.TypeRef.TypeName;
      end;
    end;
  end;

  { Compute cross-library dependency matrix }
  LCount := Length(FLibs);
  SetLength(FLibEdges, LCount * LCount);
  for I := 0 to LCount * LCount - 1 do FLibEdges[I] := 0;
  for UIdx := 0 to Length(FUnits) - 1 do
  begin
    Ifc := FUnits[UIdx].Iface;
    SrcL := FUnits[UIdx].LibIdx;
    for E := 0 to Ifc.UsedUnits.Count - 1 do
    begin
      TargetU := FindUnitIndex(Ifc.UsedUnits.Strings[E]);
      if TargetU >= 0 then
      begin
        DstL := FUnits[TargetU].LibIdx;
        if SrcL <> DstL then
          Inc(FLibEdges[SrcL * LCount + DstL]);
      end;
    end;
  end;

  { Add diagnostic / lint codes from libinfo.explain to global search index }
  for E := 0 to ExplainCount() - 1 do
  begin
    SIdx := Length(FSyms);
    SetLength(FSyms, SIdx + 1);
    FSyms[SIdx].Name := GetExplainEntry(E).Code;
    FSyms[SIdx].LowName := LowerCase(GetExplainEntry(E).Code);
    FSyms[SIdx].Kind := 'error';
    FSyms[SIdx].UnitName := GetExplainEntry(E).Category;
    FSyms[SIdx].LibName := 'libinfo --explain';
    FSyms[SIdx].Href := 'errors.html#err-' + Slugify(GetExplainEntry(E).Code);
    FSyms[SIdx].SigPreview := GetExplainEntry(E).Title;
  end;

  SortSyms();
end;

procedure THtmlDocGenerator.SortSyms();

  procedure QSort(L, R: Int);
  var
    I, J: Int;
    Piv, Tmp: TSymEntry;
  begin
    I := L;
    J := R;
    Piv := FSyms[(L + R) div 2];
    while I <= J do
    begin
      while FSyms[I].LowName < Piv.LowName do Inc(I);
      while FSyms[J].LowName > Piv.LowName do Dec(J);
      if I <= J then
      begin
        if I <> J then
        begin
          Tmp := FSyms[I];
          FSyms[I] := FSyms[J];
          FSyms[J] := Tmp;
        end;
        Inc(I);
        Dec(J);
      end;
    end;
    if L < J then QSort(L, J);
    if I < R then QSort(I, R);
  end;

begin
  if Length(FSyms) > 1 then
    QSort(0, Length(FSyms) - 1);
end;

procedure THtmlDocGenerator.AppendHtmlHead(SB: TStringBuilder; const ATitle, AActiveNav: string);
begin
  SB.AppendLine('<!DOCTYPE html>');
  SB.AppendLine('<html lang="vi">');
  SB.AppendLine('<head>');
  SB.AppendLine('  <meta charset="UTF-8">');
  SB.AppendLine('  <meta name="viewport" content="width=device-width, initial-scale=1.0">');
  SB.AppendLine('  <title>' + EscHtml(ATitle) + ' — Blaise Pascal Win64 SDK Docs</title>');
  SB.AppendLine('  <link rel="stylesheet" href="assets/style.css">');
  SB.AppendLine('</head>');
  SB.AppendLine('<body>');
  SB.AppendLine('<header class="topbar">');
  SB.AppendLine('  <div class="brand">');
  SB.AppendLine('    <a href="index.html" class="brand-logo">Pascal SDK API</a>');
  SB.AppendLine('    <span class="brand-badge">libinfo 1.3.0 &bull; Win64</span>');
  SB.AppendLine('  </div>');
  SB.AppendLine('  <nav class="topnav">');
  if AActiveNav = 'overview' then
    SB.AppendLine('    <a class="active" href="index.html">Overview</a>')
  else
    SB.AppendLine('    <a href="index.html">Overview</a>');
  if AActiveNav = 'hierarchy' then
    SB.AppendLine('    <a class="active" href="hierarchy.html">Class Hierarchy</a>')
  else
    SB.AppendLine('    <a href="hierarchy.html">Class Hierarchy</a>');
  if AActiveNav = 'all' then
    SB.AppendLine('    <a class="active" href="index-all.html">Symbol Index (A–Z)</a>')
  else
    SB.AppendLine('    <a href="index-all.html">Symbol Index (A–Z)</a>');
  if AActiveNav = 'errors' then
    SB.AppendLine('    <a class="active" href="errors.html">Error Catalog (' + IntToStr(ExplainCount()) + ')</a>')
  else
    SB.AppendLine('    <a href="errors.html">Error Catalog (' + IntToStr(ExplainCount()) + ')</a>');
  if AActiveNav = 'debug' then
    SB.AppendLine('    <a class="active" href="debug.html">Debug Guide</a>')
  else
    SB.AppendLine('    <a href="debug.html">Debug Guide</a>');
  if AActiveNav = 'delphi' then
    SB.AppendLine('    <a class="active" href="delphi.html">Delphi 7/2010</a>')
  else
    SB.AppendLine('    <a href="delphi.html">Delphi 7/2010</a>');
  SB.AppendLine('  </nav>');
  SB.AppendLine('  <div class="top-actions">');
  SB.AppendLine('    <div class="search-wrap">');
  SB.AppendLine('      <input id="globalSearch" type="search" placeholder="Search classes, units, routines... (/)" autocomplete="off">');
  SB.AppendLine('      <div id="searchDrop" class="search-drop" hidden></div>');
  SB.AppendLine('    </div>');
  SB.AppendLine('    <button id="themeBtn" type="button" class="btn-icon" title="Toggle Dark/Light Theme">&#9789; Theme</button>');
  SB.AppendLine('  </div>');
  SB.AppendLine('</header>');
  SB.AppendLine('<div class="shell">');
end;

procedure THtmlDocGenerator.AppendSidebar(SB: TStringBuilder; AActiveLib, AActiveUnit: Int);
var
  L, U: Int;
  OpenAttr, Cls: string;
begin
  SB.AppendLine('<aside class="sidebar">');
  SB.AppendLine('  <div class="sb-filter-wrap"><input id="sbFilter" type="search" placeholder="Filter units..."></div>');
  for L := 0 to Length(FLibs) - 1 do
  begin
    if FLibs[L].UnitCount = 0 then Continue;
    if (L = AActiveLib) or (AActiveLib < 0) then OpenAttr := ' open' else OpenAttr := '';
    SB.AppendLine('  <details class="sb-pkg"' + OpenAttr + '>');
    SB.AppendLine('    <summary><span class="dot" style="background:' + FLibs[L].ColorHex + '"></span>' +
      '<a href="' + FLibs[L].PageFile + '">' + EscHtml(FLibs[L].Name) + '</a>' +
      ' <span class="cnt">' + IntToStr(FLibs[L].UnitCount) + '</span></summary>');
    SB.AppendLine('    <ul class="sb-units">');
    for U := 0 to Length(FUnits) - 1 do
    begin
      if FUnits[U].LibIdx <> L then Continue;
      if U = AActiveUnit then Cls := ' class="active"' else Cls := '';
      SB.AppendLine('      <li data-u="' + EscHtml(FUnits[U].LowName) + '"><a' + Cls + ' href="' +
        FUnits[U].PageFile + '">' + EscHtml(FUnits[U].Name) + '</a></li>');
    end;
    SB.AppendLine('    </ul>');
    SB.AppendLine('  </details>');
  end;
  SB.AppendLine('</aside>');
  SB.AppendLine('<main class="content">');
end;

procedure THtmlDocGenerator.AppendFooter(SB: TStringBuilder);
begin
  SB.AppendLine('<footer class="doc-footer">');
  SB.AppendLine('  Generated automatically by <strong>libinfo 1.3.0</strong> &bull; Blaise Object Pascal Windows x64 SDK &bull; Author: Nguyễn Đức Thịnh');
  SB.AppendLine('</footer>');
  SB.AppendLine('</main></div>');
  SB.AppendLine('<script src="assets/search_index.js"></script>');
  SB.AppendLine('<script src="assets/app.js"></script>');
  SB.AppendLine('</body></html>');
end;

function THtmlDocGenerator.BuildCrossLibSvg(): string;
var
  SB: TStringBuilder;
  L, S, D, ColW, BoxW, BoxH, GapY, X, Y, X1, Y1, X2, Y2, Mx,SvgW, SvgH, EdgeCnt: Int;
  ActiveIdx: array of Int;
  Cols, Rows: array of Int;
  PosX, PosY: array of Int;
begin
  SetLength(ActiveIdx, 0);
  for L := 0 to Length(FLibs) - 1 do
    if FLibs[L].UnitCount > 0 then
    begin
      SetLength(ActiveIdx, Length(ActiveIdx) + 1);
      ActiveIdx[Length(ActiveIdx) - 1] := L;
    end;
  if Length(ActiveIdx) = 0 then Exit('');

  { Assign topological layer columns left-to-right based on common SDK stack order }
  SetLength(Cols, Length(FLibs));
  SetLength(Rows, 6);
  for L := 0 to 5 do Rows[L] := 0;
  for L := 0 to Length(FLibs) - 1 do
  begin
    if Pos('rtl', LowerCase(FLibs[L].Name)) >= 0 then Cols[L] := 0
    else if Pos('stdlib', LowerCase(FLibs[L].Name)) >= 0 then Cols[L] := 1
    else if (Pos('gui', LowerCase(FLibs[L].Name)) >= 0) and (Pos('coreui', LowerCase(FLibs[L].Name)) < 0) and
            (Pos('flatui', LowerCase(FLibs[L].Name)) < 0) and (Pos('2dui', LowerCase(FLibs[L].Name)) < 0) then Cols[L] := 2
    else if Pos('coreui', LowerCase(FLibs[L].Name)) >= 0 then Cols[L] := 3
    else Cols[L] := 4;
  end;

  BoxW := 152;
  BoxH := 58;
  ColW := 200;
  GapY := 78;
  SetLength(PosX, Length(FLibs));
  SetLength(PosY, Length(FLibs));
  SvgH := 180;
  for L := 0 to Length(ActiveIdx) - 1 do
  begin
    S := ActiveIdx[L];
    X := 24 + Cols[S] * ColW;
    Y := 32 + Rows[Cols[S]] * GapY;
    Inc(Rows[Cols[S]]);
    PosX[S] := X;
    PosY[S] := Y;
    if Y + BoxH + 34 > SvgH then SvgH := Y + BoxH + 34;
  end;
  SvgW := 24 + 5 * ColW;

  SB := TStringBuilder.Create();
  try
    SB.AppendLine('<svg class="dep-svg" viewBox="0 0 ' + IntToStr(SvgW) + ' ' + IntToStr(SvgH) + '" width="100%" role="img" aria-label="Cross-Library Dependency Graph">');
    SB.AppendLine('  <defs><marker id="arr" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="6" markerHeight="6" orient="auto-start-reverse"><path d="M0 1 L10 5 L0 9 z" fill="#64748b"/></marker></defs>');

    { Draw dependency edges (consumer -> dependency arrow) }
    for S := 0 to Length(FLibs) - 1 do
    begin
      if FLibs[S].UnitCount = 0 then Continue;
      for D := 0 to Length(FLibs) - 1 do
      begin
        if (S = D) or (FLibs[D].UnitCount = 0) then Continue;
        EdgeCnt := FLibEdges[S * Length(FLibs) + D];
        if EdgeCnt <= 0 then Continue;
        X1 := PosX[S];
        Y1 := PosY[S] + BoxH div 2;
        X2 := PosX[D] + BoxW;
        Y2 := PosY[D] + BoxH div 2;
        if X1 <= X2 then
        begin
          X1 := PosX[S] + BoxW div 2;
          X2 := PosX[D] + BoxW div 2;
        end;
        Mx := (X1 + X2) div 2;
        SB.AppendLine('  <path d="M ' + IntToStr(X1) + ' ' + IntToStr(Y1) + ' C ' + IntToStr(Mx) + ' ' + IntToStr(Y1) + ', ' +
          IntToStr(Mx) + ' ' + IntToStr(Y2) + ', ' + IntToStr(X2) + ' ' + IntToStr(Y2) +
          '" fill="none" stroke="' + FLibs[S].ColorHex + '" stroke-opacity="0.55" stroke-width="2" marker-end="url(#arr)">' +
          '<title>' + EscHtml(FLibs[S].Name + ' depends on ' + FLibs[D].Name + ' (' + IntToStr(EdgeCnt) + ' unit refs)') + '</title></path>');
      end;
    end;

    for L := 0 to Length(ActiveIdx) - 1 do
    begin
      S := ActiveIdx[L];
      X := PosX[S];
      Y := PosY[S];
      SB.AppendLine('  <a href="' + FLibs[S].PageFile + '">');
      SB.AppendLine('    <g class="svg-node">');
      SB.AppendLine('      <rect x="' + IntToStr(X) + '" y="' + IntToStr(Y) + '" width="' + IntToStr(BoxW) + '" height="' + IntToStr(BoxH) + '" rx="8" fill="#ffffff" stroke="' + FLibs[S].ColorHex + '" stroke-width="2"/>');
      SB.AppendLine('      <rect x="' + IntToStr(X) + '" y="' + IntToStr(Y) + '" width="' + IntToStr(BoxW) + '" height="7" rx="3" fill="' + FLibs[S].ColorHex + '"/>');
      SB.AppendLine('      <text x="' + IntToStr(X + BoxW div 2) + '" y="' + IntToStr(Y + 27) + '" text-anchor="middle" font-size="13" font-weight="700" fill="#0f172a">' + EscHtml(FLibs[S].Name) + '</text>');
      SB.AppendLine('      <text x="' + IntToStr(X + BoxW div 2) + '" y="' + IntToStr(Y + 45) + '" text-anchor="middle" font-size="11" fill="#475569">' + IntToStr(FLibs[S].UnitCount) + ' units &bull; ' + IntToStr(FLibs[S].TypeCount) + ' types</text>');
      SB.AppendLine('    </g>');
      SB.AppendLine('  </a>');
    end;
    SB.AppendLine('</svg>');
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function THtmlDocGenerator.BuildLibUnitsSvg(ALibIdx: Int): string;
var
  SB: TStringBuilder;
  LocalU: array of Int;
  U, ColsPerRow, BoxW, BoxH, GapX, GapY, X, Y, Col, Row, SvgW, SvgH: Int;
begin
  SetLength(LocalU, 0);
  for U := 0 to Length(FUnits) - 1 do
    if FUnits[U].LibIdx = ALibIdx then
    begin
      SetLength(LocalU, Length(LocalU) + 1);
      LocalU[Length(LocalU) - 1] := U;
    end;
  if Length(LocalU) = 0 then Exit('');
  if Length(LocalU) > 36 then Exit(''); { Large libs use sortable grid table for legibility }

  ColsPerRow := 4;
  BoxW := 180;
  BoxH := 42;
  GapX := 24;
  GapY := 18;
  SvgW := 24 + ColsPerRow * (BoxW + GapX);
  Row := (Length(LocalU) + ColsPerRow - 1) div ColsPerRow;
  SvgH := 24 + Row * (BoxH + GapY);

  SB := TStringBuilder.Create();
  try
    SB.AppendLine('<svg class="dep-svg" viewBox="0 0 ' + IntToStr(SvgW) + ' ' + IntToStr(SvgH) + '" width="100%" role="img" aria-label="Library Units Map">');
    for U := 0 to Length(LocalU) - 1 do
    begin
      Col := U mod ColsPerRow;
      Row := U div ColsPerRow;
      X := 16 + Col * (BoxW + GapX);
      Y := 14 + Row * (BoxH + GapY);
      SB.AppendLine('  <a href="' + FUnits[LocalU[U]].PageFile + '"><g class="svg-node">');
      SB.AppendLine('    <rect x="' + IntToStr(X) + '" y="' + IntToStr(Y) + '" width="' + IntToStr(BoxW) + '" height="' + IntToStr(BoxH) + '" rx="6" fill="#ffffff" stroke="' + FLibs[ALibIdx].ColorHex + '" stroke-width="1.6"/>');
      SB.AppendLine('    <text x="' + IntToStr(X + BoxW div 2) + '" y="' + IntToStr(Y + 25) + '" text-anchor="middle" font-size="12" font-weight="600" fill="#0f172a">' + EscHtml(FUnits[LocalU[U]].Name) + '</text>');
      SB.AppendLine('  </g></a>');
    end;
    SB.AppendLine('</svg>');
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function THtmlDocGenerator.BuildUnitHierarchySvg(AUIdx: Int): string;
type
  TNodeItem = record
    Name: string;
    ParentName: string;
    Href: string;
    ColorHex: string;
    Depth: Int;
    YPos: Int;
  end;
var
  SB: TStringBuilder;
  Nodes: array of TNodeItem;
  T, I, J, Depth, MaxDepth, CurY, X, Y, Px, Py, BoxW, BoxH, SvgW, SvgH: Int;
  PIdx: Int;
begin
  SetLength(Nodes, 0);
  for T := 0 to Length(FTypes) - 1 do
  begin
    if (FTypes[T].UnitIdx <> AUIdx) or (FTypes[T].KindStr <> 'class') then Continue;
    I := Length(Nodes);
    SetLength(Nodes, I + 1);
    Nodes[I].Name := FTypes[T].Name + FTypes[T].TypeParams;
    Nodes[I].ParentName := FTypes[T].ParentName;
    Nodes[I].Href := '#' + FTypes[T].Anchor;
    Nodes[I].ColorHex := FLibs[FTypes[T].LibIdx].ColorHex;
    Nodes[I].Depth := 1;

    { Add ancestor node if not already in Nodes }
    PIdx := -1;
    for J := 0 to Length(Nodes) - 1 do
      if SameText(StripGenericArgs(Nodes[J].Name), FTypes[T].ParentName) then begin PIdx := J; Break; end;
    if PIdx < 0 then
    begin
      J := Length(Nodes);
      SetLength(Nodes, J + 1);
      Nodes[J].Name := FTypes[T].ParentName;
      Nodes[J].ParentName := '';
      PIdx := FindTypeIndex(FTypes[T].ParentName);
      if PIdx >= 0 then
      begin
        Nodes[J].Href := FUnits[FTypes[PIdx].UnitIdx].PageFile + '#' + FTypes[PIdx].Anchor;
        Nodes[J].ColorHex := FLibs[FTypes[PIdx].LibIdx].ColorHex;
      end
      else
      begin
        Nodes[J].Href := '';
        Nodes[J].ColorHex := '#64748b';
      end;
      Nodes[J].Depth := 0;
    end;
  end;

  if Length(Nodes) = 0 then Exit('');

  { Compute depths up to 4 hops }
  MaxDepth := 1;
  for J := 0 to 4 do
    for I := 0 to Length(Nodes) - 1 do
      if Nodes[I].ParentName <> '' then
      begin
        for T := 0 to Length(Nodes) - 1 do
          if SameText(StripGenericArgs(Nodes[T].Name), Nodes[I].ParentName) then
          begin
            Depth := Nodes[T].Depth + 1;
            if Depth > Nodes[I].Depth then Nodes[I].Depth := Depth;
            if Nodes[I].Depth > MaxDepth then MaxDepth := Nodes[I].Depth;
          end;
      end;

  BoxW := 188;
  BoxH := 34;
  CurY := 16;
  for Depth := 0 to MaxDepth do
  begin
    for I := 0 to Length(Nodes) - 1 do
      if Nodes[I].Depth = Depth then
      begin
        Nodes[I].YPos := CurY;
        CurY := CurY + BoxH + 14;
      end;
  end;
  SvgW := 36 + (MaxDepth + 1) * (BoxW + 52);
  SvgH := CurY + 12;

  SB := TStringBuilder.Create();
  try
    SB.AppendLine('<svg class="dep-svg" viewBox="0 0 ' + IntToStr(SvgW) + ' ' + IntToStr(SvgH) + '" width="100%" role="img" aria-label="Unit Class Inheritance Diagram">');
    { Edges }
    for I := 0 to Length(Nodes) - 1 do
    begin
      if Nodes[I].ParentName = '' then Continue;
      for T := 0 to Length(Nodes) - 1 do
        if SameText(StripGenericArgs(Nodes[T].Name), Nodes[I].ParentName) then
        begin
          Px := 18 + Nodes[T].Depth * (BoxW + 52) + BoxW;
          Py := Nodes[T].YPos + BoxH div 2;
          X := 18 + Nodes[I].Depth * (BoxW + 52);
          Y := Nodes[I].YPos + BoxH div 2;
          SB.AppendLine('  <path d="M ' + IntToStr(Px) + ' ' + IntToStr(Py) + ' C ' + IntToStr((Px + X) div 2) + ' ' + IntToStr(Py) + ', ' +
            IntToStr((Px + X) div 2) + ' ' + IntToStr(Y) + ', ' + IntToStr(X) + ' ' + IntToStr(Y) +
            '" fill="none" stroke="' + Nodes[I].ColorHex + '" stroke-width="1.8"/>');
        end;
    end;
    { Nodes }
    for I := 0 to Length(Nodes) - 1 do
    begin
      X := 18 + Nodes[I].Depth * (BoxW + 52);
      Y := Nodes[I].YPos;
      if Nodes[I].Href <> '' then SB.AppendLine('  <a href="' + Nodes[I].Href + '">');
      SB.AppendLine('    <g class="svg-node">');
      SB.AppendLine('      <rect x="' + IntToStr(X) + '" y="' + IntToStr(Y) + '" width="' + IntToStr(BoxW) + '" height="' + IntToStr(BoxH) + '" rx="6" fill="#ffffff" stroke="' + Nodes[I].ColorHex + '" stroke-width="1.8"/>');
      SB.AppendLine('      <text x="' + IntToStr(X + BoxW div 2) + '" y="' + IntToStr(Y + 21) + '" text-anchor="middle" font-size="12" font-weight="600" fill="#0f172a">' + EscHtml(Nodes[I].Name) + '</text>');
      SB.AppendLine('    </g>');
      if Nodes[I].Href <> '' then SB.AppendLine('  </a>');
    end;
    SB.AppendLine('</svg>');
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

function THtmlDocGenerator.BuildGlobalHierarchySvg(): string;
var
  SB: TStringBuilder;
  Roots: array[0..7] of string;
  BoxW, BoxH, CurY, R, T, ChildCount, X, Y, SvgW, SvgH, RootX, RootY: Int;
begin
  Roots[0] := 'TObject';
  Roots[1] := 'TComponent';
  Roots[2] := 'TControl';
  Roots[3] := 'TWinControl';
  Roots[4] := 'TD2DPaintBox';
  Roots[5] := 'TPanel';
  Roots[6] := 'TCommonDialog';
  Roots[7] := 'TUiLayout';

  BoxW := 186;
  BoxH := 30;
  RootX := 24;
  CurY := 18;
  SB := TStringBuilder.Create();
  try
    { Compute height dynamically }
    for R := 0 to 7 do
    begin
      ChildCount := 0;
      for T := 0 to Length(FTypes) - 1 do
        if (FTypes[T].KindStr = 'class') and SameText(FTypes[T].ParentName, Roots[R]) then
        begin
          Inc(ChildCount);
          if ChildCount <= 12 then CurY := CurY + 36;
        end;
      if ChildCount = 0 then CurY := CurY + 42 else CurY := CurY + 14;
    end;
    SvgW := 760;
    SvgH := CurY + 20;
    SB.AppendLine('<svg class="dep-svg" viewBox="0 0 ' + IntToStr(SvgW) + ' ' + IntToStr(SvgH) + '" width="100%" role="img" aria-label="Core Class Hierarchy Overview">');
    CurY := 18;
    for R := 0 to 7 do
    begin
      RootY := CurY;
      T := FindTypeIndex(Roots[R]);
      if T >= 0 then SB.AppendLine('  <a href="' + FUnits[FTypes[T].UnitIdx].PageFile + '#' + FTypes[T].Anchor + '">');
      SB.AppendLine('  <rect x="' + IntToStr(RootX) + '" y="' + IntToStr(RootY) + '" width="' + IntToStr(BoxW) + '" height="' + IntToStr(BoxH) + '" rx="6" fill="#0f172a"/>');
      SB.AppendLine('  <text x="' + IntToStr(RootX + BoxW div 2) + '" y="' + IntToStr(RootY + 19) + '" text-anchor="middle" font-size="12" font-weight="700" fill="#ffffff">' + EscHtml(Roots[R]) + '</text>');
      if T >= 0 then SB.AppendLine('  </a>');

      ChildCount := 0;
      for T := 0 to Length(FTypes) - 1 do
      begin
        if (FTypes[T].KindStr = 'class') and SameText(FTypes[T].ParentName, Roots[R]) then
        begin
          Inc(ChildCount);
          if ChildCount > 12 then Break;
          X := RootX + BoxW + 76 + ((ChildCount - 1) div 6) * (BoxW + 24);
          Y := RootY + ((ChildCount - 1) mod 6) * 36;
          SB.AppendLine('  <path d="M ' + IntToStr(RootX + BoxW) + ' ' + IntToStr(RootY + 15) + ' L ' + IntToStr(X) + ' ' + IntToStr(Y + 15) + '" stroke="#94a3b8" stroke-width="1.4" fill="none"/>');
          SB.AppendLine('  <a href="' + FUnits[FTypes[T].UnitIdx].PageFile + '#' + FTypes[T].Anchor + '"><g class="svg-node">');
          SB.AppendLine('    <rect x="' + IntToStr(X) + '" y="' + IntToStr(Y) + '" width="' + IntToStr(BoxW) + '" height="' + IntToStr(BoxH) + '" rx="6" fill="#ffffff" stroke="' + FLibs[FTypes[T].LibIdx].ColorHex + '" stroke-width="1.8"/>');
          SB.AppendLine('    <text x="' + IntToStr(X + BoxW div 2) + '" y="' + IntToStr(Y + 19) + '" text-anchor="middle" font-size="11.5" font-weight="600" fill="#0f172a">' + EscHtml(FTypes[T].Name) + '</text>');
          SB.AppendLine('  </g></a>');
        end;
      end;
      if ChildCount = 0 then CurY := CurY + 42
      else if ChildCount <= 6 then CurY := CurY + ChildCount * 36 + 14
      else CurY := CurY + 6 * 36 + 14;
    end;
    SB.AppendLine('</svg>');
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

procedure THtmlDocGenerator.EmitAssets();
var
  SB: TStringBuilder;
  I: Int;
begin
  SB := TStringBuilder.Create();
  try
    SB.AppendLine(':root{--bg:#f8fafc;--surface:#ffffff;--surface2:#f1f5f9;--border:#e2e8f0;--text:#0f172a;--muted:#475569;--accent:#0078d4;--code-bg:#0f172a;--code-fg:#e2e8f0;--kw:#7dd3fc;--ty:#fde047;--str:#86efac;--cmt:#94a3b8;--topbar:#103a68}');
    SB.AppendLine('[data-theme="dark"]{--bg:#0f172a;--surface:#1e293b;--surface2:#0b1220;--border:#334155;--text:#f1f5f9;--muted:#94a3b8;--accent:#38bdf8;--code-bg:#020617;--code-fg:#e2e8f0;--topbar:#0b1220}');
    SB.AppendLine('*{box-sizing:border-box}body{margin:0;font-family:"Segoe UI",system-ui,-apple-system,sans-serif;background:var(--bg);color:var(--text);line-height:1.55}');
    SB.AppendLine('a{color:var(--accent);text-decoration:none}a:hover{text-decoration:underline}');
    SB.AppendLine('.topbar{position:sticky;top:0;z-index:50;display:flex;align-items:center;justify-content:space-between;gap:16px;padding:10px 20px;background:var(--topbar);color:#fff;box-shadow:0 2px 10px rgba(0,0,0,.18)}');
    SB.AppendLine('.brand{display:flex;align-items:center;gap:10px}.brand-logo{color:#fff;font-weight:700;font-size:17px;text-decoration:none}.brand-badge{background:rgba(255,255,255,.15);padding:2px 8px;border-radius:99px;font-size:11px}');
    SB.AppendLine('.topnav{display:flex;gap:8px}.topnav a{color:rgba(255,255,255,.85);padding:5px 10px;border-radius:6px;font-size:13px}.topnav a.active,.topnav a:hover{background:rgba(255,255,255,.18);color:#fff;text-decoration:none}');
    SB.AppendLine('.top-actions{display:flex;align-items:center;gap:10px}.search-wrap{position:relative}.search-wrap input{width:280px;padding:6px 12px;border-radius:6px;border:1px solid rgba(255,255,255,.25);background:rgba(255,255,255,.12);color:#fff;font-size:13px}.search-wrap input::placeholder{color:rgba(255,255,255,.65)}');
    SB.AppendLine('.search-drop{position:absolute;top:108%;right:0;width:440px;max-height:420px;overflow:auto;background:var(--surface);color:var(--text);border:1px solid var(--border);border-radius:8px;box-shadow:0 12px 32px rgba(0,0,0,.25);z-index:99}');
    SB.AppendLine('.s-item{display:flex;justify-content:space-between;align-items:center;padding:8px 12px;border-bottom:1px solid var(--border);font-size:13px}.s-item:hover{background:var(--surface2);text-decoration:none}');
    SB.AppendLine('.btn-icon{background:rgba(255,255,255,.15);color:#fff;border:1px solid rgba(255,255,255,.25);padding:5px 10px;border-radius:6px;cursor:pointer;font-size:12px}');
    SB.AppendLine('.shell{display:grid;grid-template-columns:265px minmax(0,1fr);min-height:calc(100vh - 52px)}');
    SB.AppendLine('.sidebar{border-right:1px solid var(--border);background:var(--surface);padding:12px;position:sticky;top:52px;height:calc(100vh - 52px);overflow-y:auto}');
    SB.AppendLine('.sb-filter-wrap input{width:100%;padding:6px 10px;border:1px solid var(--border);border-radius:6px;background:var(--bg);color:var(--text);margin-bottom:10px;font-size:12.5px}');
    SB.AppendLine('.sb-pkg summary{display:flex;align-items:center;gap:6px;cursor:pointer;font-weight:600;font-size:13px;padding:5px 4px;border-radius:4px}.sb-pkg summary:hover{background:var(--surface2)}');
    SB.AppendLine('.sb-pkg .dot{width:9px;height:9px;border-radius:50%;display:inline-block;flex-shrink:0}.sb-pkg .cnt{margin-left:auto;font-size:11px;color:var(--muted)}');
    SB.AppendLine('.sb-units{list-style:none;margin:2px 0 8px 14px;padding:0;border-left:1px solid var(--border)}.sb-units a{display:block;padding:3px 10px;font-size:12.5px;color:var(--muted);border-radius:0 4px 4px 0}.sb-units a.active,.sb-units a:hover{color:var(--accent);background:var(--surface2);font-weight:600}');
    SB.AppendLine('.content{padding:24px 32px;max-width:1280px;width:100%}');
    SB.AppendLine('h1{margin:0 0 8px;font-size:26px}h2{margin:24px 0 10px;font-size:19px;border-bottom:1px solid var(--border);padding-bottom:6px}h3{margin:18px 0 8px;font-size:15.5px}');
    SB.AppendLine('.kpi-grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(175px,1fr));gap:14px;margin:16px 0 22px}');
    SB.AppendLine('.kpi-card{background:var(--surface);border:1px solid var(--border);border-radius:10px;padding:14px 16px}.kpi-val{font-size:26px;font-weight:700;color:var(--accent)}.kpi-lbl{font-size:12.5px;color:var(--muted)}');
    SB.AppendLine('.card{background:var(--surface);border:1px solid var(--border);border-radius:10px;padding:18px 20px;margin-bottom:18px}');
    SB.AppendLine('.badge{display:inline-block;padding:2px 8px;border-radius:99px;font-size:11.5px;font-weight:600;background:var(--surface2);border:1px solid var(--border);color:var(--text);margin:2px 4px 2px 0}');
    SB.AppendLine('.badge-kind{background:rgba(0,120,212,.12);color:var(--accent);border-color:rgba(0,120,212,.25)}');
    SB.AppendLine('table{width:100%;border-collapse:collapse;margin:10px 0 16px;font-size:13px;background:var(--surface);border:1px solid var(--border)}th,td{padding:8px 10px;border-bottom:1px solid var(--border);text-align:left;vertical-align:top}th{background:var(--surface2);font-weight:600}');
    SB.AppendLine('code,pre{font-family:Consolas,"Cascadia Code",monospace;font-size:12.5px}');
    SB.AppendLine('.code-box{position:relative;margin:8px 0 14px}.code-box pre{margin:0;padding:14px 16px;background:var(--code-bg);color:var(--code-fg);border-radius:8px;overflow-x:auto}');
    SB.AppendLine('.copy-btn{position:absolute;top:8px;right:8px;background:rgba(255,255,255,.14);color:#fff;border:1px solid rgba(255,255,255,.25);border-radius:5px;padding:3px 9px;font-size:11px;cursor:pointer}.copy-btn:hover{background:rgba(255,255,255,.26)}');
    SB.AppendLine('.tok-kw{color:var(--kw);font-weight:600}.tok-type{color:var(--ty)}.tok-unit{color:#a5f3fc;text-decoration:underline}.tok-str{color:var(--str)}.tok-cmt{color:var(--cmt);font-style:italic}');
    SB.AppendLine('.dep-svg{background:var(--surface);border:1px solid var(--border);border-radius:10px;padding:8px;max-width:100%;height:auto}.svg-node:hover rect{filter:drop-shadow(0 3px 8px rgba(0,120,212,.28))}');
    SB.AppendLine('.alpha-bar{display:flex;flex-wrap:wrap;gap:6px;margin:12px 0}.alpha-bar a{padding:3px 9px;border:1px solid var(--border);border-radius:5px;background:var(--surface);font-size:12.5px;font-weight:600}');
    SB.AppendLine('.tree-ul{list-style:none;padding-left:18px;border-left:1px dashed var(--border)}.tree-ul li{margin:4px 0}');
    SB.AppendLine('.doc-footer{margin-top:32px;padding-top:14px;border-top:1px solid var(--border);font-size:12px;color:var(--muted)}');
    SB.AppendLine('@media(max-width:900px){.shell{grid-template-columns:1fr}.sidebar{position:static;height:auto}}');
    WriteOutFile('assets\style.css', SB.ToString());

    SB.Clear();
    SB.AppendLine('(function(){');
    SB.AppendLine('  var root=document.documentElement;');
    SB.AppendLine('  var saved=localStorage.getItem("libinfo_theme")||"light";');
    SB.AppendLine('  root.setAttribute("data-theme",saved);');
    SB.AppendLine('  var tb=document.getElementById("themeBtn");');
    SB.AppendLine('  if(tb){tb.addEventListener("click",function(){');
    SB.AppendLine('    var nxt=root.getAttribute("data-theme")==="dark"?"light":"dark";');
    SB.AppendLine('    root.setAttribute("data-theme",nxt);localStorage.setItem("libinfo_theme",nxt);');
    SB.AppendLine('  });}');
    SB.AppendLine('  var sf=document.getElementById("sbFilter");');
    SB.AppendLine('  if(sf){sf.addEventListener("input",function(){');
    SB.AppendLine('    var q=sf.value.trim().toLowerCase();');
    SB.AppendLine('    document.querySelectorAll(".sb-units li").forEach(function(li){');
    SB.AppendLine('      var u=li.getAttribute("data-u")||"";');
    SB.AppendLine('      li.style.display=(!q||u.indexOf(q)>=0)?"":"none";');
    SB.AppendLine('    });');
    SB.AppendLine('  });}');
    SB.AppendLine('  var gs=document.getElementById("globalSearch"),sd=document.getElementById("searchDrop");');
    SB.AppendLine('  if(gs&&sd&&window.LIBINFO_SEARCH){');
    SB.AppendLine('    document.addEventListener("keydown",function(e){if(e.key==="/"&&document.activeElement!==gs){e.preventDefault();gs.focus();}});');
    SB.AppendLine('    gs.addEventListener("input",function(){');
    SB.AppendLine('      var q=gs.value.trim().toLowerCase();');
    SB.AppendLine('      if(!q){sd.hidden=true;sd.innerHTML="";return;}');
    SB.AppendLine('      var hits=[];for(var i=0;i<window.LIBINFO_SEARCH.length;i++){var it=window.LIBINFO_SEARCH[i];if(it.n.toLowerCase().indexOf(q)>=0||it.u.toLowerCase().indexOf(q)>=0){hits.push(it);if(hits.length>=18)break;}}');
    SB.AppendLine('      if(!hits.length){sd.innerHTML="<div class=\"s-item\">No matches</div>";sd.hidden=false;return;}');
    SB.AppendLine('      sd.innerHTML=hits.map(function(h){return "<a class=\"s-item\" href=\""+h.h+"\"><span><strong>"+h.n+"</strong> <small>("+h.u+")</small></span><span class=\"badge badge-kind\">"+h.k+"</span></a>";}).join("");');
    SB.AppendLine('      sd.hidden=false;');
    SB.AppendLine('    });');
    SB.AppendLine('    document.addEventListener("click",function(e){if(!gs.contains(e.target)&&!sd.contains(e.target))sd.hidden=true;});');
    SB.AppendLine('  }');
    SB.AppendLine('  document.querySelectorAll(".copy-btn").forEach(function(btn){');
    SB.AppendLine('    btn.addEventListener("click",function(){');
    SB.AppendLine('      var pre=btn.parentElement.querySelector("pre");if(!pre)return;');
    SB.AppendLine('      var txt=pre.innerText;');
    SB.AppendLine('      if(navigator.clipboard){navigator.clipboard.writeText(txt);}');
    SB.AppendLine('      btn.textContent="Copied!";setTimeout(function(){btn.textContent="Copy";},1200);');
    SB.AppendLine('    });');
    SB.AppendLine('  });');
    SB.AppendLine('})();');
    WriteOutFile('assets\app.js', SB.ToString());

    SB.Clear();
    SB.AppendLine('window.LIBINFO_SEARCH=[');
    for I := 0 to Length(FSyms) - 1 do
    begin
      SB.Append('{"n":"' + EscJs(FSyms[I].Name) + '","k":"' + EscJs(FSyms[I].Kind) +
        '","u":"' + EscJs(FSyms[I].UnitName) + '","l":"' + EscJs(FSyms[I].LibName) +
        '","h":"' + EscJs(FSyms[I].Href) + '"}');
      if I < Length(FSyms) - 1 then SB.AppendLine(',') else SB.AppendLine('');
    end;
    SB.AppendLine('];');
    WriteOutFile('assets\search_index.js', SB.ToString());
  finally
    SB.Free();
  end;
end;

procedure THtmlDocGenerator.EmitIndexHtml();
var
  SB: TStringBuilder;
  L, TotalU, TotalT, TotalR, ActiveLibs: Int;
begin
  TotalU := Length(FUnits);
  TotalT := Length(FTypes);
  TotalR := 0;
  ActiveLibs := 0;
  for L := 0 to Length(FLibs) - 1 do
  begin
    if FLibs[L].UnitCount > 0 then Inc(ActiveLibs);
    TotalR := TotalR + FLibs[L].RoutineCount;
  end;

  SB := TStringBuilder.Create();
  try
    AppendHtmlHead(SB, 'Overview', 'overview');
    AppendSidebar(SB, -1, -1);
    SB.AppendLine('<h1>Blaise Object Pascal Win64 SDK — API Documentation</h1>');
    SB.AppendLine('<p class="muted">Offline Javadoc-style reference with interactive cross-library dependency graphs, class inheritance SVG diagrams, symbol search, and copyable usage templates.</p>');
    SB.AppendLine('<div class="kpi-grid">');
    SB.AppendLine('  <div class="kpi-card"><div class="kpi-val">' + IntToStr(ActiveLibs) + '</div><div class="kpi-lbl">Libraries (.a)</div></div>');
    SB.AppendLine('  <div class="kpi-card"><div class="kpi-val">' + IntToStr(TotalU) + '</div><div class="kpi-lbl">Units</div></div>');
    SB.AppendLine('  <div class="kpi-card"><div class="kpi-val">' + IntToStr(TotalT) + '</div><div class="kpi-lbl">Types &amp; Classes</div></div>');
    SB.AppendLine('  <div class="kpi-card"><div class="kpi-val">' + IntToStr(TotalR) + '</div><div class="kpi-lbl">Top-Level Routines</div></div>');
    SB.AppendLine('  <div class="kpi-card"><div class="kpi-val">' + IntToStr(ExplainCount()) + '</div><div class="kpi-lbl"><a href="errors.html">Explain Error Codes</a></div></div>');
    SB.AppendLine('</div>');

    SB.AppendLine('<div class="card"><strong>User Guides:</strong> ' +
      '<a class="badge" href="errors.html">Error &amp; Lint Catalog (libinfo --explain)</a> ' +
      '<a class="badge" href="debug.html">Debugging &amp; lib-debug Workflow</a> ' +
      '<a class="badge" href="delphi.html">Delphi 7 / Delphi 2010 Compatibility (libdelphi.a)</a></div>');

    SB.AppendLine('<h2>Cross-Library Dependency Graph</h2>');
    SB.AppendLine('<div class="card">' + BuildCrossLibSvg() + '</div>');

    SB.AppendLine('<h2>Libraries Overview (Release vs lib-debug)</h2>');
    SB.AppendLine('<table><thead><tr><th>Library</th><th>Units</th><th>Types</th><th>Routines</th><th>Release (KB)</th><th>Debug (lib-debug KB)</th><th>Description</th></tr></thead><tbody>');
    for L := 0 to Length(FLibs) - 1 do
    begin
      if FLibs[L].UnitCount = 0 then Continue;
      SB.AppendLine('<tr><td><span class="dot" style="display:inline-block;width:10px;height:10px;border-radius:50%;background:' +
        FLibs[L].ColorHex + ';margin-right:6px"></span><a href="' + FLibs[L].PageFile + '"><strong>' +
        EscHtml(FLibs[L].Name) + '</strong></a></td><td>' + IntToStr(FLibs[L].UnitCount) + '</td><td>' +
        IntToStr(FLibs[L].TypeCount) + '</td><td>' + IntToStr(FLibs[L].RoutineCount) + '</td><td>' +
        IntToStr((FLibs[L].RelSizeBytes + 512) div 1024) + ' KB</td><td>' +
        IntToStr((FLibs[L].DbgSizeBytes + 512) div 1024) + ' KB</td><td>Package reference &amp; unit dependencies</td></tr>');
    end;
    SB.AppendLine('</tbody></table>');
    AppendFooter(SB);
    WriteOutFile('index.html', SB.ToString());
  finally
    SB.Free();
  end;
end;

procedure THtmlDocGenerator.EmitHierarchyHtml();
var
  SB: TStringBuilder;
  T: Int;

  function HasLocalParentType(const AParent: string): Boolean;
  var
    K: Int;
  begin
    if AParent = '' then Exit(False);
    for K := 0 to Length(FTypes) - 1 do
      if (FTypes[K].KindStr = 'class') and SameText(FTypes[K].Name, AParent) then Exit(True);
    Result := False;
  end;

  procedure EmitBranch(const ANode: string; ADepth: Int);
  var
    K: Int;
    Href, LibBadge: string;
  begin
    if ADepth > 12 then Exit;
    SB.AppendLine('<ul class="tree-ul">');
    for K := 0 to Length(FTypes) - 1 do
    begin
      if (FTypes[K].KindStr = 'class') and SameText(FTypes[K].ParentName, ANode) then
      begin
        Href := FUnits[FTypes[K].UnitIdx].PageFile + '#' + FTypes[K].Anchor;
        LibBadge := '<span class="badge" style="border-color:' + FLibs[FTypes[K].LibIdx].ColorHex + '">' + EscHtml(FLibs[FTypes[K].LibIdx].Name) + '</span>';
        SB.AppendLine('<li><a href="' + Href + '"><strong>' + EscHtml(FTypes[K].Name + FTypes[K].TypeParams) + '</strong></a> <small>(' + EscHtml(FUnits[FTypes[K].UnitIdx].Name) + ')</small> ' + LibBadge);
        EmitBranch(FTypes[K].Name, ADepth + 1);
        SB.AppendLine('</li>');
      end;
    end;
    SB.AppendLine('</ul>');
  end;

begin
  SB := TStringBuilder.Create();
  try
    AppendHtmlHead(SB, 'Global Class Hierarchy', 'hierarchy');
    AppendSidebar(SB, -1, -1);
    SB.AppendLine('<h1>Global Object Inheritance Hierarchy</h1>');
    SB.AppendLine('<h2>Visual Root Class Diagram (Clickable SVG)</h2>');
    SB.AppendLine('<div class="card">' + BuildGlobalHierarchySvg() + '</div>');

    SB.AppendLine('<h2>Complete Class Tree Across All Libraries</h2>');
    SB.AppendLine('<div class="card">');
    SB.AppendLine('<ul class="tree-ul"><li><strong>TObject</strong>');
    EmitBranch('TObject', 0);
    SB.AppendLine('</li>');
    for T := 0 to Length(FTypes) - 1 do
      if (FTypes[T].KindStr = 'class') and (not SameText(FTypes[T].ParentName, 'TObject')) and
         (not HasLocalParentType(FTypes[T].ParentName)) then
      begin
        SB.AppendLine('<li><strong>' + EscHtml(FTypes[T].ParentName) + '</strong> (external / root)');
        EmitBranch(FTypes[T].ParentName, 0);
        SB.AppendLine('</li>');
      end;
    SB.AppendLine('</ul></div>');
    AppendFooter(SB);
    WriteOutFile('hierarchy.html', SB.ToString());
  finally
    SB.Free();
  end;
end;

procedure THtmlDocGenerator.EmitAllIndexHtml();
var
  SB: TStringBuilder;
  I, C: Int;
  FirstC, CurGroup: string;
begin
  SB := TStringBuilder.Create();
  try
    AppendHtmlHead(SB, 'Symbol Index (A-Z)', 'all');
    AppendSidebar(SB, -1, -1);
    SB.AppendLine('<h1>Alphabetical Symbol Index (' + IntToStr(Length(FSyms)) + ' symbols)</h1>');
    SB.AppendLine('<div class="alpha-bar">');
    for C := Ord('A') to Ord('Z') do
      SB.Append('<a href="#grp-' + Chr(C) + '">' + Chr(C) + '</a>');
    SB.AppendLine('<a href="#grp-other">_</a></div>');

    CurGroup := '';
    for I := 0 to Length(FSyms) - 1 do
    begin
      if Length(FSyms[I].LowName) > 0 then
      begin
        if (FSyms[I].LowName[0] >= Ord('a')) and (FSyms[I].LowName[0] <= Ord('z')) then
          FirstC := Chr(FSyms[I].LowName[0] - 32)
        else
          FirstC := 'other';
      end
      else
        FirstC := 'other';

      if FirstC <> CurGroup then
      begin
        if CurGroup <> '' then SB.AppendLine('</tbody></table>');
        CurGroup := FirstC;
        SB.AppendLine('<h2 id="grp-' + CurGroup + '">' + CurGroup + '</h2>');
        SB.AppendLine('<table><thead><tr><th>Symbol</th><th>Kind</th><th>Unit</th><th>Library</th><th>Declaration Preview</th></tr></thead><tbody>');
      end;
      SB.AppendLine('<tr><td><a href="' + FSyms[I].Href + '"><strong>' + EscHtml(FSyms[I].Name) +
        '</strong></a></td><td><span class="badge badge-kind">' + EscHtml(FSyms[I].Kind) + '</span></td><td>' +
        EscHtml(FSyms[I].UnitName) + '</td><td>' + EscHtml(FSyms[I].LibName) + '</td><td><code>' +
        EscHtml(FSyms[I].SigPreview) + '</code></td></tr>');
    end;
    if CurGroup <> '' then SB.AppendLine('</tbody></table>');
    AppendFooter(SB);
    WriteOutFile('index-all.html', SB.ToString());
  finally
    SB.Free();
  end;
end;

procedure THtmlDocGenerator.EmitLibPage(ALibIdx: Int);
var
  SB: TStringBuilder;
  I, LCount, U: Int;
  HasDeps, HasUsedBy: Boolean;
begin
  LCount := Length(FLibs);
  SB := TStringBuilder.Create();
  try
    AppendHtmlHead(SB, FLibs[ALibIdx].Name, '');
    AppendSidebar(SB, ALibIdx, -1);
    SB.AppendLine('<h1>Library <code>' + EscHtml(FLibs[ALibIdx].Name) + '</code></h1>');
    SB.AppendLine('<p><span class="badge">' + IntToStr(FLibs[ALibIdx].UnitCount) + ' units</span>' +
      '<span class="badge">' + IntToStr(FLibs[ALibIdx].TypeCount) + ' types</span>' +
      '<span class="badge">' + IntToStr(FLibs[ALibIdx].RoutineCount) + ' routines</span>' +
      '<span class="badge">Release: ' + IntToStr((FLibs[ALibIdx].RelSizeBytes + 512) div 1024) + ' KB</span>' +
      '<span class="badge">Debug: ' + IntToStr((FLibs[ALibIdx].DbgSizeBytes + 512) div 1024) + ' KB</span></p>');

    SB.AppendLine('<div class="card"><h3>Cross-Library Dependencies</h3>');
    SB.Append('<div><strong>Depends On:</strong> ');
    HasDeps := False;
    for I := 0 to LCount - 1 do
      if (I <> ALibIdx) and (FLibEdges[ALibIdx * LCount + I] > 0) then
      begin
        HasDeps := True;
        SB.Append('<a class="badge" href="' + FLibs[I].PageFile + '">' + EscHtml(FLibs[I].Name) +
          ' (' + IntToStr(FLibEdges[ALibIdx * LCount + I]) + ')</a>');
      end;
    if not HasDeps then SB.Append('<span class="muted">None (self-contained)</span>');
    SB.AppendLine('</div><div style="margin-top:8px"><strong>Used By:</strong> ');
    HasUsedBy := False;
    for I := 0 to LCount - 1 do
      if (I <> ALibIdx) and (FLibEdges[I * LCount + ALibIdx] > 0) then
      begin
        HasUsedBy := True;
        SB.Append('<a class="badge" href="' + FLibs[I].PageFile + '">' + EscHtml(FLibs[I].Name) +
          ' (' + IntToStr(FLibEdges[I * LCount + ALibIdx]) + ')</a>');
      end;
    if not HasUsedBy then SB.Append('<span class="muted">Top-level library / applications</span>');
    SB.AppendLine('</div></div>');

    if BuildLibUnitsSvg(ALibIdx) <> '' then
      SB.AppendLine('<div class="card">' + BuildLibUnitsSvg(ALibIdx) + '</div>');

    SB.AppendLine('<h2>Units in ' + EscHtml(FLibs[ALibIdx].Name) + '</h2>');
    SB.AppendLine('<table><thead><tr><th>Unit</th><th>Types</th><th>Consts</th><th>Vars</th><th>Routines</th><th>Uses</th></tr></thead><tbody>');
    for U := 0 to Length(FUnits) - 1 do
    begin
      if FUnits[U].LibIdx <> ALibIdx then Continue;
      SB.AppendLine('<tr><td><a href="' + FUnits[U].PageFile + '"><strong>' + EscHtml(FUnits[U].Name) +
        '</strong></a></td><td>' + IntToStr(FUnits[U].Iface.Types.Count) + '</td><td>' +
        IntToStr(FUnits[U].Iface.Consts.Count) + '</td><td>' + IntToStr(FUnits[U].Iface.Vars.Count) +
        '</td><td>' + IntToStr(FUnits[U].Iface.Routines.Count) + '</td><td>' +
        EscHtml(FUnits[U].Iface.UsedUnits.CommaText) + '</td></tr>');
    end;
    SB.AppendLine('</tbody></table>');
    AppendFooter(SB);
    WriteOutFile(FLibs[ALibIdx].PageFile, SB.ToString());
  finally
    SB.Free();
  end;
end;

procedure THtmlDocGenerator.EmitClassOrRecordHtml(SB: TStringBuilder; AUIdx: Int;
  const ATitleName, ATypeParams: string; AIsClass: Boolean;
  const AParent: string; AImpls: TStringList;
  AFields, AMethods, AProps, ASigs: TObjectList);
var
  DeclSB, UsageSB: TStringBuilder;
  K, J: Int;
  F: TFieldDecl;
  M: TMethodDecl;
  RS: TRoutineSig;
  P: TPropertyDecl;
  FieldNames, KindLbl, Hdr, CtorCall, SampleMethod, SampleProp, RWStr, TypeDoc: string;
  TypeLine: Int;
begin
  if AIsClass then KindLbl := 'class' else KindLbl := 'record';
  TypeDoc := LookupDocTextLine(FUnits[AUIdx].Iface, 'type', '', ATitleName, '', TypeLine);
  SB.AppendLine('<div class="card" id="type-' + Slugify(ATitleName) + '">');
  if TypeLine > 0 then
    SB.AppendLine('<h3><span class="badge badge-kind">' + KindLbl + '</span> ' + EscHtml(ATitleName + ATypeParams) +
      ' <span class="badge">Line ' + IntToStr(TypeLine) + '</span></h3>')
  else
    SB.AppendLine('<h3><span class="badge badge-kind">' + KindLbl + '</span> ' + EscHtml(ATitleName + ATypeParams) + '</h3>');
  if AIsClass then
  begin
    SB.Append('<p><strong>Inherits from:</strong> ');
    if AParent <> '' then SB.Append(FormatTypeLink(AParent)) else SB.Append('<code>TObject</code>');
    if (AImpls <> nil) and (AImpls.Count > 0) then
      SB.Append(' &bull; <strong>Implements:</strong> <code>' + EscHtml(AImpls.CommaText) + '</code>');
    SB.AppendLine('</p>');
  end;
  if TypeDoc <> '' then
    SB.AppendLine('<p class="muted">' + EscHtml(TypeDoc) + '</p>');

  DeclSB := TStringBuilder.Create();
  try
    Hdr := '  ' + ATitleName + ATypeParams + ' = ';
    if AIsClass then
    begin
      Hdr := Hdr + 'class';
      if (AParent <> '') or ((AImpls <> nil) and (AImpls.Count > 0)) then
      begin
        Hdr := Hdr + '(' + AParent;
        if (AImpls <> nil) and (AImpls.Count > 0) then
        begin
          if AParent <> '' then Hdr := Hdr + ', ';
          Hdr := Hdr + AImpls.CommaText;
        end;
        Hdr := Hdr + ')';
      end;
    end
    else
      Hdr := Hdr + 'record';
    DeclSB.AppendLine(Hdr);
    if AFields <> nil then
      for K := 0 to AFields.Count - 1 do
      begin
        F := TFieldDecl(AFields.Items[K]);
        FieldNames := '';
        for J := 0 to F.Names.Count - 1 do
        begin
          if J > 0 then FieldNames := FieldNames + ', ';
          FieldNames := FieldNames + F.Names.Strings[J];
        end;
        DeclSB.AppendLine('    ' + VisLabel(F.Visibility) + ' ' + FieldNames + ': ' + F.TypeName + ';');
      end;
    if (ASigs <> nil) and (ASigs.Count > 0) then
      for K := 0 to ASigs.Count - 1 do
      begin
        RS := TRoutineSig(ASigs.Items[K]);
        DeclSB.AppendLine('    ' + VisLabel(RS.Visibility) + ' ' + RoutineSigStr(RS));
      end
    else if AMethods <> nil then
      for K := 0 to AMethods.Count - 1 do
      begin
        M := TMethodDecl(AMethods.Items[K]);
        DeclSB.AppendLine('    ' + VisLabel(M.Visibility) + ' ' + MethodDeclStr(M));
      end;
    if AProps <> nil then
      for K := 0 to AProps.Count - 1 do
      begin
        P := TPropertyDecl(AProps.Items[K]);
        DeclSB.AppendLine('    ' + VisLabel(P.Visibility) + ' ' + PropDeclStr(P));
      end;
    DeclSB.AppendLine('  end;');

    SB.AppendLine('<div class="code-box"><button type="button" class="copy-btn">Copy</button><pre><code>' +
      LinkifyPascalText(DeclSB.ToString()) + '</code></pre></div>');
  finally
    DeclSB.Free();
  end;

  if (AProps <> nil) and (AProps.Count > 0) then
  begin
    SB.AppendLine('<table><thead><tr><th>Property</th><th>Type</th><th>Access</th><th>Description</th></tr></thead><tbody>');
    for K := 0 to AProps.Count - 1 do
    begin
      P := TPropertyDecl(AProps.Items[K]);
      if (P.Visibility <> mvPublic) and (P.Visibility <> mvPublished) then Continue;
      RWStr := '';
      if P.ReadName <> '' then RWStr := 'read';
      if P.WriteName <> '' then
      begin
        if RWStr <> '' then RWStr := RWStr + ' / write' else RWStr := 'write';
      end;
      SB.AppendLine('<tr><td><code>' + EscHtml(P.Name) + '</code></td><td>' + FormatTypeLink(P.TypeName) +
        '</td><td><code>' + RWStr + '</code></td><td>' +
        FormatDocHtmlCell(FUnits[AUIdx].Iface, 'prop', ATitleName, P.Name, '') + '</td></tr>');
    end;
    SB.AppendLine('</tbody></table>');
  end;

  if ((ASigs <> nil) and (ASigs.Count > 0)) or ((AMethods <> nil) and (AMethods.Count > 0)) then
  begin
    SB.AppendLine('<table><thead><tr><th>Visibility</th><th>Method Signature</th><th>Description</th></tr></thead><tbody>');
    if (ASigs <> nil) and (ASigs.Count > 0) then
      for K := 0 to ASigs.Count - 1 do
      begin
        RS := TRoutineSig(ASigs.Items[K]);
        SB.AppendLine('<tr><td><code>' + VisLabel(RS.Visibility) + '</code></td><td><code>' +
          LinkifyPascalText(RoutineSigStr(RS)) + '</code></td><td>' +
          FormatDocHtmlCell(FUnits[AUIdx].Iface, 'method', ATitleName, RS.Name, RS.ResolvedEmitName) + '</td></tr>');
      end
    else
      for K := 0 to AMethods.Count - 1 do
      begin
        M := TMethodDecl(AMethods.Items[K]);
        SB.AppendLine('<tr><td><code>' + VisLabel(M.Visibility) + '</code></td><td><code>' +
          LinkifyPascalText(MethodDeclStr(M)) + '</code></td><td>' +
          FormatDocHtmlCell(FUnits[AUIdx].Iface, 'method', ATitleName, M.Name, M.ResolvedEmitName) + '</td></tr>');
      end;
    SB.AppendLine('</tbody></table>');
  end;

  if AIsClass then
  begin
    CtorCall := ATitleName + ATypeParams + '.Create()';
    SampleMethod := '';
    SampleProp := '';
    if (ASigs <> nil) and (ASigs.Count > 0) then
      for K := 0 to ASigs.Count - 1 do
      begin
        RS := TRoutineSig(ASigs.Items[K]);
        if (RS.Visibility <> mvPublic) and (RS.Visibility <> mvPublished) then Continue;
        if RS.IsConstructor and SameText(RS.Name, 'Create') then
          CtorCall := ATitleName + ATypeParams + '.Create(' + CallSampleArgs(RS.Params) + ')'
        else if (SampleMethod = '') and (not RS.IsConstructor) and (not SameText(RS.Name, 'Destroy')) then
          SampleMethod := '    Obj.' + RS.Name + '(' + CallSampleArgs(RS.Params) + ');';
      end;
    if AProps <> nil then
      for K := 0 to AProps.Count - 1 do
      begin
        P := TPropertyDecl(AProps.Items[K]);
        if ((P.Visibility = mvPublic) or (P.Visibility = mvPublished)) and (P.WriteName <> '') then
        begin
          SampleProp := '    Obj.' + P.Name + ' := ...; { ' + P.TypeName + ' }';
          Break;
        end;
      end;

    UsageSB := TStringBuilder.Create();
    try
      UsageSB.AppendLine('uses ' + FUnits[AUIdx].Name + ';');
      UsageSB.AppendLine('var');
      UsageSB.AppendLine('  Obj: ' + ATitleName + ATypeParams + ';');
      UsageSB.AppendLine('begin');
      UsageSB.AppendLine('  Obj := ' + CtorCall + ';');
      UsageSB.AppendLine('  try');
      if SampleProp <> '' then UsageSB.AppendLine(SampleProp);
      if SampleMethod <> '' then UsageSB.AppendLine(SampleMethod);
      UsageSB.AppendLine('  finally');
      UsageSB.AppendLine('    Obj.Free();');
      UsageSB.AppendLine('  end;');
      UsageSB.AppendLine('end.');
      SB.AppendLine('<details><summary><strong>Pascal Usage Example (' + EscHtml(ATitleName) + ')</strong></summary>');
      SB.AppendLine('<div class="code-box"><button type="button" class="copy-btn">Copy</button><pre><code>' +
        LinkifyPascalText(UsageSB.ToString()) + '</code></pre></div></details>');
    finally
      UsageSB.Free();
    end;
  end;
  SB.AppendLine('</div>');
end;

function THtmlDocGenerator.BuildUnitPageHtml(AUIdx: Int): string;
var
  SB, SimpleSB: TStringBuilder;
  Ifc: TUnitInterface;
  I, J, U2, TargetU: Int;
  UsedByHtml, UsesHtml, HierSvg, ValStr, EnStr, ParStr, UnitDoc: string;
  UnitLn: Int;
  CE: TConstEntry;
  VE: TVarEntry;
  TE: TTypeEntry;
  RS: TRoutineSig;
  Al: TTypeAliasDef;
  St: TSetTypeDef;
  En: TEnumTypeDef;
  Pr: TProceduralTypeDef;
  Rc: TRecordTypeDef;
  Cl: TClassTypeDef;
  InD: TInterfaceTypeDef;
  GT: TGenericTypeDef;
  GR: TGenericRecordDef;
  GB: TGenericBody;
  HasSimple: Boolean;
begin
  Result := '';
  Ifc := FUnits[AUIdx].Iface;
  SB := TStringBuilder.Create();
  try
    AppendHtmlHead(SB, 'unit ' + Ifc.Name, '');
    AppendSidebar(SB, FUnits[AUIdx].LibIdx, AUIdx);
    SB.AppendLine('<p class="muted"><a href="' + FLibs[FUnits[AUIdx].LibIdx].PageFile + '">' +
      EscHtml(FLibs[FUnits[AUIdx].LibIdx].Name) + '</a> &raquo; unit <strong>' + EscHtml(Ifc.Name) + '</strong></p>');
    SB.AppendLine('<h1>unit <code>' + EscHtml(Ifc.Name) + '</code></h1>');
    UnitDoc := '<p><span class="badge">Target: ' + EscHtml(Ifc.Target) + '</span>' +
      '<span class="badge">Types: ' + IntToStr(Ifc.Types.Count) + '</span>' +
      '<span class="badge">Consts: ' + IntToStr(Ifc.Consts.Count) + '</span>' +
      '<span class="badge">Vars: ' + IntToStr(Ifc.Vars.Count) + '</span>' +
      '<span class="badge">Routines: ' + IntToStr(Ifc.Routines.Count) + '</span>';
    if Ifc.SourceFile <> '' then
      UnitDoc := UnitDoc + '<span class="badge">Source: ' + EscHtml(ExtractFileName(Ifc.SourceFile)) + '</span>';
    UnitDoc := UnitDoc + '</p>';
    SB.AppendLine(UnitDoc);
    UnitDoc := LookupDocTextLine(Ifc, 'unit', '', Ifc.Name, '', UnitLn);
    if UnitDoc <> '' then
      SB.AppendLine('<div class="card"><p>' + EscHtml(UnitDoc) + '</p></div>');

    UsesHtml := '';
    for I := 0 to Ifc.UsedUnits.Count - 1 do
    begin
      TargetU := FindUnitIndex(Ifc.UsedUnits.Strings[I]);
      if TargetU >= 0 then
        UsesHtml := UsesHtml + '<a class="badge" href="' + FUnits[TargetU].PageFile + '">' +
          EscHtml(Ifc.UsedUnits.Strings[I]) + ' <small>(' + EscHtml(FLibs[FUnits[TargetU].LibIdx].Name) + ')</small></a>'
      else
        UsesHtml := UsesHtml + '<span class="badge">' + EscHtml(Ifc.UsedUnits.Strings[I]) + '</span>';
    end;
    UsedByHtml := '';
    for U2 := 0 to Length(FUnits) - 1 do
    begin
      if U2 = AUIdx then Continue;
      for I := 0 to FUnits[U2].Iface.UsedUnits.Count - 1 do
        if SameText(FUnits[U2].Iface.UsedUnits.Strings[I], Ifc.Name) then
        begin
          UsedByHtml := UsedByHtml + '<a class="badge" href="' + FUnits[U2].PageFile + '">' +
            EscHtml(FUnits[U2].Name) + ' <small>(' + EscHtml(FLibs[FUnits[U2].LibIdx].Name) + ')</small></a>';
          Break;
        end;
    end;
    SB.AppendLine('<div class="card">');
    SB.AppendLine('<div><strong>Uses:</strong> ' + UsesHtml + '</div>');
    if UsedByHtml <> '' then
      SB.AppendLine('<div style="margin-top:8px"><strong>Used By:</strong> ' + UsedByHtml + '</div>');
    SB.AppendLine('</div>');

    HierSvg := BuildUnitHierarchySvg(AUIdx);
    if HierSvg <> '' then
    begin
      SB.AppendLine('<h2>Class Inheritance Diagram</h2>');
      SB.AppendLine('<div class="card">' + HierSvg + '</div>');
    end;

    if Ifc.Consts.Count > 0 then
    begin
      SB.AppendLine('<h2 id="consts">Constants</h2>');
      SB.AppendLine('<table><thead><tr><th>Name</th><th>Value</th><th>Description</th></tr></thead><tbody>');
      for I := 0 to Ifc.Consts.Count - 1 do
      begin
        CE := TConstEntry(Ifc.Consts.Items[I]);
        if CE.Decl.IsString then ValStr := '''' + CE.Decl.StrVal + ''''
        else if CE.Decl.IsFloat then ValStr := CE.Decl.StrVal
        else ValStr := IntToStr(CE.Decl.IntVal);
        SB.AppendLine('<tr><td><code>' + EscHtml(CE.Decl.Name) + '</code></td><td><code>' + EscHtml(ValStr) + '</code></td><td>' +
          FormatDocHtmlCell(Ifc, 'const', '', CE.Decl.Name, CE.Decl.ResolvedEmitName) + '</td></tr>');
      end;
      SB.AppendLine('</tbody></table>');
    end;

    if Ifc.Vars.Count > 0 then
    begin
      SB.AppendLine('<h2 id="vars">Global Variables</h2>');
      SB.AppendLine('<table><thead><tr><th>Name</th><th>Type</th><th>Description</th></tr></thead><tbody>');
      for I := 0 to Ifc.Vars.Count - 1 do
      begin
        VE := TVarEntry(Ifc.Vars.Items[I]);
        SB.AppendLine('<tr><td><code>' + EscHtml(VE.Name) + '</code></td><td>' + FormatTypeLink(VE.TypeRef.TypeName) + '</td><td>' +
          FormatDocHtmlCell(Ifc, 'var', '', VE.Name, '') + '</td></tr>');
      end;
      SB.AppendLine('</tbody></table>');
    end;

    HasSimple := False;
    for I := 0 to Ifc.Types.Count - 1 do
    begin
      TE := TTypeEntry(Ifc.Types.Items[I]);
      if (TE.Def = nil) or (TE.Def is TTypeAliasDef) or (TE.Def is TSetTypeDef) or
         (TE.Def is TEnumTypeDef) or (TE.Def is TProceduralTypeDef) then
      begin HasSimple := True; Break; end;
    end;
    if HasSimple then
    begin
      SimpleSB := TStringBuilder.Create();
      try
        SimpleSB.AppendLine('type');
        for I := 0 to Ifc.Types.Count - 1 do
        begin
          TE := TTypeEntry(Ifc.Types.Items[I]);
          if TE.Def = nil then SimpleSB.AppendLine('  ' + TE.Name + ';')
          else if TE.Def is TTypeAliasDef then
          begin
            Al := TTypeAliasDef(TE.Def);
            if Al.IsSubrange then SimpleSB.AppendLine('  ' + TE.Name + ' = ' + IntToStr(Al.SubrangeLow) + '..' + IntToStr(Al.SubrangeHigh) + ';')
            else SimpleSB.AppendLine('  ' + TE.Name + ' = ' + Al.TypeName + ';');
          end
          else if TE.Def is TSetTypeDef then
          begin
            St := TSetTypeDef(TE.Def);
            SimpleSB.AppendLine('  ' + TE.Name + ' = set of ' + St.BaseTypeName + ';');
          end
          else if TE.Def is TEnumTypeDef then
          begin
            En := TEnumTypeDef(TE.Def);
            EnStr := '';
            for J := 0 to En.Members.Count - 1 do
            begin
              if J > 0 then EnStr := EnStr + ', ';
              EnStr := EnStr + En.Members.Strings[J];
            end;
            SimpleSB.AppendLine('  ' + TE.Name + ' = (' + EnStr + ');');
          end
          else if TE.Def is TProceduralTypeDef then
          begin
            Pr := TProceduralTypeDef(TE.Def);
            ParStr := ParamsStr(Pr.Params);
            if Pr.IsFunction then EnStr := 'function(' + ParStr + '): ' + Pr.ReturnTypeName
            else EnStr := 'procedure(' + ParStr + ')';
            if Pr.IsMethodPtr then EnStr := EnStr + ' of object';
            if Pr.IsReference then EnStr := 'reference to ' + EnStr;
            if Pr.CallingConv <> '' then EnStr := EnStr + '; ' + Pr.CallingConv;
            SimpleSB.AppendLine('  ' + TE.Name + ' = ' + EnStr + ';');
          end;
        end;
        SB.AppendLine('<h2>Basic, Enum &amp; Procedural Types</h2>');
        SB.AppendLine('<div class="code-box"><button type="button" class="copy-btn">Copy</button><pre><code>' +
          LinkifyPascalText(SimpleSB.ToString()) + '</code></pre></div>');
      finally
        SimpleSB.Free();
      end;
    end;

    for I := 0 to Ifc.Types.Count - 1 do
    begin
      TE := TTypeEntry(Ifc.Types.Items[I]);
      if TE.Def is TClassTypeDef then
      begin
        Cl := TClassTypeDef(TE.Def);
        EmitClassOrRecordHtml(SB, AUIdx, TE.Name, '', True, Cl.ParentName,
          Cl.ImplementsNames, Cl.Fields, Cl.Methods, Cl.Properties, TE.Methods);
      end
      else if TE.Def is TGenericTypeDef then
      begin
        GT := TGenericTypeDef(TE.Def);
        if GT.ClassDef <> nil then
          EmitClassOrRecordHtml(SB, AUIdx, TE.Name, '<' + GT.ParamNames.CommaText + '>',
            True, GT.ClassDef.ParentName, GT.ClassDef.ImplementsNames,
            GT.ClassDef.Fields, GT.ClassDef.Methods, GT.ClassDef.Properties, TE.Methods);
      end
      else if TE.Def is TRecordTypeDef then
      begin
        Rc := TRecordTypeDef(TE.Def);
        EmitClassOrRecordHtml(SB, AUIdx, TE.Name, '', False, '', nil,
          Rc.Fields, Rc.Methods, Rc.Properties, TE.Methods);
      end
      else if TE.Def is TGenericRecordDef then
      begin
        GR := TGenericRecordDef(TE.Def);
        if GR.RecordDef <> nil then
          EmitClassOrRecordHtml(SB, AUIdx, TE.Name, '<' + GR.ParamNames.CommaText + '>',
            False, '', nil, GR.RecordDef.Fields, GR.RecordDef.Methods, GR.RecordDef.Properties, TE.Methods);
      end
      else if TE.Def is TInterfaceTypeDef then
      begin
        InD := TInterfaceTypeDef(TE.Def);
        SB.AppendLine('<div class="card" id="type-' + Slugify(TE.Name) + '"><h3><span class="badge badge-kind">interface</span> ' + EscHtml(TE.Name) + '</h3>');
        SB.AppendLine('<table><thead><tr><th>Method</th></tr></thead><tbody>');
        for J := 0 to InD.Methods.Count - 1 do
          SB.AppendLine('<tr><td><code>' + LinkifyPascalText(MethodDeclStr(TMethodDecl(InD.Methods.Items[J]))) + '</code></td></tr>');
        SB.AppendLine('</tbody></table></div>');
      end;
    end;

    if Ifc.Routines.Count > 0 then
    begin
      SB.AppendLine('<h2 id="routines">Procedures &amp; Functions</h2>');
      SB.AppendLine('<table><thead><tr><th>Name</th><th>Declaration</th><th>Description</th></tr></thead><tbody>');
      for I := 0 to Ifc.Routines.Count - 1 do
      begin
        RS := TRoutineSig(Ifc.Routines.Items[I]);
        SB.AppendLine('<tr id="rtn-' + Slugify(RS.Name) + '"><td><code>' + EscHtml(RS.Name) + '</code></td><td><code>' +
          LinkifyPascalText(RoutineSigStr(RS)) + '</code></td><td>' +
          FormatDocHtmlCell(Ifc, 'routine', '', RS.Name, RS.ResolvedEmitName) + '</td></tr>');
      end;
      SB.AppendLine('</tbody></table>');
    end;

    for I := 0 to Ifc.GenericBodies.Count - 1 do
    begin
      GB := TGenericBody(Ifc.GenericBodies.Items[I]);
      if (not GB.IsType) and (GB.RoutineSig <> nil) then
      begin
        if I = 0 then SB.AppendLine('<h2>Generic Routines</h2>');
        SB.AppendLine('<div class="code-box"><pre><code>' + LinkifyPascalText(RoutineSigStr(GB.RoutineSig)) + '</code></pre></div>');
      end;
    end;

    AppendFooter(SB);
    Result := SB.ToString();
  finally
    SB.Free();
  end;
end;

procedure THtmlDocGenerator.EmitUnitPage(AUIdx: Int);
begin
  WriteOutFile(FUnits[AUIdx].PageFile, BuildUnitPageHtml(AUIdx));
end;

procedure THtmlDocGenerator.EmitErrorsHtml();
var
  SB: TStringBuilder;
  I: Int;
  E: TExplainEntry;
begin
  SB := TStringBuilder.Create();
  try
    AppendHtmlHead(SB, 'Error & Lint Catalog', 'errors');
    AppendSidebar(SB, -1, -1);
    SB.AppendLine('<h1>Compiler, Runtime, ARC &amp; Style Diagnostics (' + IntToStr(ExplainCount()) + ' Codes)</h1>');
    SB.AppendLine('<p class="muted">Tra cứu trực tiếp nguyên nhân, mẹo debug với <code>lib-debug\</code> và ví dụ Đúng/Sai. Từ dòng lệnh: <code>libinfo --explain &lt;CODE&gt;</code> hoặc trong <code>pascal_ide.exe</code> bấm <strong>F1</strong>.</p>');
    SB.AppendLine('<div class="card"><input id="errFilter" type="search" style="width:100%;padding:8px 12px;border:1px solid var(--border);border-radius:6px" placeholder="Filter by code, category or keyword (e.g. LINT-006, EDatabaseError, ARC)..."></div>');
    for I := 0 to ExplainCount() - 1 do
    begin
      E := GetExplainEntry(I);
      SB.AppendLine('<div class="card err-card" id="err-' + Slugify(E.Code) + '" data-q="' +
        EscHtml(LowerCase(E.Code + ' ' + E.Category + ' ' + E.Title + ' ' + E.Cause)) + '">');
      SB.AppendLine('<h3><span class="badge badge-kind">' + EscHtml(E.Category) + '</span> <code>' +
        EscHtml(E.Code) + '</code> &mdash; ' + EscHtml(E.Title) + '</h3>');
      if E.Where <> '' then SB.AppendLine('<p><strong>Where:</strong> ' + EscHtml(E.Where) + '</p>');
      if E.Cause <> '' then SB.AppendLine('<p><strong>Cause:</strong> ' + EscHtml(E.Cause) + '</p>');
      if E.DebugTip <> '' then SB.AppendLine('<p><strong>Debug Tip:</strong> ' + EscHtml(E.DebugTip) + '</p>');
      if E.Fix <> '' then SB.AppendLine('<p><strong>Fix:</strong> ' + EscHtml(E.Fix) + '</p>');
      if E.BadExample <> '' then
        SB.AppendLine('<div class="code-box"><button type="button" class="copy-btn">Copy</button><pre><code>(* SAI / AVOID *)&#10;' + EscHtml(E.BadExample) + '</code></pre></div>');
      if E.GoodExample <> '' then
        SB.AppendLine('<div class="code-box"><button type="button" class="copy-btn">Copy</button><pre><code>(* DUNG / RECOMMENDED *)&#10;' + EscHtml(E.GoodExample) + '</code></pre></div>');
      if E.SeeAlso <> '' then SB.AppendLine('<p class="muted"><strong>See also:</strong> ' + EscHtml(E.SeeAlso) + '</p>');
      SB.AppendLine('</div>');
    end;
    SB.AppendLine('<script>(function(){var f=document.getElementById("errFilter");if(!f)return;f.addEventListener("input",function(){var q=f.value.trim().toLowerCase();document.querySelectorAll(".err-card").forEach(function(c){var dq=c.getAttribute("data-q")||"";c.style.display=(!q||dq.indexOf(q)>=0)?"":"none";});});})();</script>');
    AppendFooter(SB);
    WriteOutFile('errors.html', SB.ToString());
  finally
    SB.Free();
  end;
end;

procedure THtmlDocGenerator.EmitDebugGuideHtml();
var
  SB: TStringBuilder;
  L: Int;
begin
  SB := TStringBuilder.Create();
  try
    AppendHtmlHead(SB, 'Debugging & lib-debug Guide', 'debug');
    AppendSidebar(SB, -1, -1);
    SB.AppendLine('<h1>Effective Debugging Workflow &amp; <code>lib-debug\</code></h1>');
    SB.AppendLine('<p class="muted">Blaise Pascal Win64 SDK provides separate <strong>Release</strong> (<code>lib\*.a</code>, <code>-Oz</code>) and <strong>Debug</strong> (<code>lib-debug\*.a</code>, <code>-O0 --debug --debug-opdf -d DEBUG</code>) archives.</p>');
    SB.AppendLine('<div class="card"><h3>1. Build &amp; Auto-Switch to <code>lib-debug\*.a</code></h3>');
    SB.AppendLine('<div class="code-box"><button type="button" class="copy-btn">Copy</button><pre><code>pbuild debug project.ini&#10;pbuild test --debug project.ini&#10;opdf_dump.exe bin\my_app.exe</code></pre></div>');
    SB.AppendLine('<p>Passing <code>debug</code> or <code>--debug</code> automatically instructs both <code>pbuild.exe</code> and <code>pascal.exe</code> to link against <code>..\lib-debug\*.a</code> with full OPDF line numbers, local/field metadata, contextual <code>{$IFDEF DEBUG}</code> diagnostics, and ARC zero-leak reporting.</p></div>');

    SB.AppendLine('<div class="card"><h3>2. Debugging in <code>pascal_ide.exe</code> (Delphi 2010 Hotkeys)</h3>');
    SB.AppendLine('<ul><li><strong>F5</strong> (or click left gutter): Toggle Breakpoint</li><li><strong>F9</strong>: Compile <code>debug</code> &amp; attach <code>pdr-dap.exe</code></li><li><strong>F8</strong> / <strong>F7</strong> / <strong>Shift+F8</strong>: Step Over / Trace Into / Step Out</li><li><strong>Ctrl+F2</strong>: Program Reset</li><li>Inspect <em>Call Stack &amp; Locals</em> + <em>Breakpoints</em> in Bottom Dock; switch Desktop Layout to <strong>Debug</strong>.</li></ul></div>');

    SB.AppendLine('<div class="card"><h3>3. Archive Comparison: Release (<code>lib\</code>) vs Debug (<code>lib-debug\</code>)</h3>');
    SB.AppendLine('<table><thead><tr><th>Library</th><th>Release (-Oz)</th><th>Debug (-O0 --debug --debug-opdf)</th></tr></thead><tbody>');
    for L := 0 to Length(FLibs) - 1 do
    begin
      if FLibs[L].UnitCount = 0 then Continue;
      SB.AppendLine('<tr><td><a href="' + FLibs[L].PageFile + '">' + EscHtml(FLibs[L].Name) + '</a></td><td>' +
        IntToStr((FLibs[L].RelSizeBytes + 512) div 1024) + ' KB</td><td>' +
        IntToStr((FLibs[L].DbgSizeBytes + 512) div 1024) + ' KB</td></tr>');
    end;
    SB.AppendLine('</tbody></table></div>');
    AppendFooter(SB);
    WriteOutFile('debug.html', SB.ToString());
  finally
    SB.Free();
  end;
end;

procedure THtmlDocGenerator.EmitDelphiGuideHtml();
var
  SB: TStringBuilder;
begin
  SB := TStringBuilder.Create();
  try
    AppendHtmlHead(SB, 'Delphi 7 / Delphi 2010 Compatibility', 'delphi');
    AppendSidebar(SB, -1, -1);
    SB.AppendLine('<h1>Delphi 7 / Delphi 2010 Compatibility (<code>libdelphi.a</code>)</h1>');
    SB.AppendLine('<p class="muted"><code>libdelphi.a</code> (configured automatically in <code>bin\blaise.cfg</code>) provides classic Delphi 7 and dotted Delphi 2010/XE facade units over native Win64 <code>libgui.a</code> &amp; <code>libdb.a</code>.</p>');
    SB.AppendLine('<div class="card"><h3>Unit Mapping Table</h3>');
    SB.AppendLine('<table><thead><tr><th>Delphi 7 Unit</th><th>Delphi 2010/XE Dotted Unit</th><th>Blaise Native Backing Unit</th></tr></thead><tbody>');
    SB.AppendLine('<tr><td><code>Windows</code></td><td><code>Winapi.Windows</code></td><td><code>gui.win32</code>, <code>ClassicPascalTypes</code></td></tr>');
    SB.AppendLine('<tr><td><code>Types</code>, <code>UITypes</code></td><td><code>System.Types</code>, <code>System.UITypes</code></td><td><code>gui.win32</code>, <code>gui.graphics</code>, <code>gui.controls</code></td></tr>');
    SB.AppendLine('<tr><td><code>Graphics</code>, <code>Controls</code></td><td><code>Vcl.Graphics</code>, <code>Vcl.Controls</code></td><td><code>gui.graphics</code>, <code>gui.controls</code></td></tr>');
    SB.AppendLine('<tr><td><code>StdCtrls</code>, <code>ExtCtrls</code>, <code>Buttons</code></td><td><code>Vcl.StdCtrls</code>, <code>Vcl.ExtCtrls</code>, <code>Vcl.Buttons</code></td><td><code>gui.stdctrls</code>, <code>gui.extctrls</code>, <code>gui.buttons</code></td></tr>');
    SB.AppendLine('<tr><td><code>ComCtrls</code>, <code>Menus</code>, <code>Dialogs</code></td><td><code>Vcl.ComCtrls</code>, <code>Vcl.Menus</code>, <code>Vcl.Dialogs</code></td><td><code>gui.comctrls</code>, <code>gui.menus</code>, <code>gui.dialogs</code></td></tr>');
    SB.AppendLine('<tr><td><code>Forms</code>, <code>Grids</code>, <code>ActnList</code>, <code>Mask</code>, <code>Printers</code></td><td><code>Vcl.Forms</code>, <code>Vcl.Grids</code>, <code>Vcl.ActnList</code>, <code>Vcl.Mask</code>, <code>Vcl.Printers</code></td><td><code>gui.forms</code>, <code>gui.grids</code>, <code>gui.actnlist</code>, <code>gui.mask</code>, <code>gui.printers</code></td></tr>');
    SB.AppendLine('<tr><td><code>IniFiles</code>, <code>Registry</code>, <code>ShellAPI</code></td><td><code>System.IniFiles</code>, <code>System.Win.Registry</code>, <code>Winapi.ShellAPI</code></td><td><code>gui.inifiles</code>, <code>gui.registry</code>, <code>gui.shell</code></td></tr>');
    SB.AppendLine('<tr><td><code>DBCtrls</code>, <code>DBGrids</code></td><td><code>Data.DB</code>, <code>Vcl.DBCtrls</code>, <code>Vcl.DBGrids</code></td><td><code>db.core</code>, <code>db.mem</code>, <code>db.sqlite</code>, <code>db.controls</code></td></tr>');
    SB.AppendLine('</tbody></table></div>');
    SB.AppendLine('<div class="card"><h3>Key Language Notes</h3><ul><li>Strings &amp; dynamic arrays are <strong>0-based</strong> (`S[0]`, `Copy(S, 0, N)`).</li><li>Use <code>[Weak]</code> on back-references (parent pointers, observers) to keep ARC at 0 leaks.</li><li>Clear form event handlers before freeing top-level forms. See <code>examples\36_delphi_compat_app</code>.</li></ul></div>');
    AppendFooter(SB);
    WriteOutFile('delphi.html', SB.ToString());
  finally
    SB.Free();
  end;
end;

procedure THtmlDocGenerator.Run(const AArchives: THtmlArchiveArray;
  const AOutDir, AUnitFilter: string; out AFilesWritten: Int; out ATotalBytes: Int64);
var
  L, U: Int;
begin
  FOutDir := ExpandFileName(AOutDir);
  FUnitFilter := Trim(AUnitFilter);
  FFilesWritten := 0;
  FTotalBytes := 0;

  ForceDirectories(FOutDir);
  CollectModel(AArchives);
  EmitAssets();
  EmitIndexHtml();
  EmitHierarchyHtml();
  EmitAllIndexHtml();
  EmitErrorsHtml();
  EmitDebugGuideHtml();
  EmitDelphiGuideHtml();
  for L := 0 to Length(FLibs) - 1 do
    if FLibs[L].UnitCount > 0 then
      EmitLibPage(L);
  for U := 0 to Length(FUnits) - 1 do
    EmitUnitPage(U);

  AFilesWritten := FFilesWritten;
  ATotalBytes := FTotalBytes;
end;

function THtmlDocGenerator.RenderUnit(const AArchives: THtmlArchiveArray;
  const AUnitName: string): string;
var
  CleanUnit: string;
  UIdx: Int;
begin
  Result := '';
  FOutDir := '';
  CleanUnit := Trim(AUnitName);
  if (Length(CleanUnit) > 0) and (UInt8(CleanUnit[Length(CleanUnit) - 1]) = Ord(':')) then
    CleanUnit := Copy(CleanUnit, 0, Length(CleanUnit) - 1);
  if CleanUnit = '' then Exit('');
  FUnitFilter := CleanUnit;
  CollectModel(AArchives);
  UIdx := FindUnitIndex(CleanUnit);
  if UIdx >= 0 then
    Result := BuildUnitPageHtml(UIdx);
end;

procedure ExportHtmlDocsSite(const AArchives: THtmlArchiveArray;
  const AOutDir, AUnitFilter: string;
  out AFilesWritten: Int; out ATotalBytes: Int64);
var
  Gen: THtmlDocGenerator;
begin
  Gen := THtmlDocGenerator.Create();
  try
    Gen.Run(AArchives, AOutDir, AUnitFilter, AFilesWritten, ATotalBytes);
  finally
    Gen.Free();
  end;
end;

function RenderSingleUnitHtml(const AArchives: THtmlArchiveArray;
  const AUnitName: string): string;
var
  Gen: THtmlDocGenerator;
begin
  Gen := THtmlDocGenerator.Create();
  try
    Result := Gen.RenderUnit(AArchives, AUnitName);
  finally
    Gen.Free();
  end;
end;

end.
