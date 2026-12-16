{
  libinfo 1.3.0 — Visual Archive & Object Interface Inspector & Doc Exporter for Pascal SDK
  Reads embedded .blaise.iface metadata from .a static libraries and .o ELF objects
  so developers can inspect units, classes, methods, properties, constants, types,
  and routines or export rich Markdown / structured Text / Javadoc HTML+SVG documentation.
}
program libinfo;

uses
  SysUtils, Classes, Contnrs, Generics.Collections, StrUtils, streams, IO.Files,
  blaise.elfreader, uIfaceObject, uUnitInterface, uUnitInterfaceIO, uAST, uSymbolTable,
  libinfo.html, libinfo.explain;

function GetModuleFileNameA(AModule: Pointer; ABuf: Pointer; ASize: UInt32): UInt32;
  external 'kernel32' name 'GetModuleFileNameA';
function SetConsoleOutputCP(wCodePageID: UInt32): Int32;
  external 'kernel32' name 'SetConsoleOutputCP';

type
  TUnitEntry = record
    MemberName: string;
    Iface: TUnitInterface;
  end;
  TUnitEntryArray = array of TUnitEntry;

  TArchiveData = record
    FileName: string;
    Count: Int;
    Entries: TUnitEntryArray;
  end;
  TArchiveDataArray = array of TArchiveData;

function GetSelfDir(): string;
var
  Buf, P: string;
  N: UInt32;
begin
  SetLength(Buf, 1024);
  N := GetModuleFileNameA(nil, PChar(Buf), 1024);
  if N > 0 then P := Copy(Buf, 0, Int(N)) else P := ExpandFileName(ParamStr(0));
  Result := IncludeTrailingPathDelimiter(ExtractFilePath(P));
end;

function ReplaceSlashesWin(const S: string): string;
var
  I: Int;
begin
  Result := '';
  for I := 0 to Length(S) - 1 do
    if UInt8(S[I]) = Ord('/') then Result := Result + '\'
    else Result := Result + Copy(S, I, 1);
end;

function ResolveCfgRelPath(const ABinDir, AVal: string): string;
var
  V: string;
begin
  V := Trim(AVal);
  if V = '' then Exit('');
  if (Pos(':', V) >= 0) or (Copy(V, 0, 2) = '\\') or (UInt8(V[0]) = Ord('/')) then
    Result := ExpandFileName(ReplaceSlashesWin(V))
  else
    Result := ExpandFileName(IncludeTrailingPathDelimiter(ABinDir) + ReplaceSlashesWin(V));
end;

function ReadSdkCfgValue(const AKey, AFallbackRel: string): string;
var
  BinDir, CfgPath, Line, K, V: string;
  SL: TStringList;
  I, P: Int;
begin
  Result := '';
  BinDir := GetSelfDir();
  CfgPath := BinDir + 'blaise.cfg';
  if FileExists(CfgPath) then
  begin
    SL := TStringList.Create();
    try
      SL.LoadFromFile(CfgPath);
      for I := 0 to SL.Count - 1 do
      begin
        Line := Trim(SL.Strings[I]);
        if (Line = '') or (UInt8(Line[0]) = Ord('#')) then Continue;
        P := Pos('=', Line);
        if P <= 0 then Continue;
        K := LowerCase(Trim(Copy(Line, 0, P)));
        if K = LowerCase(AKey) then
        begin
          V := Trim(Copy(Line, P + 1, Length(Line) - (P + 1)));
          if V <> '' then
          begin
            Result := ResolveCfgRelPath(BinDir, V);
            Exit;
          end;
        end;
      end;
    finally
      SL.Free();
    end;
  end;
  if AFallbackRel <> '' then
    Result := ExpandFileName(BinDir + AFallbackRel);
end;

function ReadBytesFile(const APath: string): string;
var
  FS: TFileInputStream;
  Sz: Int64;
begin
  FS := TFileInputStream.Create(APath);
  try
    Sz := FS.Size();
    if Sz <= 0 then Exit('');
    SetLength(Result, Int(Sz));
    FS.Read(PChar(Result), Int(Sz));
  finally
    FS.Close();
    FS.Free();
  end;
end;

procedure WriteTextFileUtf8(const APath, AText: string);
var
  FS: TFileOutputStream;
begin
  ForceDirectories(ExtractFilePath(ExpandFileName(APath)));
  FS := TFileOutputStream.Create(APath);
  try
    if Length(AText) > 0 then
      FS.Write(PChar(AText), Length(AText));
  finally
    FS.Close();
    FS.Free();
  end;
end;

function LoadUnitsFromPath(const APath: string; var AEntries: TUnitEntryArray): Int;
var
  Ext, Bif: string;
  Members: TList<TArchiveMember>;
  M: TArchiveMember;
  I: Int;
  Ifc: TUnitInterface;
begin
  Result := 0;
  SetLength(AEntries, 0);
  Ext := LowerCase(ExtractFileExt(APath));
  if Ext = '.a' then
  begin
    Members := TList<TArchiveMember>.Create();
    try
      ReadArchiveFile(APath, Members);
      for I := 0 to Members.Count - 1 do
      begin
        M := Members[I];
        Bif := ExtractBifFromElfBytes(M.Data);
        if Bif = '' then Continue;
        try
          Ifc := ReadUnitInterface(Bif);
          if Ifc <> nil then
          begin
            SetLength(AEntries, Result + 1);
            AEntries[Result].MemberName := ExtractFileName(M.Name);
            AEntries[Result].Iface := Ifc;
            Inc(Result);
          end;
        except
        end;
      end;
    finally
      for I := 0 to Members.Count - 1 do Members[I].Free();
      Members.Free();
    end;
  end
  else
  begin
    Bif := ExtractBifFromElfBytes(ReadBytesFile(APath));
    if Bif <> '' then
    begin
      Ifc := ReadUnitInterface(Bif);
      if Ifc <> nil then
      begin
        SetLength(AEntries, 1);
        AEntries[0].MemberName := ExtractFileName(APath);
        AEntries[0].Iface := Ifc;
        Result := 1;
      end;
    end;
  end;
end;

procedure FreeUnitEntries(var AEntries: TUnitEntryArray; ACount: Int);
var
  I: Int;
begin
  for I := 0 to ACount - 1 do
    if AEntries[I].Iface <> nil then
      AEntries[I].Iface.Free();
end;

function FindDocFor(AIfc: TUnitInterface; const AKind, AOwner, ASym,
  AEmitName: string): TDocEntry;
begin
  if AIfc = nil then Exit(nil);
  Result := AIfc.FindDoc(AKind, AOwner, ASym, AEmitName);
end;

function FormatDocInlineComment(D: TDocEntry): string;
var
  Txt: string;
begin
  Result := '';
  if D = nil then Exit;
  Txt := Trim(D.DocText);
  if (Txt <> '') and (D.Line > 0) then
    Result := '{ ' + Txt + ' (line ' + IntToStr(D.Line) + ') }'
  else if Txt <> '' then
    Result := '{ ' + Txt + ' }'
  else if D.Line > 0 then
    Result := '{ line ' + IntToStr(D.Line) + ' }';
end;

function FormatDocCellMd(D: TDocEntry): string;
begin
  Result := '';
  if D = nil then Exit;
  Result := Trim(D.DocText);
  if D.Line > 0 then
  begin
    if Result <> '' then Result := Result + ' *(L' + IntToStr(D.Line) + ')*'
    else Result := '*(L' + IntToStr(D.Line) + ')*';
  end;
end;

procedure CopyDocsIfEmpty(ADst, ASrc: TUnitInterface);
var
  I: Int;
  SrcD, CopyD: TDocEntry;
begin
  if (ADst = nil) or (ASrc = nil) then Exit;
  if (ADst.SourceFile = '') and (ASrc.SourceFile <> '') then
    ADst.SourceFile := ASrc.SourceFile;
  if (ADst.Docs.Count > 0) or (ASrc.Docs = nil) or (ASrc.Docs.Count = 0) then Exit;
  for I := 0 to ASrc.Docs.Count - 1 do
  begin
    SrcD := TDocEntry(ASrc.Docs.Items[I]);
    CopyD := TDocEntry.Create();
    CopyD.Kind := SrcD.Kind;
    CopyD.OwnerName := SrcD.OwnerName;
    CopyD.SymbolName := SrcD.SymbolName;
    CopyD.EmitName := SrcD.EmitName;
    CopyD.Line := SrcD.Line;
    CopyD.DocText := SrcD.DocText;
    ADst.AddDoc(CopyD);
  end;
end;

procedure OverlayDebugDocsForArchive(const ADbgArchivePath: string;
  var AEntries: TUnitEntryArray; ACount: Int);
var
  DbgEntries: TUnitEntryArray;
  DbgCnt, I, J: Int;
begin
  if (ACount <= 0) or (not FileExists(ADbgArchivePath)) then Exit;
  DbgCnt := LoadUnitsFromPath(ADbgArchivePath, DbgEntries);
  try
    for I := 0 to ACount - 1 do
    begin
      if (AEntries[I].Iface = nil) or (AEntries[I].Iface.Docs.Count > 0) then Continue;
      for J := 0 to DbgCnt - 1 do
      begin
        if (DbgEntries[J].Iface <> nil) and
           SameText(AEntries[I].Iface.Name, DbgEntries[J].Iface.Name) then
        begin
          CopyDocsIfEmpty(AEntries[I].Iface, DbgEntries[J].Iface);
          Break;
        end;
      end;
    end;
  finally
    FreeUnitEntries(DbgEntries, DbgCnt);
  end;
end;

procedure OverlayDebugDocs(var AArchives: TArchiveDataArray; const ADebugLibDir: string);
var
  DbgDir, DbgFile: string;
  I: Int;
begin
  DbgDir := ADebugLibDir;
  if DbgDir = '' then
    DbgDir := ReadSdkCfgValue('debug-lib', '..\lib-debug');
  if not DirectoryExists(DbgDir) then Exit;
  for I := 0 to Length(AArchives) - 1 do
  begin
    DbgFile := IncludeTrailingPathDelimiter(DbgDir) + AArchives[I].FileName;
    if FileExists(DbgFile) then
      OverlayDebugDocsForArchive(DbgFile, AArchives[I].Entries, AArchives[I].Count);
  end;
end;

function FormatParams(AParams: TObjectList): string;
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

