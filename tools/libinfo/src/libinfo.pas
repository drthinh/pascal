{
  libinfo — Clean-room Archive & Object Interface Inspector for Pascal SDK
  Reads embedded .blaise.iface metadata from .a static libraries and .o ELF objects
  so developers can inspect units, classes, methods, properties, constants, types,
  and routines without shipping .pas sources.
}
program libinfo;

uses
  SysUtils, Classes, Contnrs, Generics.Collections, streams, IO.Files,
  blaise.elfreader, uIfaceObject, uUnitInterface, uUnitInterfaceIO, uAST, uSymbolTable;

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

procedure DumpClassOrRecord(const AName: string; AIsClass: Boolean;
  const AParent: string; AImpls: TStringList; AFields, AMethods, AProps, ASigs: TObjectList;
  const ATypeParams: string);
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
  WriteLn(Hdr);

  if AFields <> nil then
    for I := 0 to AFields.Count - 1 do
    begin
      F := TFieldDecl(AFields.Items[I]);
      FieldNames := '';
      for J := 0 to F.Names.Count - 1 do
      begin
        if J > 0 then FieldNames := FieldNames + ', ';
        FieldNames := FieldNames + F.Names.Strings[J];
      end;
      WriteLn('    ', VisPrefix(F.Visibility), ' ', FieldNames, ': ', F.TypeName, ';');
    end;
  if (ASigs <> nil) and (ASigs.Count > 0) then
    for I := 0 to ASigs.Count - 1 do
    begin
      RS := TRoutineSig(ASigs.Items[I]);
      WriteLn('    ', VisPrefix(RS.Visibility), ' ', FormatRoutineSig(RS));
    end
  else if AMethods <> nil then
    for I := 0 to AMethods.Count - 1 do
    begin
      M := TMethodDecl(AMethods.Items[I]);
      WriteLn('    ', VisPrefix(M.Visibility), ' ', FormatMethodDecl(M));
    end;
  if AProps <> nil then
    for I := 0 to AProps.Count - 1 do
    begin
      P := TPropertyDecl(AProps.Items[I]);
      WriteLn('    ', VisPrefix(P.Visibility), ' ', FormatPropDecl(P));
    end;
  WriteLn('  end;');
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
  M: TMethodDecl;
  EnStr, ParStr: string;
begin
  WriteLn('unit ', AIfc.Name, ';');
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
      WriteLn('  ', VE.Name, ': ', VE.TypeRef.TypeName, ';');
    end;
  end;

  if AIfc.Routines.Count > 0 then
  begin
    WriteLn('');
    for I := 0 to AIfc.Routines.Count - 1 do
    begin
      RS := TRoutineSig(AIfc.Routines.Items[I]);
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

procedure SearchInEntry(const AArchiveName: string; AIfc: TUnitInterface; const AKwLower: string;
  var AHits: Int);
var
  I, J: Int;
  CE: TConstEntry;
  VE: TVarEntry;
  TE: TTypeEntry;
  RS: TRoutineSig;
  Cl: TClassTypeDef;
  Rc: TRecordTypeDef;
  GT: TGenericTypeDef;
  M: TMethodDecl;
  P: TPropertyDecl;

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
          WriteLn('[', AArchiveName, '] ', AIfc.Name, '.', OwnerN, ': ', FormatRoutineSig(SS));
          Inc(AHits);
        end;
      end;
    end
    else if AMethods <> nil then
      for K := 0 to AMethods.Count - 1 do
      begin
        MM := TMethodDecl(AMethods.Items[K]);
        if Pos(AKwLower, LowerCase(MM.Name)) >= 0 then
        begin
          WriteLn('[', AArchiveName, '] ', AIfc.Name, '.', OwnerN, ': ', FormatMethodDecl(MM));
          Inc(AHits);
        end;
      end;
    if AProps <> nil then
      for K := 0 to AProps.Count - 1 do
      begin
        PP := TPropertyDecl(AProps.Items[K]);
        if Pos(AKwLower, LowerCase(PP.Name)) >= 0 then
        begin
          WriteLn('[', AArchiveName, '] ', AIfc.Name, '.', OwnerN, ': ', FormatPropDecl(PP));
          Inc(AHits);
        end;
      end;
  end;

begin
  if Pos(AKwLower, LowerCase(AIfc.Name)) >= 0 then
  begin
    WriteLn('[', AArchiveName, '] unit ', AIfc.Name);
    Inc(AHits);
  end;
  for I := 0 to AIfc.Consts.Count - 1 do
  begin
    CE := TConstEntry(AIfc.Consts.Items[I]);
    if Pos(AKwLower, LowerCase(CE.Decl.Name)) >= 0 then
    begin
      WriteLn('[', AArchiveName, '] ', AIfc.Name, ' const ', CE.Decl.Name);
      Inc(AHits);
    end;
  end;
  for I := 0 to AIfc.Vars.Count - 1 do
  begin
    VE := TVarEntry(AIfc.Vars.Items[I]);
    if Pos(AKwLower, LowerCase(VE.Name)) >= 0 then
    begin
      WriteLn('[', AArchiveName, '] ', AIfc.Name, ' var ', VE.Name, ': ', VE.TypeRef.TypeName);
      Inc(AHits);
    end;
  end;
  for I := 0 to AIfc.Types.Count - 1 do
  begin
    TE := TTypeEntry(AIfc.Types.Items[I]);
    if Pos(AKwLower, LowerCase(TE.Name)) >= 0 then
    begin
      WriteLn('[', AArchiveName, '] ', AIfc.Name, ' type ', TE.Name);
      Inc(AHits);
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
      WriteLn('[', AArchiveName, '] ', AIfc.Name, ': ', FormatRoutineSig(RS));
      Inc(AHits);
    end;
  end;