function FormatCallArgsSample(AParams: TObjectList): string;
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
    if P.IsOutParam or P.IsVarParam then
      Arg := 'Out' + P.ParamName
    else if SameText(P.TypeName, 'string') then
      Arg := '''...'''
    else if SameText(P.TypeName, 'Boolean') then
      Arg := 'True'
    else if (Pos('Float', P.TypeName) >= 0) or (SameText(P.TypeName, 'Double')) or (SameText(P.TypeName, 'Single')) then
      Arg := '1.0'
    else if (Pos('Int', P.TypeName) >= 0) or (Pos('UInt', P.TypeName) >= 0) or (SameText(P.TypeName, 'Byte')) then
      Arg := '0'
    else
      Arg := 'A' + P.ParamName;
    if I > 0 then Result := Result + ', ';
    Result := Result + Arg;
  end;
end;

function VisPrefix(V: TMemberVisibility): string;
begin
  case V of
    mvPrivate:   Result := 'private';
    mvProtected: Result := 'protected';
    mvPublished: Result := 'published';
  else
    Result := 'public';
  end;
end;

function EscMd(const S: string): string;
var
  I: Int;
  Ch: Byte;
begin
  Result := '';
  for I := 0 to Length(S) - 1 do
  begin
    Ch := S[I];
    if Ch = Ord('|') then Result := Result + '\|'
    else if (Ch = 10) or (Ch = 13) then Result := Result + ' '
    else Result := Result + Chr(Ch);
  end;
end;

function AnchorSlug(const S: string): string;
var
  I: Int;
  Ch: Byte;
  LowS: string;
begin
  LowS := LowerCase(S);
  Result := '';
  for I := 0 to Length(LowS) - 1 do
  begin
    Ch := LowS[I];
    if ((Ch >= Ord('a')) and (Ch <= Ord('z'))) or
       ((Ch >= Ord('0')) and (Ch <= Ord('9'))) or
       (Ch = Ord('-')) or (Ch = Ord('_')) then
      Result := Result + Chr(Ch)
    else if (Ch = Ord(' ')) or (Ch = Ord('.')) then
      Result := Result + '-';
  end;
end;

function FormatRoutineSig(R: TRoutineSig): string;
var
  Hdr, Par, Tail: string;
begin
  if R.IsConstructor then Hdr := 'constructor '
  else if R.IsOperator then Hdr := 'class operator '
  else if R.IsFunction then Hdr := 'function '
  else Hdr := 'procedure ';
  if R.IsStatic and (not R.IsOperator) then Hdr := 'class ' + Hdr;

  Par := FormatParams(R.Params);
  if Par <> '' then Par := '(' + Par + ')' else Par := '()';

  Result := Hdr + R.Name;
  if R.TypeParams <> nil then
    if R.TypeParams.Count > 0 then
      Result := Result + '<' + R.TypeParams.CommaText + '>';
  Result := Result + Par;
  if R.IsFunction then
    Result := Result + ': ' + R.ReturnType.TypeName;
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

function FormatMethodDecl(M: TMethodDecl): string;
var
  Hdr, Par, Tail: string;