end;

procedure PrintHelp();
begin
  WriteLn('libinfo 1.1.0 - Pascal Library Interface Inspector (.a / .o)');
  WriteLn('Author: Nguyễn Đức Thịnh (dr.nguyenducthinh@gmail.com)');
  WriteLn('');
  WriteLn('Usage:');
  WriteLn('  libinfo <file.a|file.o>              List all units and item counts');
  WriteLn('  libinfo <file.a|file.o> <UnitName>   Print Pascal interface declarations');
  WriteLn('  libinfo --search <kw> [file.a ...]   Search symbols (auto-scans ..\lib\*.a if omitted)');
  WriteLn('  libinfo --version | --help');
end;

var
  ModeSearch: Boolean;
  Keyword, UnitFilter, LibDir: string;
  Files: TStringList;
  DirEntries: TList<TDirEntry>;
  Ent: TDirEntry;
  I, J, Cnt, Hits: Int;
  Entries: TUnitEntryArray;
  FoundUnit: Boolean;
begin
  SetConsoleOutputCP(65001);
  if ParamCount() < 1 then
  begin
    PrintHelp();
    Halt(1);
  end;
  if (ParamStr(1) = '--version') or (ParamStr(1) = '-v') then
  begin
    WriteLn('libinfo 1.1.0 - Pascal Library Interface Inspector (.a / .o)');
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
    Keyword := '';
    UnitFilter := '';
    I := 1;
    while I <= ParamCount() do
    begin
      if (ParamStr(I) = '--search') or (ParamStr(I) = '-s') then
      begin
        ModeSearch := True;
        if I < ParamCount() then begin Inc(I); Keyword := ParamStr(I); end;
      end
      else if Files.Count = 0 then
        Files.Add(ParamStr(I))
      else if not ModeSearch then
        UnitFilter := ParamStr(I)
      else
        Files.Add(ParamStr(I));
      Inc(I);
    end;

    if ModeSearch and (Keyword = '') then
    begin
      WriteLn(StdErr, 'libinfo error: --search requires a keyword');
      Halt(1);
    end;

    if ModeSearch and (Files.Count = 0) then
    begin
      LibDir := ExpandFileName(GetSelfDir() + '..\lib');
      if DirectoryExists(LibDir) then
      begin
        try
          DirEntries := ListDirectory(LibDir);
          try
            for I := 0 to DirEntries.Count - 1 do
            begin
              Ent := DirEntries[I];
              if (Ent.Kind = fkFile) and (LowerCase(ExtractFileExt(Ent.Name)) = '.a') then
                Files.Add(IncludeTrailingPathDelimiter(LibDir) + Ent.Name);
            end;
          finally
            DirEntries.Free();
          end;
        except
        end;
      end;
    end;

    if Files.Count = 0 then
    begin
      WriteLn(StdErr, 'libinfo error: no .a or .o files specified or found in ..\lib');
      Halt(1);
    end;

    if ModeSearch then
    begin
      Hits := 0;
      for I := 0 to Files.Count - 1 do
      begin
        if not FileExists(Files.Strings[I]) then Continue;
        Cnt := LoadUnitsFromPath(Files.Strings[I], Entries);
        try
          for J := 0 to Cnt - 1 do
            SearchInEntry(ExtractFileName(Files.Strings[I]), Entries[J].Iface,
              LowerCase(Keyword), Hits);
        finally
          FreeUnitEntries(Entries, Cnt);
        end;
      end;
      WriteLn('Found ', Hits, ' match(es) for ''', Keyword, '''.');
      Halt(0);
    end;

    if not FileExists(Files.Strings[0]) then
    begin
      WriteLn(StdErr, 'libinfo error: file not found: ', Files.Strings[0]);
      Halt(1);
    end;

    Cnt := LoadUnitsFromPath(Files.Strings[0], Entries);
    try
      if UnitFilter <> '' then
      begin
        FoundUnit := False;
        for J := 0 to Cnt - 1 do
          if SameText(Entries[J].Iface.Name, UnitFilter) then
          begin
            DumpUnitDecl(Entries[J].Iface);
            FoundUnit := True;
            Break;
          end;
        if not FoundUnit then
        begin
          WriteLn(StdErr, 'libinfo error: unit ''', UnitFilter, ''' not found in ', Files.Strings[0]);
          Halt(1);
        end;
      end
      else
      begin
        WriteLn('Archive/Object: ', Files.Strings[0], ' (', Cnt, ' unit(s))');
        for J := 0 to Cnt - 1 do
          WriteLn('  ', Entries[J].Iface.Name,
            '  [types=', Entries[J].Iface.Types.Count,
            ', consts=', Entries[J].Iface.Consts.Count,
            ', vars=', Entries[J].Iface.Vars.Count,
            ', routines=', Entries[J].Iface.Routines.Count,
            ', generics=', Entries[J].Iface.GenericBodies.Count, ']');
      end;
    finally
      FreeUnitEntries(Entries, Cnt);
    end;
  finally
    Files.Free();
  end;
end.