begin
  if M.IsConstructor then Hdr := 'constructor '
  else if M.IsOperator then Hdr := 'class operator '
  else if M.ReturnTypeName <> '' then Hdr := 'function '
  else Hdr := 'procedure ';
  if M.IsStatic and (not M.IsOperator) then Hdr := 'class ' + Hdr;

  Par := FormatParams(M.Params);
  if Par <> '' then Par := '(' + Par + ')' else Par := '()';

  Result := Hdr + M.Name;
  if (M.TypeParams <> nil) and (M.TypeParams.Count > 0) then
    Result := Result + '<' + M.TypeParams.CommaText + '>';
  Result := Result + Par;
  if M.ReturnTypeName <> '' then
    Result := Result + ': ' + M.ReturnTypeName;
  Result := Result + ';';

  Tail := '';
  if M.IsAbstract then Tail := Tail + ' abstract;'
  else if M.IsVirtual then Tail := Tail + ' virtual;';
  if M.IsOverride then Tail := Tail + ' override;';
  if M.IsOverload then Tail := Tail + ' overload;';
  if M.ExternalLib <> '' then Tail := Tail + ' external ''' + M.ExternalLib + ''';';
  Result := Result + Tail;
end;

function FormatPropDecl(P: TPropertyDecl): string;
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

function FormatRoutineCallSample(R: TRoutineSig): string;
var
  Args: string;
begin
  Args := FormatCallArgsSample(R.Params);
  if R.IsFunction then
    Result := 'Res := ' + R.Name + '(' + Args + ');'
  else
    Result := R.Name + '(' + Args + ');';
end;

procedure BuildClassTreeLines(AIfc: TUnitInterface; ALines: TStringList);
var
  Names, Parents: TStringList;
  I, J: Int;
  TE: TTypeEntry;
  Cl: TClassTypeDef;
  GT: TGenericTypeDef;

  function HasLocalParent(const AP: string): Boolean;
  var
    K: Int;
  begin
    if AP = '' then Exit(False);
    for K := 0 to Names.Count - 1 do
      if SameText(Names.Strings[K], AP) then Exit(True);
    Result := False;
  end;

  procedure WalkNode(const ANode, APrefix: string; AIsLast: Boolean);
  var
    K, ChildCnt, Emitted: Int;
    Branch, ChildPfx: string;
  begin
    if AIsLast then Branch := '`-- ' else Branch := '|-- ';
    ALines.Add(APrefix + Branch + ANode);
    if AIsLast then ChildPfx := APrefix + '    ' else ChildPfx := APrefix + '|   ';
    ChildCnt := 0;
    for K := 0 to Names.Count - 1 do
      if SameText(Parents.Strings[K], ANode) then Inc(ChildCnt);
    Emitted := 0;
    for K := 0 to Names.Count - 1 do
      if SameText(Parents.Strings[K], ANode) then
      begin
        Inc(Emitted);
        WalkNode(Names.Strings[K], ChildPfx, Emitted = ChildCnt);
      end;
  end;

begin
  Names := TStringList.Create();
  Parents := TStringList.Create();
  try
    for I := 0 to AIfc.Types.Count - 1 do
    begin
      TE := TTypeEntry(AIfc.Types.Items[I]);
      if TE.Def is TClassTypeDef then
      begin
        Cl := TClassTypeDef(TE.Def);
        Names.Add(TE.Name);
        Parents.Add(Cl.ParentName);
      end
      else if TE.Def is TGenericTypeDef then
      begin
        GT := TGenericTypeDef(TE.Def);
        if GT.ClassDef <> nil then
        begin
          Names.Add(TE.Name + '<' + GT.ParamNames.CommaText + '>');
          Parents.Add(GT.ClassDef.ParentName);
        end;
      end;
    end;
    if Names.Count = 0 then Exit;

    for I := 0 to Names.Count - 1 do
      if not HasLocalParent(Parents.Strings[I]) then
      begin
        if Parents.Strings[I] <> '' then
          ALines.Add(Parents.Strings[I])
        else
          ALines.Add('TObject');
        WalkNode(Names.Strings[I], '  ', True);
      end;
  finally
    Parents.Free();
    Names.Free();
  end;
end;

procedure AppendClassDeclLines(const AName: string; AIsClass: Boolean;
  const AParent: string; AImpls: TStringList; AFields, AMethods, AProps, ASigs: TObjectList;
  const ATypeParams: string; APublicOnly: Boolean; ALines: TStringList);
var
  I, J: Int;
  F: TFieldDecl;
  M: TMethodDecl;
  RS: TRoutineSig;
  P: TPropertyDecl;
  Hdr, FieldNames: string;
begin
  Hdr := '  ' + AName + ATypeParams + ' = ';
  if AIsClass then
  begin
    Hdr := Hdr + 'class';
    if (AParent <> '') or ((AImpls <> nil) and (AImpls.Count > 0)) then
    begin
      Hdr := Hdr + '(';
      if AParent <> '' then Hdr := Hdr + AParent;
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
  ALines.Add(Hdr);

  if AFields <> nil then
    for I := 0 to AFields.Count - 1 do
    begin
      F := TFieldDecl(AFields.Items[I]);
      if APublicOnly and (F.Visibility <> mvPublic) and (F.Visibility <> mvPublished) then Continue;
      FieldNames := '';
      for J := 0 to F.Names.Count - 1 do
      begin
        if J > 0 then FieldNames := FieldNames + ', ';
        FieldNames := FieldNames + F.Names.Strings[J];
      end;
      ALines.Add('    ' + VisPrefix(F.Visibility) + ' ' + FieldNames + ': ' + F.TypeName + ';');
    end;
  if (ASigs <> nil) and (ASigs.Count > 0) then
    for I := 0 to ASigs.Count - 1 do
    begin
      RS := TRoutineSig(ASigs.Items[I]);
      if APublicOnly and (RS.Visibility <> mvPublic) and (RS.Visibility <> mvPublished) then Continue;
      ALines.Add('    ' + VisPrefix(RS.Visibility) + ' ' + FormatRoutineSig(RS));
    end
  else if AMethods <> nil then
    for I := 0 to AMethods.Count - 1 do
    begin
      M := TMethodDecl(AMethods.Items[I]);
      if APublicOnly and (M.Visibility <> mvPublic) and (M.Visibility <> mvPublished) then Continue;
      ALines.Add('    ' + VisPrefix(M.Visibility) + ' ' + FormatMethodDecl(M));
    end;
  if AProps <> nil then
    for I := 0 to AProps.Count - 1 do
    begin
      P := TPropertyDecl(AProps.Items[I]);
      if APublicOnly and (P.Visibility <> mvPublic) and (P.Visibility <> mvPublished) then Continue;
      ALines.Add('    ' + VisPrefix(P.Visibility) + ' ' + FormatPropDecl(P));
    end;
  ALines.Add('  end;');
end;

procedure AppendClassUsageSnippet(const AUnitName, AClassName, ATypeParams: string;
  AMethods, AProps, ASigs: TObjectList; ALines: TStringList);
var
  FullType, CtorCall, SampleMethod, SampleProp: string;
  I: Int;
  RS: TRoutineSig;
  M: TMethodDecl;
  P: TPropertyDecl;
  HasDestroyFree: Boolean;
begin
  FullType := AClassName + ATypeParams;
  CtorCall := FullType + '.Create()';
  SampleMethod := '';
  SampleProp := '';
  HasDestroyFree := True;

  if (ASigs <> nil) and (ASigs.Count > 0) then
  begin
    for I := 0 to ASigs.Count - 1 do
    begin
      RS := TRoutineSig(ASigs.Items[I]);
      if (RS.Visibility <> mvPublic) and (RS.Visibility <> mvPublished) then Continue;
      if RS.IsConstructor and SameText(RS.Name, 'Create') then
        CtorCall := FullType + '.Create(' + FormatCallArgsSample(RS.Params) + ')'
      else if (SampleMethod = '') and (not RS.IsConstructor) and (not SameText(RS.Name, 'Destroy')) then
      begin
        if RS.IsFunction then
          SampleMethod := '  Res := Obj.' + RS.Name + '(' + FormatCallArgsSample(RS.Params) + ');'
        else
          SampleMethod := '  Obj.' + RS.Name + '(' + FormatCallArgsSample(RS.Params) + ');';
      end;
    end;
  end
  else if AMethods <> nil then
  begin
    for I := 0 to AMethods.Count - 1 do
    begin
      M := TMethodDecl(AMethods.Items[I]);
      if (M.Visibility <> mvPublic) and (M.Visibility <> mvPublished) then Continue;
      if M.IsConstructor and SameText(M.Name, 'Create') then
        CtorCall := FullType + '.Create(' + FormatCallArgsSample(M.Params) + ')'
      else if (SampleMethod = '') and (not M.IsConstructor) and (not SameText(M.Name, 'Destroy')) then
      begin
        if M.ReturnTypeName <> '' then
          SampleMethod := '  Res := Obj.' + M.Name + '(' + FormatCallArgsSample(M.Params) + ');'
        else
          SampleMethod := '  Obj.' + M.Name + '(' + FormatCallArgsSample(M.Params) + ');';
      end;
    end;
  end;

  if AProps <> nil then
    for I := 0 to AProps.Count - 1 do
    begin
      P := TPropertyDecl(AProps.Items[I]);
      if (P.Visibility = mvPublic) or (P.Visibility = mvPublished) then
      begin
        if P.WriteName <> '' then
        begin
          if SameText(P.TypeName, 'string') then
            SampleProp := '  Obj.' + P.Name + ' := ''...'';'
          else if SameText(P.TypeName, 'Boolean') then
            SampleProp := '  Obj.' + P.Name + ' := True;'
          else if (Pos('Int', P.TypeName) >= 0) or (Pos('UInt', P.TypeName) >= 0) then
            SampleProp := '  Obj.' + P.Name + ' := 0;'
          else
            SampleProp := '  { Obj.' + P.Name + ': ' + P.TypeName + ' }';
          Break;
        end
        else if SampleProp = '' then
          SampleProp := '  { Doc thuoc tinh: Obj.' + P.Name + ' (: ' + P.TypeName + ') }';
      end;
    end;

  ALines.Add('uses ' + AUnitName + ';');
  ALines.Add('var');
  ALines.Add('  Obj: ' + FullType + ';');
  ALines.Add('begin');
  ALines.Add('  Obj := ' + CtorCall + ';');
  ALines.Add('  try');
  if SampleProp <> '' then ALines.Add('  ' + SampleProp);
  if SampleMethod <> '' then ALines.Add('  ' + SampleMethod);
  ALines.Add('  finally');
  if HasDestroyFree then ALines.Add('    Obj.Free();');
  ALines.Add('  end;');
  ALines.Add('end.');
end;

procedure DumpClassOrRecord(const AName: string; AIsClass: Boolean;
  const AParent: string; AImpls: TStringList; AFields, AMethods, AProps, ASigs: TObjectList;
  const ATypeParams: string);
var
  SL: TStringList;
  I: Int;
begin
  SL := TStringList.Create();
  try
    AppendClassDeclLines(AName, AIsClass, AParent, AImpls, AFields, AMethods, AProps, ASigs, ATypeParams, False, SL);
    for I := 0 to SL.Count - 1 do
      WriteLn(SL.Strings[I]);
  finally
    SL.Free();
  end;
end;

procedure DumpUnitDecl(AIfc: TUnitInterface);
var
  I, J: Int;
  CE: TConstEntry;
  VE: TVarEntry;
  TE: TTypeEntry;
  RS: TRoutineSig;
  GB: TGenericBody;
  Al: TTypeAliasDef;
  St: TSetTypeDef;
  En: TEnumTypeDef;
  Rc: TRecordTypeDef;
  Cl: TClassTypeDef;
  InD: TInterfaceTypeDef;
  Pr: TProceduralTypeDef;
  GT: TGenericTypeDef;
  GR: TGenericRecordDef;
  GI: TGenericInterfaceDef;
  EnStr, ParStr, DocLine: string;
  DEnt: TDocEntry;
begin
  WriteLn('unit ', AIfc.Name, ';');
  DEnt := FindDocFor(AIfc, 'unit', '', AIfc.Name, '');
  if (DEnt <> nil) and (DEnt.DocText <> '') then
    WriteLn('{ ', DEnt.DocText, ' }');
  if AIfc.SourceFile <> '' then
    WriteLn('{ Source: ', ExtractFileName(AIfc.SourceFile), ' | Target: ', AIfc.Target,
            ' | Init=', AIfc.HasInitialization, ' | Fini=', AIfc.HasFinalization, ' }')
  else
    WriteLn('{ Target: ', AIfc.Target, ' | Init=', AIfc.HasInitialization,
            ' | Fini=', AIfc.HasFinalization, ' }');
  if AIfc.UsedUnits.Count > 0 then
    WriteLn('uses ', AIfc.UsedUnits.CommaText, ';');
  if AIfc.LinkLibs.Count > 0 then
    WriteLn('{ External libs: ', AIfc.LinkLibs.CommaText, ' }');
  WriteLn('');
  WriteLn('interface');

  if AIfc.Consts.Count > 0 then
  begin
    WriteLn('');
    WriteLn('const');
    for I := 0 to AIfc.Consts.Count - 1 do
    begin
      CE := TConstEntry(AIfc.Consts.Items[I]);
      DocLine := FormatDocInlineComment(FindDocFor(AIfc, 'const', '', CE.Decl.Name, CE.Decl.ResolvedEmitName));
      if DocLine <> '' then WriteLn('  ', DocLine);
      if CE.Decl.IsString then
        WriteLn('  ', CE.Decl.Name, ' = ''', CE.Decl.StrVal, ''';')
      else if CE.Decl.IsFloat then
        WriteLn('  ', CE.Decl.Name, ' = ', CE.Decl.StrVal, ';')
      else
        WriteLn('  ', CE.Decl.Name, ' = ', CE.Decl.IntVal, ';');
    end;
  end;

  if AIfc.Types.Count > 0 then
  begin
    WriteLn('');
    WriteLn('type');
    for I := 0 to AIfc.Types.Count - 1 do
    begin
      TE := TTypeEntry(AIfc.Types.Items[I]);
      DocLine := FormatDocInlineComment(FindDocFor(AIfc, 'type', '', TE.Name, ''));
      if DocLine <> '' then WriteLn('  ', DocLine);
      if TE.Def = nil then
        WriteLn('  ', TE.Name, ';')
      else if TE.Def is TTypeAliasDef then
      begin
        Al := TTypeAliasDef(TE.Def);
        if Al.IsSubrange then
          WriteLn('  ', TE.Name, ' = ', Al.SubrangeLow, '..', Al.SubrangeHigh, ';')
        else
          WriteLn('  ', TE.Name, ' = ', Al.TypeName, ';');
      end
      else if TE.Def is TSetTypeDef then
      begin
        St := TSetTypeDef(TE.Def);
        WriteLn('  ', TE.Name, ' = set of ', St.BaseTypeName, ';');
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
        WriteLn('  ', TE.Name, ' = (', EnStr, ');');
      end
      else if TE.Def is TProceduralTypeDef then
      begin
        Pr := TProceduralTypeDef(TE.Def);
        ParStr := FormatParams(Pr.Params);
        if Pr.IsFunction then EnStr := 'function(' + ParStr + '): ' + Pr.ReturnTypeName
        else EnStr := 'procedure(' + ParStr + ')';
        if Pr.IsMethodPtr then EnStr := EnStr + ' of object';
        if Pr.IsReference then EnStr := 'reference to ' + EnStr;
        if Pr.CallingConv <> '' then EnStr := EnStr + '; ' + Pr.CallingConv;
        WriteLn('  ', TE.Name, ' = ', EnStr, ';');
      end
      else if TE.Def is TRecordTypeDef then
      begin
        Rc := TRecordTypeDef(TE.Def);
        DumpClassOrRecord(TE.Name, False, '', nil, Rc.Fields, Rc.Methods, Rc.Properties, TE.Methods, '');
      end
      else if TE.Def is TClassTypeDef then
      begin
        Cl := TClassTypeDef(TE.Def);
        DumpClassOrRecord(TE.Name, True, Cl.ParentName, Cl.ImplementsNames,
          Cl.Fields, Cl.Methods, Cl.Properties, TE.Methods, '');
      end
      else if TE.Def is TInterfaceTypeDef then
      begin
        InD := TInterfaceTypeDef(TE.Def);
        WriteLn('  ', TE.Name, ' = interface');
        for J := 0 to InD.Methods.Count - 1 do
          WriteLn('    ', FormatMethodDecl(TMethodDecl(InD.Methods.Items[J])));
        WriteLn('  end;');
      end
      else if TE.Def is TGenericTypeDef then
      begin
        GT := TGenericTypeDef(TE.Def);
        if GT.ClassDef <> nil then
          DumpClassOrRecord(TE.Name, True, GT.ClassDef.ParentName, GT.ClassDef.ImplementsNames,
            GT.ClassDef.Fields, GT.ClassDef.Methods, GT.ClassDef.Properties, TE.Methods,
            '<' + GT.ParamNames.CommaText + '>')
        else
          WriteLn('  ', TE.Name, '<', GT.ParamNames.CommaText, '> = class ... end;');
      end
      else if TE.Def is TGenericRecordDef then
      begin
        GR := TGenericRecordDef(TE.Def);
        if GR.RecordDef <> nil then
          DumpClassOrRecord(TE.Name, False, '', nil, GR.RecordDef.Fields,
            GR.RecordDef.Methods, GR.RecordDef.Properties, TE.Methods,
            '<' + GR.ParamNames.CommaText + '>')
        else
          WriteLn('  ', TE.Name, '<', GR.ParamNames.CommaText, '> = record ... end;');
      end
      else if TE.Def is TGenericInterfaceDef then
      begin
        GI := TGenericInterfaceDef(TE.Def);
        WriteLn('  ', TE.Name, '<', GI.ParamNames.CommaText, '> = interface ... end;');
      end
      else
        WriteLn('  ', TE.Name, ';');
    end;
  end;

  if AIfc.Vars.Count > 0 then
  begin
    WriteLn('');
    WriteLn('var');
    for I := 0 to AIfc.Vars.Count - 1 do
    begin
      VE := TVarEntry(AIfc.Vars.Items[I]);
      DocLine := FormatDocInlineComment(FindDocFor(AIfc, 'var', '', VE.Name, ''));
      if DocLine <> '' then WriteLn('  ', DocLine);
      WriteLn('  ', VE.Name, ': ', VE.TypeRef.TypeName, ';');
    end;
  end;

  if AIfc.Routines.Count > 0 then
  begin
    WriteLn('');
    for I := 0 to AIfc.Routines.Count - 1 do
    begin
      RS := TRoutineSig(AIfc.Routines.Items[I]);
      DocLine := FormatDocInlineComment(FindDocFor(AIfc, 'routine', '', RS.Name, RS.ResolvedEmitName));
      if DocLine <> '' then WriteLn(DocLine);
      WriteLn(FormatRoutineSig(RS));
    end;
  end;

  if AIfc.GenericBodies.Count > 0 then
  begin
    for I := 0 to AIfc.GenericBodies.Count - 1 do
    begin
      GB := TGenericBody(AIfc.GenericBodies.Items[I]);
      if (not GB.IsType) and (GB.RoutineSig <> nil) then
        WriteLn(FormatRoutineSig(GB.RoutineSig));
    end;
  end;
  WriteLn('');
  WriteLn('end.');
end;

procedure ExportUnitMarkdown(const AArchiveName: string; AIfc: TUnitInterface; SB: TStringBuilder);
var
  I, J: Int;
  CE: TConstEntry;
  VE: TVarEntry;
  TE: TTypeEntry;
  RS: TRoutineSig;
  GB: TGenericBody;
  Al: TTypeAliasDef;
  St: TSetTypeDef;
  En: TEnumTypeDef;
  Rc: TRecordTypeDef;
  Cl: TClassTypeDef;
  InD: TInterfaceTypeDef;
  Pr: TProceduralTypeDef;
  GT: TGenericTypeDef;
  GR: TGenericRecordDef;
  GI: TGenericInterfaceDef;
  P: TPropertyDecl;
  M: TMethodDecl;
  TreeLines, DeclLines, UsageLines: TStringList;
  ValStr, EnStr, ParStr, KindLabel, SigStr, RWStr: string;
  HasSimpleTypes: Boolean;

  procedure EmitClassOrRecordSection(const ATitleName, ATypeParams: string; AIsClass: Boolean;
    const AParent: string; AImpls: TStringList; AFields, AMethods, AProps, ASigs: TObjectList);
  var
    K: Int;
    TypeDoc, MemDoc: TDocEntry;
    DescCell: string;
  begin
    if AIsClass then KindLabel := 'class' else KindLabel := 'record';
    TypeDoc := FindDocFor(AIfc, 'type', '', ATitleName, '');
    if (TypeDoc <> nil) and (TypeDoc.Line > 0) then
      SB.AppendLine('#### ' + KindLabel + ' `' + ATitleName + ATypeParams + '` *(line ' + IntToStr(TypeDoc.Line) + ')*')
    else
      SB.AppendLine('#### ' + KindLabel + ' `' + ATitleName + ATypeParams + '`');
    SB.AppendLine('');
    if (TypeDoc <> nil) and (TypeDoc.DocText <> '') then
    begin
      SB.AppendLine('> ' + EscMd(TypeDoc.DocText));
      SB.AppendLine('');
    end;
    if AIsClass then
    begin
      if AParent <> '' then
        SB.Append('- **Kế thừa**: `' + AParent + '`')
      else
        SB.Append('- **Kế thừa**: `TObject`');
      if (AImpls <> nil) and (AImpls.Count > 0) then
        SB.Append(' | **Implements**: `' + AImpls.CommaText + '`');
      SB.AppendLine('');
      SB.AppendLine('');
    end;

    DeclLines.Clear();
    AppendClassDeclLines(ATitleName, AIsClass, AParent, AImpls, AFields, AMethods, AProps, ASigs, ATypeParams, False, DeclLines);
    SB.AppendLine('```pascal');
    for K := 0 to DeclLines.Count - 1 do
      SB.AppendLine(DeclLines.Strings[K]);
    SB.AppendLine('```');
    SB.AppendLine('');

    if (AProps <> nil) and (AProps.Count > 0) then
    begin
      SB.AppendLine('| Thuộc tính | Kiểu | Quyền (Read / Write) | Mô tả |');
      SB.AppendLine('|---|---|---|---|');
      for K := 0 to AProps.Count - 1 do
      begin
        P := TPropertyDecl(AProps.Items[K]);
        RWStr := '';
        if P.ReadName <> '' then RWStr := 'read';
        if P.WriteName <> '' then
        begin
          if RWStr <> '' then RWStr := RWStr + ' / write' else RWStr := 'write';
        end;
        MemDoc := FindDocFor(AIfc, 'prop', ATitleName, P.Name, '');
        DescCell := EscMd(FormatDocCellMd(MemDoc));
        SB.AppendLine('| `' + EscMd(P.Name) + '` | `' + EscMd(P.TypeName) + '` | `' + RWStr + '` | ' + DescCell + ' |');
      end;
      SB.AppendLine('');
    end;

    if ((ASigs <> nil) and (ASigs.Count > 0)) or ((AMethods <> nil) and (AMethods.Count > 0)) then
    begin
      SB.AppendLine('| Phạm vi | Phương thức | Mô tả |');
      SB.AppendLine('|---|---|---|');
      if (ASigs <> nil) and (ASigs.Count > 0) then
        for K := 0 to ASigs.Count - 1 do
        begin
          RS := TRoutineSig(ASigs.Items[K]);
          MemDoc := FindDocFor(AIfc, 'method', ATitleName, RS.Name, RS.ResolvedEmitName);
          DescCell := EscMd(FormatDocCellMd(MemDoc));
          SB.AppendLine('| `' + VisPrefix(RS.Visibility) + '` | `' + EscMd(FormatRoutineSig(RS)) + '` | ' + DescCell + ' |');
        end
      else
        for K := 0 to AMethods.Count - 1 do
        begin
          M := TMethodDecl(AMethods.Items[K]);
          MemDoc := FindDocFor(AIfc, 'method', ATitleName, M.Name, M.ResolvedEmitName);
          DescCell := EscMd(FormatDocCellMd(MemDoc));
          SB.AppendLine('| `' + VisPrefix(M.Visibility) + '` | `' + EscMd(FormatMethodDecl(M)) + '` | ' + DescCell + ' |');
        end;
      SB.AppendLine('');
    end;

    if AIsClass then
    begin
      UsageLines.Clear();
      AppendClassUsageSnippet(AIfc.Name, ATitleName, ATypeParams, AMethods, AProps, ASigs, UsageLines);
      SB.AppendLine('**Mẫu sử dụng (`' + ATitleName + ATypeParams + '`):**');
      SB.AppendLine('```pascal');
      for K := 0 to UsageLines.Count - 1 do
        SB.AppendLine(UsageLines.Strings[K]);
      SB.AppendLine('```');
      SB.AppendLine('');
    end;
  end;

begin
  TreeLines := TStringList.Create();
  DeclLines := TStringList.Create();
  UsageLines := TStringList.Create();
  try
    SB.AppendLine('---');
    SB.AppendLine('');
    SB.AppendLine('## Unit `' + AIfc.Name + '`');
    SB.AppendLine('');
    SB.Append('- **Archive / Object**: `' + AArchiveName + '`');
    SB.Append(' | **Target**: `' + AIfc.Target + '`');
    SB.Append(' | **Types**: ' + IntToStr(AIfc.Types.Count));
    SB.Append(' | **Consts**: ' + IntToStr(AIfc.Consts.Count));
    SB.Append(' | **Vars**: ' + IntToStr(AIfc.Vars.Count));
    SB.Append(' | **Routines**: ' + IntToStr(AIfc.Routines.Count));
    if AIfc.SourceFile <> '' then
      SB.Append(' | **Source**: `' + EscMd(ExtractFileName(AIfc.SourceFile)) + '`');
    SB.AppendLine('');
    if AIfc.UsedUnits.Count > 0 then
      SB.AppendLine('- **Uses**: `' + AIfc.UsedUnits.CommaText + '`');
    if AIfc.LinkLibs.Count > 0 then
      SB.AppendLine('- **External Libs**: `' + AIfc.LinkLibs.CommaText + '`');
    if FindDocFor(AIfc, 'unit', '', AIfc.Name, '') <> nil then
    begin
      ValStr := Trim(FindDocFor(AIfc, 'unit', '', AIfc.Name, '').DocText);
      if ValStr <> '' then
      begin
        SB.AppendLine('');
        SB.AppendLine('> ' + EscMd(ValStr));
      end;
    end;
    SB.AppendLine('');

    BuildClassTreeLines(AIfc, TreeLines);
    if TreeLines.Count > 0 then
    begin
      SB.AppendLine('### Cây kế thừa Class');
      SB.AppendLine('```text');
      for I := 0 to TreeLines.Count - 1 do
        SB.AppendLine(TreeLines.Strings[I]);
      SB.AppendLine('```');
      SB.AppendLine('');
    end;

    if AIfc.Consts.Count > 0 then
    begin
      SB.AppendLine('### Hằng số (`const`)');
      SB.AppendLine('| Tên | Giá trị | Mô tả |');
      SB.AppendLine('|---|---|---|');
      for I := 0 to AIfc.Consts.Count - 1 do
      begin
        CE := TConstEntry(AIfc.Consts.Items[I]);
        if CE.Decl.IsString then ValStr := '''' + CE.Decl.StrVal + ''''
        else if CE.Decl.IsFloat then ValStr := CE.Decl.StrVal
        else ValStr := IntToStr(CE.Decl.IntVal);
        SB.AppendLine('| `' + EscMd(CE.Decl.Name) + '` | `' + EscMd(ValStr) + '` | ' +
          EscMd(FormatDocCellMd(FindDocFor(AIfc, 'const', '', CE.Decl.Name, CE.Decl.ResolvedEmitName))) + ' |');
      end;
      SB.AppendLine('');
    end;

    if AIfc.Vars.Count > 0 then
    begin
      SB.AppendLine('### Biến toàn cục (`var`)');
      SB.AppendLine('| Tên | Kiểu | Mô tả |');
      SB.AppendLine('|---|---|---|');
      for I := 0 to AIfc.Vars.Count - 1 do
      begin
        VE := TVarEntry(AIfc.Vars.Items[I]);
        SB.AppendLine('| `' + EscMd(VE.Name) + '` | `' + EscMd(VE.TypeRef.TypeName) + '` | ' +
          EscMd(FormatDocCellMd(FindDocFor(AIfc, 'var', '', VE.Name, ''))) + ' |');
      end;
      SB.AppendLine('');
    end;

    HasSimpleTypes := False;
    for I := 0 to AIfc.Types.Count - 1 do
    begin
      TE := TTypeEntry(AIfc.Types.Items[I]);
      if (TE.Def = nil) or (TE.Def is TTypeAliasDef) or (TE.Def is TSetTypeDef) or
         (TE.Def is TEnumTypeDef) or (TE.Def is TProceduralTypeDef) then
      begin
        HasSimpleTypes := True;
        Break;
      end;
    end;

    if HasSimpleTypes then
    begin
      SB.AppendLine('### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)');
      SB.AppendLine('```pascal');
      SB.AppendLine('type');
      for I := 0 to AIfc.Types.Count - 1 do
      begin
        TE := TTypeEntry(AIfc.Types.Items[I]);
        if TE.Def = nil then
          SB.AppendLine('  ' + TE.Name + ';')
        else if TE.Def is TTypeAliasDef then
        begin
          Al := TTypeAliasDef(TE.Def);
          if Al.IsSubrange then
            SB.AppendLine('  ' + TE.Name + ' = ' + IntToStr(Al.SubrangeLow) + '..' + IntToStr(Al.SubrangeHigh) + ';')
          else
            SB.AppendLine('  ' + TE.Name + ' = ' + Al.TypeName + ';');
        end
        else if TE.Def is TSetTypeDef then
        begin
          St := TSetTypeDef(TE.Def);
          SB.AppendLine('  ' + TE.Name + ' = set of ' + St.BaseTypeName + ';');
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
          SB.AppendLine('  ' + TE.Name + ' = (' + EnStr + ');');
        end
        else if TE.Def is TProceduralTypeDef then
        begin
          Pr := TProceduralTypeDef(TE.Def);
          ParStr := FormatParams(Pr.Params);
          if Pr.IsFunction then EnStr := 'function(' + ParStr + '): ' + Pr.ReturnTypeName
          else EnStr := 'procedure(' + ParStr + ')';
          if Pr.IsMethodPtr then EnStr := EnStr + ' of object';
          if Pr.IsReference then EnStr := 'reference to ' + EnStr;
          if Pr.CallingConv <> '' then EnStr := EnStr + '; ' + Pr.CallingConv;
          SB.AppendLine('  ' + TE.Name + ' = ' + EnStr + ';');
        end;
      end;
      SB.AppendLine('```');
      SB.AppendLine('');
    end;

    for I := 0 to AIfc.Types.Count - 1 do
    begin
      TE := TTypeEntry(AIfc.Types.Items[I]);
      if TE.Def is TRecordTypeDef then
      begin
        Rc := TRecordTypeDef(TE.Def);
        EmitClassOrRecordSection(TE.Name, '', False, '', nil, Rc.Fields, Rc.Methods, Rc.Properties, TE.Methods);
      end
      else if TE.Def is TClassTypeDef then
      begin
        Cl := TClassTypeDef(TE.Def);
        EmitClassOrRecordSection(TE.Name, '', True, Cl.ParentName, Cl.ImplementsNames,
          Cl.Fields, Cl.Methods, Cl.Properties, TE.Methods);
      end
      else if TE.Def is TInterfaceTypeDef then
      begin
        InD := TInterfaceTypeDef(TE.Def);
        SB.AppendLine('#### interface `' + TE.Name + '`');
        SB.AppendLine('```pascal');
        SB.AppendLine('  ' + TE.Name + ' = interface');
        for J := 0 to InD.Methods.Count - 1 do
          SB.AppendLine('    ' + FormatMethodDecl(TMethodDecl(InD.Methods.Items[J])));
        SB.AppendLine('  end;');
        SB.AppendLine('```');
        SB.AppendLine('');
      end
      else if TE.Def is TGenericTypeDef then
      begin
        GT := TGenericTypeDef(TE.Def);
        if GT.ClassDef <> nil then
          EmitClassOrRecordSection(TE.Name, '<' + GT.ParamNames.CommaText + '>', True,
            GT.ClassDef.ParentName, GT.ClassDef.ImplementsNames,
            GT.ClassDef.Fields, GT.ClassDef.Methods, GT.ClassDef.Properties, TE.Methods);
      end
      else if TE.Def is TGenericRecordDef then
      begin
        GR := TGenericRecordDef(TE.Def);
        if GR.RecordDef <> nil then
          EmitClassOrRecordSection(TE.Name, '<' + GR.ParamNames.CommaText + '>', False,
            '', nil, GR.RecordDef.Fields, GR.RecordDef.Methods, GR.RecordDef.Properties, TE.Methods);
      end
      else if TE.Def is TGenericInterfaceDef then
      begin
        GI := TGenericInterfaceDef(TE.Def);
        SB.AppendLine('#### interface `' + TE.Name + '<' + GI.ParamNames.CommaText + '>`');
        SB.AppendLine('');
      end;
    end;

    if (AIfc.Routines.Count > 0) or (AIfc.GenericBodies.Count > 0) then
    begin
      SB.AppendLine('### Hàm & Thủ tục (`routines`)');
      SB.AppendLine('| Khai báo | Mẫu gọi nhanh | Mô tả |');
      SB.AppendLine('|---|---|---|');
      for I := 0 to AIfc.Routines.Count - 1 do
      begin
        RS := TRoutineSig(AIfc.Routines.Items[I]);
        SigStr := FormatRoutineSig(RS);
        SB.AppendLine('| `' + EscMd(SigStr) + '` | `' + EscMd(FormatRoutineCallSample(RS)) + '` | ' +
          EscMd(FormatDocCellMd(FindDocFor(AIfc, 'routine', '', RS.Name, RS.ResolvedEmitName))) + ' |');
      end;
      for I := 0 to AIfc.GenericBodies.Count - 1 do
      begin
        GB := TGenericBody(AIfc.GenericBodies.Items[I]);
        if (not GB.IsType) and (GB.RoutineSig <> nil) then
        begin
          SigStr := FormatRoutineSig(GB.RoutineSig);
          SB.AppendLine('| `' + EscMd(SigStr) + '` | `' + EscMd(FormatRoutineCallSample(GB.RoutineSig)) + '` | ' +
            EscMd(FormatDocCellMd(FindDocFor(AIfc, 'routine', '', GB.RoutineSig.Name, GB.RoutineSig.ResolvedEmitName))) + ' |');
        end;
      end;
      SB.AppendLine('');
    end;
  finally
    UsageLines.Free();
    DeclLines.Free();
    TreeLines.Free();
  end;
end;

procedure ExportAllMarkdown(const AArchives: TArchiveDataArray; const AUnitFilter: string; SB: TStringBuilder);
var
  I, J, TotalUnits: Int;
  UName: string;
begin
  TotalUnits := 0;
  for I := 0 to Length(AArchives) - 1 do
    for J := 0 to AArchives[I].Count - 1 do
      if (AUnitFilter = '') or SameText(AArchives[I].Entries[J].Iface.Name, AUnitFilter) then
        Inc(TotalUnits);

  SB.AppendLine('# Tài liệu Tham chiếu API SDK Pascal Windows x64');
  SB.AppendLine('');
  SB.AppendLine('> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).');
  SB.AppendLine('');
  SB.AppendLine('- **Tổng số Archive**: ' + IntToStr(Length(AArchives)) + ' | **Tổng số Unit**: ' + IntToStr(TotalUnits));
  SB.AppendLine('');
  SB.AppendLine('## Mục lục nhanh');
  SB.AppendLine('| Archive | Unit | Types | Consts | Vars | Routines |');
  SB.AppendLine('|---|---|---:|---:|---:|---:|');
  for I := 0 to Length(AArchives) - 1 do
    for J := 0 to AArchives[I].Count - 1 do
    begin
      UName := AArchives[I].Entries[J].Iface.Name;
      if (AUnitFilter <> '') and (not SameText(UName, AUnitFilter)) then Continue;
      SB.AppendLine('| `' + AArchives[I].FileName + '` | [' + UName + '](#unit-' + AnchorSlug(UName) + ') | ' +
        IntToStr(AArchives[I].Entries[J].Iface.Types.Count) + ' | ' +
        IntToStr(AArchives[I].Entries[J].Iface.Consts.Count) + ' | ' +
        IntToStr(AArchives[I].Entries[J].Iface.Vars.Count) + ' | ' +
        IntToStr(AArchives[I].Entries[J].Iface.Routines.Count) + ' |');
    end;
  SB.AppendLine('');

  for I := 0 to Length(AArchives) - 1 do
    for J := 0 to AArchives[I].Count - 1 do
    begin
      if (AUnitFilter <> '') and (not SameText(AArchives[I].Entries[J].Iface.Name, AUnitFilter)) then Continue;
      ExportUnitMarkdown(AArchives[I].FileName, AArchives[I].Entries[J].Iface, SB);
    end;
end;

procedure ExportAllText(const AArchives: TArchiveDataArray; const AUnitFilter: string; SB: TStringBuilder);
var
  I, J, K, L: Int;
  Ifc: TUnitInterface;
  CE: TConstEntry;
  VE: TVarEntry;
  TE: TTypeEntry;
  RS: TRoutineSig;
  Cl: TClassTypeDef;
  Rc: TRecordTypeDef;
  GT: TGenericTypeDef;
  TreeLines, DeclLines, UsageLines: TStringList;
  ValStr: string;
begin
  TreeLines := TStringList.Create();
  DeclLines := TStringList.Create();
  UsageLines := TStringList.Create();
  try
    SB.AppendLine('==============================================================================');
    SB.AppendLine('  PASCAL WINDOWS x64 SDK - VISUAL API REFERENCE (libinfo 1.2.0)');
    SB.AppendLine('==============================================================================');
    SB.AppendLine('');

    for I := 0 to Length(AArchives) - 1 do
      for J := 0 to AArchives[I].Count - 1 do
      begin
        Ifc := AArchives[I].Entries[J].Iface;
        if (AUnitFilter <> '') and (not SameText(Ifc.Name, AUnitFilter)) then Continue;

        SB.AppendLine('------------------------------------------------------------------------------');
        SB.AppendLine('UNIT: ' + Ifc.Name + '   [' + AArchives[I].FileName + ' | Target: ' + Ifc.Target + ']');
        if Ifc.SourceFile <> '' then
          SB.AppendLine('SOURCE: ' + ExtractFileName(Ifc.SourceFile));
        if FindDocFor(Ifc, 'unit', '', Ifc.Name, '') <> nil then
        begin
          ValStr := Trim(FindDocFor(Ifc, 'unit', '', Ifc.Name, '').DocText);
          if ValStr <> '' then SB.AppendLine('DESC: ' + ValStr);
        end;
        if Ifc.UsedUnits.Count > 0 then
          SB.AppendLine('USES: ' + Ifc.UsedUnits.CommaText);
        SB.AppendLine('------------------------------------------------------------------------------');

        TreeLines.Clear();
        BuildClassTreeLines(Ifc, TreeLines);
        if TreeLines.Count > 0 then
        begin
          SB.AppendLine('[CLASS HIERARCHY]');
          for K := 0 to TreeLines.Count - 1 do
            SB.AppendLine('  ' + TreeLines.Strings[K]);
          SB.AppendLine('');
        end;

        if Ifc.Consts.Count > 0 then
        begin
          SB.AppendLine('[CONSTANTS]');
          for K := 0 to Ifc.Consts.Count - 1 do
          begin
            CE := TConstEntry(Ifc.Consts.Items[K]);
            if CE.Decl.IsString then ValStr := '''' + CE.Decl.StrVal + ''''
            else if CE.Decl.IsFloat then ValStr := CE.Decl.StrVal
            else ValStr := IntToStr(CE.Decl.IntVal);
            SB.AppendLine('  ' + CE.Decl.Name + ' = ' + ValStr + ';');
          end;
          SB.AppendLine('');
        end;

        if Ifc.Vars.Count > 0 then
        begin
          SB.AppendLine('[GLOBAL VARIABLES]');
          for K := 0 to Ifc.Vars.Count - 1 do
          begin
            VE := TVarEntry(Ifc.Vars.Items[K]);
            SB.AppendLine('  ' + VE.Name + ': ' + VE.TypeRef.TypeName + ';');
          end;
          SB.AppendLine('');
        end;

        for K := 0 to Ifc.Types.Count - 1 do
        begin
          TE := TTypeEntry(Ifc.Types.Items[K]);
          if TE.Def is TClassTypeDef then
          begin
            Cl := TClassTypeDef(TE.Def);
            DeclLines.Clear();
            AppendClassDeclLines(TE.Name, True, Cl.ParentName, Cl.ImplementsNames,
              Cl.Fields, Cl.Methods, Cl.Properties, TE.Methods, '', False, DeclLines);
            SB.AppendLine('[CLASS ' + TE.Name + ']');
            for L := 0 to DeclLines.Count - 1 do SB.AppendLine(DeclLines.Strings[L]);
            UsageLines.Clear();
            AppendClassUsageSnippet(Ifc.Name, TE.Name, '', Cl.Methods, Cl.Properties, TE.Methods, UsageLines);
            SB.AppendLine('  * Mau su dung:');
            for L := 0 to UsageLines.Count - 1 do SB.AppendLine('    ' + UsageLines.Strings[L]);
            SB.AppendLine('');
          end
          else if TE.Def is TRecordTypeDef then
          begin
            Rc := TRecordTypeDef(TE.Def);
            DeclLines.Clear();
            AppendClassDeclLines(TE.Name, False, '', nil, Rc.Fields, Rc.Methods, Rc.Properties, TE.Methods, '', False, DeclLines);
            SB.AppendLine('[RECORD ' + TE.Name + ']');
            for L := 0 to DeclLines.Count - 1 do SB.AppendLine(DeclLines.Strings[L]);
            SB.AppendLine('');
          end
          else if TE.Def is TGenericTypeDef then
          begin
            GT := TGenericTypeDef(TE.Def);
            if GT.ClassDef <> nil then
            begin
              DeclLines.Clear();
              AppendClassDeclLines(TE.Name, True, GT.ClassDef.ParentName, GT.ClassDef.ImplementsNames,
                GT.ClassDef.Fields, GT.ClassDef.Methods, GT.ClassDef.Properties, TE.Methods,
                '<' + GT.ParamNames.CommaText + '>', False, DeclLines);
              SB.AppendLine('[GENERIC CLASS ' + TE.Name + '<' + GT.ParamNames.CommaText + '>]');
              for L := 0 to DeclLines.Count - 1 do SB.AppendLine(DeclLines.Strings[L]);
              SB.AppendLine('');
            end;
          end;
        end;

        if Ifc.Routines.Count > 0 then
        begin
          SB.AppendLine('[ROUTINES & CALL TEMPLATES]');
          for K := 0 to Ifc.Routines.Count - 1 do
          begin
            RS := TRoutineSig(Ifc.Routines.Items[K]);
            ValStr := FormatDocInlineComment(FindDocFor(Ifc, 'routine', '', RS.Name, RS.ResolvedEmitName));
            if ValStr <> '' then SB.AppendLine('  ' + ValStr);
            SB.AppendLine('  ' + FormatRoutineSig(RS));
            SB.AppendLine('    -> Mau goi: ' + FormatRoutineCallSample(RS));
          end;
          SB.AppendLine('');
        end;
      end;
  finally
    UsageLines.Free();
    DeclLines.Free();
    TreeLines.Free();
  end;
end;

function UnitHtmlFileName(const AUnitName: string): string;
var
  LowS, Slug: string;
  I: Int;
  Ch: UInt8;
begin
  LowS := LowerCase(Trim(AUnitName));
  Slug := '';
  for I := 0 to Length(LowS) - 1 do
  begin
    Ch := UInt8(LowS[I]);
    if ((Ch >= Ord('a')) and (Ch <= Ord('z'))) or ((Ch >= Ord('0')) and (Ch <= Ord('9'))) then
      Slug := Slug + Chr(Ch)
    else
      Slug := Slug + '_';
  end;
  Result := 'unit_' + Slug + '.html';
end;

function SanitizeTsvField(const S: string): string;
var
  I: Int;
  Ch: UInt8;
begin
  Result := '';
  for I := 0 to Length(S) - 1 do
  begin
    Ch := UInt8(S[I]);
    if (Ch = 9) or (Ch = 10) or (Ch = 13) then Result := Result + ' '
    else Result := Result + Chr(Ch);
  end;
  Result := Trim(Result);
end;

procedure SearchInEntry(const AArchiveName: string; AIfc: TUnitInterface; const AKwLower: string;
  var AHits: Int; ATsvMode: Boolean = False);
var
  I: Int;
  CE: TConstEntry;
  VE: TVarEntry;
  TE: TTypeEntry;
  RS: TRoutineSig;
  Cl: TClassTypeDef;
  Rc: TRecordTypeDef;
  GT: TGenericTypeDef;
  HtmlPg: string;

  procedure EmitTsvRow(const AKind, ASym, ASig: string);
  begin
    WriteLn(SanitizeTsvField(AArchiveName) + #9 + SanitizeTsvField(AIfc.Name) + #9 +
      SanitizeTsvField(AKind) + #9 + SanitizeTsvField(ASym) + #9 +
      SanitizeTsvField(ASig) + #9 + HtmlPg);
    Inc(AHits);
  end;

  procedure PrintDocSnippet(const AKind, AOwner, ASym, AEmitName: string);
  var
    D: TDocEntry;
    S: string;
  begin
    if ATsvMode then Exit;
    D := FindDocFor(AIfc, AKind, AOwner, ASym, AEmitName);
    if D = nil then Exit;
    S := Trim(D.DocText);
    if Length(S) > 110 then S := Copy(S, 0, 107) + '...';
    if (S <> '') or (D.Line > 0) then
      WriteLn('    { ', S, ' [line ', D.Line, '] }');
  end;

  procedure CheckMethodsProps(const OwnerN: string; AMethods, AProps, ASigs: TObjectList);
  var
    K: Int;
    MM: TMethodDecl;
    SS: TRoutineSig;
    PP: TPropertyDecl;
  begin
    if (ASigs <> nil) and (ASigs.Count > 0) then
    begin
      for K := 0 to ASigs.Count - 1 do
      begin
        SS := TRoutineSig(ASigs.Items[K]);
        if Pos(AKwLower, LowerCase(SS.Name)) >= 0 then
        begin
          if ATsvMode then EmitTsvRow('method', OwnerN + '.' + SS.Name, FormatRoutineSig(SS))
          else
          begin
            WriteLn('[', AArchiveName, '] ', AIfc.Name, '.', OwnerN, ': ', FormatRoutineSig(SS));
            PrintDocSnippet('method', OwnerN, SS.Name, SS.ResolvedEmitName);
            Inc(AHits);
          end;
        end;
      end;
    end
    else if AMethods <> nil then
      for K := 0 to AMethods.Count - 1 do
      begin
        MM := TMethodDecl(AMethods.Items[K]);
        if Pos(AKwLower, LowerCase(MM.Name)) >= 0 then
        begin
          if ATsvMode then EmitTsvRow('method', OwnerN + '.' + MM.Name, FormatMethodDecl(MM))
          else
          begin
            WriteLn('[', AArchiveName, '] ', AIfc.Name, '.', OwnerN, ': ', FormatMethodDecl(MM));
            PrintDocSnippet('method', OwnerN, MM.Name, MM.ResolvedEmitName);
            Inc(AHits);
          end;
        end;
      end;
    if AProps <> nil then
      for K := 0 to AProps.Count - 1 do
      begin
        PP := TPropertyDecl(AProps.Items[K]);
        if Pos(AKwLower, LowerCase(PP.Name)) >= 0 then
        begin
          if ATsvMode then EmitTsvRow('prop', OwnerN + '.' + PP.Name, FormatPropDecl(PP))
          else
          begin
            WriteLn('[', AArchiveName, '] ', AIfc.Name, '.', OwnerN, ': ', FormatPropDecl(PP));
            PrintDocSnippet('prop', OwnerN, PP.Name, '');
            Inc(AHits);
          end;
        end;
      end;
  end;

begin
  HtmlPg := UnitHtmlFileName(AIfc.Name);
  if Pos(AKwLower, LowerCase(AIfc.Name)) >= 0 then
  begin
    if ATsvMode then EmitTsvRow('unit', AIfc.Name, 'unit ' + AIfc.Name)
    else
    begin
      WriteLn('[', AArchiveName, '] unit ', AIfc.Name);
      PrintDocSnippet('unit', '', AIfc.Name, '');
      Inc(AHits);
    end;
  end;
  for I := 0 to AIfc.Consts.Count - 1 do
  begin
    CE := TConstEntry(AIfc.Consts.Items[I]);
    if Pos(AKwLower, LowerCase(CE.Decl.Name)) >= 0 then
    begin
      if ATsvMode then EmitTsvRow('const', CE.Decl.Name, 'const ' + CE.Decl.Name)
      else
      begin
        WriteLn('[', AArchiveName, '] ', AIfc.Name, ' const ', CE.Decl.Name);
        Inc(AHits);
      end;
    end;
  end;
  for I := 0 to AIfc.Vars.Count - 1 do
  begin
    VE := TVarEntry(AIfc.Vars.Items[I]);
    if Pos(AKwLower, LowerCase(VE.Name)) >= 0 then
    begin
      if ATsvMode then EmitTsvRow('var', VE.Name, VE.Name + ': ' + VE.TypeRef.TypeName)
      else
      begin
        WriteLn('[', AArchiveName, '] ', AIfc.Name, ' var ', VE.Name, ': ', VE.TypeRef.TypeName);
        Inc(AHits);
      end;
    end;
  end;
  for I := 0 to AIfc.Types.Count - 1 do
  begin
    TE := TTypeEntry(AIfc.Types.Items[I]);
    if Pos(AKwLower, LowerCase(TE.Name)) >= 0 then
    begin
      if ATsvMode then EmitTsvRow('type', TE.Name, 'type ' + TE.Name)
      else
      begin
        WriteLn('[', AArchiveName, '] ', AIfc.Name, ' type ', TE.Name);
        Inc(AHits);
      end;
    end;
    if TE.Def is TClassTypeDef then
    begin
      Cl := TClassTypeDef(TE.Def);
      CheckMethodsProps(TE.Name, Cl.Methods, Cl.Properties, TE.Methods);
    end
    else if TE.Def is TRecordTypeDef then
    begin
      Rc := TRecordTypeDef(TE.Def);
      CheckMethodsProps(TE.Name, Rc.Methods, Rc.Properties, TE.Methods);
    end
    else if TE.Def is TGenericTypeDef then
    begin
      GT := TGenericTypeDef(TE.Def);
      if GT.ClassDef <> nil then
        CheckMethodsProps(TE.Name + '<' + GT.ParamNames.CommaText + '>',
          GT.ClassDef.Methods, GT.ClassDef.Properties, TE.Methods);
    end;
  end;
  for I := 0 to AIfc.Routines.Count - 1 do
  begin
    RS := TRoutineSig(AIfc.Routines.Items[I]);
    if Pos(AKwLower, LowerCase(RS.Name)) >= 0 then
    begin
      if ATsvMode then EmitTsvRow('routine', RS.Name, FormatRoutineSig(RS))
      else
      begin
        WriteLn('[', AArchiveName, '] ', AIfc.Name, ': ', FormatRoutineSig(RS));
        Inc(AHits);
      end;
    end;
  end;
end;

procedure CollectLibFiles(AFiles: TStringList);
var
  LibDir, BinDir, CfgPath, Line, K, V, P: string;
  DirEntries: TList<TDirEntry>;
  Ent: TDirEntry;
  CfgLines: TStringList;
  I, EqPos, J: Int;
  Dup: Boolean;
begin
  BinDir := GetSelfDir();
  CfgPath := BinDir + 'blaise.cfg';
  if FileExists(CfgPath) then
  begin
    CfgLines := TStringList.Create();
    try
      CfgLines.LoadFromFile(CfgPath);
      for I := 0 to CfgLines.Count - 1 do
      begin
        Line := Trim(CfgLines.Strings[I]);
        if (Line = '') or (UInt8(Line[0]) = Ord('#')) then Continue;
        EqPos := Pos('=', Line);
        if EqPos <= 0 then Continue;
        K := LowerCase(Trim(Copy(Line, 0, EqPos)));
        V := Trim(Copy(Line, EqPos + 1, Length(Line) - (EqPos + 1)));
        if (K = 'lib') and (V <> '') then
        begin
          P := ResolveCfgRelPath(BinDir, V);
          if FileExists(P) then
          begin
            Dup := False;
            for J := 0 to AFiles.Count - 1 do
              if SameText(AFiles.Strings[J], P) then begin Dup := True; Break; end;
            if not Dup then AFiles.Add(P);
          end;
        end;
      end;
    finally
      CfgLines.Free();
    end;
    if AFiles.Count > 0 then Exit;
  end;

  LibDir := ReadSdkCfgValue('rtl-lib', '..\lib');
  if not DirectoryExists(LibDir) then Exit;
  try
    DirEntries := ListDirectory(LibDir);
    try
      for I := 0 to DirEntries.Count - 1 do
      begin
        Ent := DirEntries[I];
        if (Ent.Kind = fkFile) and (LowerCase(ExtractFileExt(Ent.Name)) = '.a') then
          AFiles.Add(IncludeTrailingPathDelimiter(LibDir) + Ent.Name);
      end;
      AFiles.Sort();
    finally
      DirEntries.Free();
    end;
  except
  end;
end;

function LookupFileSizeBytes(const ADir, ABaseName: string): Int64;
var
  DirEntries: TList<TDirEntry>;
  Ent: TDirEntry;
  I: Int;
begin
  Result := 0;
  if (ADir = '') or (not DirectoryExists(ADir)) then Exit;
  try
    DirEntries := ListDirectory(ADir);
    try
      for I := 0 to DirEntries.Count - 1 do
      begin
        Ent := DirEntries[I];
        if (Ent.Kind = fkFile) and SameText(Ent.Name, ABaseName) then
          Exit(Ent.Size);
      end;
    finally
      DirEntries.Free();
    end;
  except
  end;
end;

procedure ExportErrorsMarkdown(SB: TStringBuilder);
var
  I: Int;
  E: TExplainEntry;
begin
  SB.AppendLine('# Blaise Error, Lint & Diagnostic Catalog (`libinfo --explain`)');
  SB.AppendLine('');
  SB.AppendLine('Total entries: ' + IntToStr(ExplainCount()) + '. Query interactively with `libinfo --explain <CODE>` or press `F1` in `pascal_ide.exe`.');
  SB.AppendLine('');
  for I := 0 to ExplainCount() - 1 do
  begin
    E := GetExplainEntry(I);
    SB.AppendLine('## `' + E.Code + '` — ' + E.Title);
    SB.AppendLine('');
    SB.AppendLine('- **Category**: ' + E.Category);
    if E.Where <> '' then SB.AppendLine('- **Where**: ' + E.Where);
    if E.Cause <> '' then SB.AppendLine('- **Cause**: ' + E.Cause);
    if E.DebugTip <> '' then SB.AppendLine('- **Debug Tip**: ' + E.DebugTip);
    if E.Fix <> '' then SB.AppendLine('- **Fix**: ' + E.Fix);
    if E.BadExample <> '' then
    begin
      SB.AppendLine('- **Avoid**:');
      SB.AppendLine('```pascal');
      SB.AppendLine(E.BadExample);
      SB.AppendLine('```');
    end;
    if E.GoodExample <> '' then
    begin
      SB.AppendLine('- **Recommended**:');
      SB.AppendLine('```pascal');
      SB.AppendLine(E.GoodExample);
      SB.AppendLine('```');
    end;
    if E.SeeAlso <> '' then SB.AppendLine('- **See also**: `' + E.SeeAlso + '`');
    SB.AppendLine('');
  end;
end;

procedure PrintHelp();
begin
  WriteLn('libinfo 1.3.0 - Pascal Library Interface Inspector & Doc Exporter (.a / .o)');
  WriteLn('Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)');
  WriteLn('');
  WriteLn('Usage:');
  WriteLn('  libinfo <file.a|file.o>                  List all units and item counts');
  WriteLn('  libinfo <file.a|file.o> <UnitName>       Print Pascal interface declarations');
  WriteLn('  libinfo --search <kw> [file.a ...]       Search symbols (uses blaise.cfg lib= / ..\lib)');
  WriteLn('  libinfo --search-tsv <kw> [file.a ...]   Machine-readable TSV search (Archive Unit Kind Sym Sig HtmlPage)');
  WriteLn('  libinfo --doc-html <Unit> [file.a ...]   Render single unit Javadoc HTML to stdout (with lib-debug docs)');
  WriteLn('  libinfo --export-md <out.md|->    [--all | file.a ...] [--unit <Name>]');
  WriteLn('  libinfo --export-txt <out.txt|->  [--all | file.a ...] [--unit <Name>]');
  WriteLn('  libinfo --export-html <out_dir>   [--all | file.a ...] [--debug-lib-dir <dir>] [--unit <Name>]');
  WriteLn('  libinfo --export-errors <out.md|->       Export all --explain diagnostic entries to Markdown');
  WriteLn('  libinfo --explain <code|kw>              Explain LINT/runtime/compiler error with examples');
  WriteLn('  libinfo --list-errors                    List all built-in error/lint codes for --explain');
  WriteLn('  libinfo --version | --help');
end;

var
  ModeSearch, ModeSearchTsv, ModeDocHtml, ModeExportMd, ModeExportTxt, ModeExportHtml, ModeExportErrors, ScanAll: Boolean;
  ModeExplain, ModeListErrors: Boolean;
  Keyword, ExplainQuery, UnitFilter, ExportOut, DebugLibDir, RelLibDir, Arg: string;
  Files: TStringList;
  I, J, Cnt, Hits, HtmlFiles: Int;
  HtmlBytes: Int64;
  Entries: TUnitEntryArray;
  Archives: TArchiveDataArray;
  HtmlArchives: THtmlArchiveArray;
  FoundUnit: Boolean;
  SB: TStringBuilder;
  DocText: string;
begin
  SetConsoleOutputCP(65001);
  if ParamCount() < 1 then
  begin
    PrintHelp();
    Halt(1);
  end;
  if (ParamStr(1) = '--version') or (ParamStr(1) = '-v') then
  begin
    WriteLn('libinfo 1.3.0 - Pascal Library Interface Inspector & Doc Exporter (.a / .o)');
    WriteLn('Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)');
    Halt(0);
  end;
  if (ParamStr(1) = '--help') or (ParamStr(1) = '-h') then
  begin
    PrintHelp();
    Halt(0);
  end;

  Files := TStringList.Create();
  try
    ModeSearch := False;
    ModeSearchTsv := False;
    ModeDocHtml := False;
    ModeExportMd := False;
    ModeExportTxt := False;
    ModeExportHtml := False;
    ModeExportErrors := False;
    ModeExplain := False;
    ModeListErrors := False;
    ScanAll := False;
    Keyword := '';
    ExplainQuery := '';
    UnitFilter := '';
    ExportOut := '';
    DebugLibDir := '';
    I := 1;
    while I <= ParamCount() do
    begin
      Arg := ParamStr(I);
      if (Arg = '--search') or (Arg = '-s') then
      begin
        ModeSearch := True;
        if I < ParamCount() then begin Inc(I); Keyword := ParamStr(I); end;
      end
      else if Arg = '--search-tsv' then
      begin
        ModeSearch := True;
        ModeSearchTsv := True;
        if I < ParamCount() then begin Inc(I); Keyword := ParamStr(I); end;
      end
      else if Arg = '--doc-html' then
      begin
        ModeDocHtml := True;
        if I < ParamCount() then begin Inc(I); UnitFilter := ParamStr(I); end;
      end
      else if (Arg = '--explain') or (Arg = '-e') then
      begin
        ModeExplain := True;
        if I < ParamCount() then begin Inc(I); ExplainQuery := ParamStr(I); end;
      end
      else if Copy(Arg, 0, 10) = '--explain=' then
      begin
        ModeExplain := True;
        ExplainQuery := Copy(Arg, 10, Length(Arg) - 10);
      end
      else if Arg = '--list-errors' then
        ModeListErrors := True
      else if Arg = '--export-md' then
      begin
        ModeExportMd := True;
        if I < ParamCount() then begin Inc(I); ExportOut := ParamStr(I); end;
      end
      else if Arg = '--export-txt' then
      begin
        ModeExportTxt := True;
        if I < ParamCount() then begin Inc(I); ExportOut := ParamStr(I); end;
      end
      else if Arg = '--export-html' then
      begin
        ModeExportHtml := True;
        if I < ParamCount() then begin Inc(I); ExportOut := ParamStr(I); end;
      end
      else if Arg = '--export-errors' then
      begin
        ModeExportErrors := True;
        if I < ParamCount() then begin Inc(I); ExportOut := ParamStr(I); end;
      end
      else if Arg = '--debug-lib-dir' then
      begin
        if I < ParamCount() then begin Inc(I); DebugLibDir := ParamStr(I); end;
      end
      else if Arg = '--unit' then
      begin
        if I < ParamCount() then begin Inc(I); UnitFilter := ParamStr(I); end;
      end
      else if Arg = '--all' then
        ScanAll := True
      else if ModeSearch or ModeDocHtml or ModeExportMd or ModeExportTxt or ModeExportHtml then
        Files.Add(Arg)
      else if Files.Count = 0 then
        Files.Add(Arg)
      else
        UnitFilter := Arg;
      Inc(I);
    end;

    if ModeListErrors then
    begin
      PrintExplainList();
      Halt(0);
    end;

    if ModeExplain then
    begin
      if ExplainQuery = '' then
      begin
        WriteLn(StdErr, 'libinfo error: --explain requires a code or keyword (e.g. LINT-006)');
        Halt(1);
      end;
      if not RunExplainQuery(ExplainQuery) then Halt(1);
      Halt(0);
    end;

    if ModeExportErrors then
    begin
      if ExportOut = '' then
      begin
        WriteLn(StdErr, 'libinfo error: --export-errors requires an output path');
        Halt(1);
      end;
      SB := TStringBuilder.Create();
      try
        ExportErrorsMarkdown(SB);
        DocText := SB.ToString();
      finally
        SB.Free();
      end;
      if ExportOut = '-' then
        WriteLn(DocText)
      else
      begin
        WriteTextFileUtf8(ExportOut, DocText);
        WriteLn('libinfo: exported ', Length(DocText), ' bytes -> ', ExportOut);
      end;
      Halt(0);
    end;

    if ModeSearch and (Keyword = '') then
    begin
      WriteLn(StdErr, 'libinfo error: --search requires a keyword');
      Halt(1);
    end;

    if (ModeExportMd or ModeExportTxt or ModeExportHtml) and (ExportOut = '') then
    begin
      WriteLn(StdErr, 'libinfo error: --export-md / --export-txt / --export-html requires an output path');
      Halt(1);
    end;

    if ((ModeSearch or ModeDocHtml or ModeExportMd or ModeExportTxt or ModeExportHtml or (UnitFilter <> '')) and (Files.Count = 0)) or ScanAll then
      if Files.Count = 0 then CollectLibFiles(Files);

    if Files.Count = 0 then
    begin
      WriteLn(StdErr, 'libinfo error: no .a or .o files specified or found via blaise.cfg / ..\lib');
      Halt(1);
    end;

    if (Length(UnitFilter) > 0) and (UInt8(UnitFilter[Length(UnitFilter) - 1]) = Ord(':')) then
      UnitFilter := Copy(UnitFilter, 0, Length(UnitFilter) - 1);

    if ModeExportMd or ModeExportTxt or ModeExportHtml or ModeDocHtml then
    begin
      SetLength(Archives, 0);
      for I := 0 to Files.Count - 1 do
      begin
        if not FileExists(Files.Strings[I]) then Continue;
        Cnt := LoadUnitsFromPath(Files.Strings[I], Entries);
        if Cnt > 0 then
        begin
          J := Length(Archives);
          SetLength(Archives, J + 1);
          Archives[J].FileName := ExtractFileName(Files.Strings[I]);
          Archives[J].Count := Cnt;
          Archives[J].Entries := Entries;
        end
        else
          FreeUnitEntries(Entries, Cnt);
      end;

      OverlayDebugDocs(Archives, DebugLibDir);

      if ModeExportHtml or ModeDocHtml then
      begin
        RelLibDir := ReadSdkCfgValue('rtl-lib', '..\lib');
        if DebugLibDir = '' then
          DebugLibDir := ReadSdkCfgValue('debug-lib', '..\lib-debug');
        SetLength(HtmlArchives, Length(Archives));
        for I := 0 to Length(Archives) - 1 do
        begin
          HtmlArchives[I].FileName := Archives[I].FileName;
          HtmlArchives[I].Count := Archives[I].Count;
          HtmlArchives[I].RelSizeBytes := LookupFileSizeBytes(RelLibDir, Archives[I].FileName);
          HtmlArchives[I].DbgSizeBytes := LookupFileSizeBytes(DebugLibDir, Archives[I].FileName);
          SetLength(HtmlArchives[I].Entries, Archives[I].Count);
          for J := 0 to Archives[I].Count - 1 do
          begin
            HtmlArchives[I].Entries[J].MemberName := Archives[I].Entries[J].MemberName;
            HtmlArchives[I].Entries[J].Iface := Archives[I].Entries[J].Iface;
          end;
        end;
        try
          if ModeDocHtml then
          begin
            DocText := RenderSingleUnitHtml(HtmlArchives, UnitFilter);
            if DocText = '' then
            begin
              WriteLn(StdErr, 'libinfo error: unit ''', UnitFilter, ''' not found for --doc-html');
              Halt(1);
            end;
            WriteLn(DocText);
          end
          else
          begin
            ExportHtmlDocsSite(HtmlArchives, ExportOut, UnitFilter, HtmlFiles, HtmlBytes);
            WriteLn('libinfo: exported ', HtmlFiles, ' HTML/asset files (', HtmlBytes, ' bytes) -> ', ExportOut);
          end;
        finally
          for I := 0 to Length(Archives) - 1 do
            FreeUnitEntries(Archives[I].Entries, Archives[I].Count);
        end;
        Halt(0);
      end;

      SB := TStringBuilder.Create();
      try
        if ModeExportMd then
          ExportAllMarkdown(Archives, UnitFilter, SB)
        else
          ExportAllText(Archives, UnitFilter, SB);
        DocText := SB.ToString();
      finally
        SB.Free();
        for I := 0 to Length(Archives) - 1 do
          FreeUnitEntries(Archives[I].Entries, Archives[I].Count);
      end;

      if ExportOut = '-' then
        WriteLn(DocText)
      else
      begin
        WriteTextFileUtf8(ExportOut, DocText);
        WriteLn('libinfo: exported ', Length(DocText), ' bytes -> ', ExportOut);
      end;
      Halt(0);
    end;

    if ModeSearch then
    begin
      if DebugLibDir = '' then
        DebugLibDir := ReadSdkCfgValue('debug-lib', '..\lib-debug');
      Hits := 0;
      for I := 0 to Files.Count - 1 do
      begin
        if not FileExists(Files.Strings[I]) then Continue;
        Cnt := LoadUnitsFromPath(Files.Strings[I], Entries);
        OverlayDebugDocsForArchive(IncludeTrailingPathDelimiter(DebugLibDir) + ExtractFileName(Files.Strings[I]),
          Entries, Cnt);
        try
          for J := 0 to Cnt - 1 do
            SearchInEntry(ExtractFileName(Files.Strings[I]), Entries[J].Iface,
              LowerCase(Keyword), Hits, ModeSearchTsv);
        finally
          FreeUnitEntries(Entries, Cnt);
        end;
      end;
      if not ModeSearchTsv then
        WriteLn('Found ', Hits, ' match(es) for ''', Keyword, '''.');
      Halt(0);
    end;

    if UnitFilter <> '' then
    begin
      if DebugLibDir = '' then
        DebugLibDir := ReadSdkCfgValue('debug-lib', '..\lib-debug');
      FoundUnit := False;
      for I := 0 to Files.Count - 1 do
      begin
        if not FileExists(Files.Strings[I]) then Continue;
        Cnt := LoadUnitsFromPath(Files.Strings[I], Entries);
        OverlayDebugDocsForArchive(IncludeTrailingPathDelimiter(DebugLibDir) + ExtractFileName(Files.Strings[I]),
          Entries, Cnt);
        try
          for J := 0 to Cnt - 1 do
            if SameText(Entries[J].Iface.Name, UnitFilter) then
            begin
              DumpUnitDecl(Entries[J].Iface);
              FoundUnit := True;
              Break;
            end;
        finally
          FreeUnitEntries(Entries, Cnt);
        end;
        if FoundUnit then Break;
      end;
      if not FoundUnit then
      begin
        WriteLn(StdErr, 'libinfo error: unit ''', UnitFilter, ''' not found in specified libraries');
        Halt(1);
      end;
      Halt(0);
    end;

    if not FileExists(Files.Strings[0]) then
    begin
      WriteLn(StdErr, 'libinfo error: file not found: ', Files.Strings[0]);
      Halt(1);
    end;

    if DebugLibDir = '' then
      DebugLibDir := ReadSdkCfgValue('debug-lib', '..\lib-debug');
    Cnt := LoadUnitsFromPath(Files.Strings[0], Entries);
    OverlayDebugDocsForArchive(IncludeTrailingPathDelimiter(DebugLibDir) + ExtractFileName(Files.Strings[0]),
      Entries, Cnt);
    try
      WriteLn('Archive/Object: ', Files.Strings[0], ' (', Cnt, ' unit(s))');
      for J := 0 to Cnt - 1 do
        WriteLn('  ', Entries[J].Iface.Name,
          '  [types=', Entries[J].Iface.Types.Count,
          ', consts=', Entries[J].Iface.Consts.Count,
          ', vars=', Entries[J].Iface.Vars.Count,
          ', routines=', Entries[J].Iface.Routines.Count,
          ', generics=', Entries[J].Iface.GenericBodies.Count, ']');
    finally
      FreeUnitEntries(Entries, Cnt);
    end;
  finally
    Files.Free();
  end;
end.
