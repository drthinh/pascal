{
  Delphi-Style Searchable Tool Palette Catalog & .frm Snippet Builder
  6 Categorized Component Groups: Standard, Additional, Win32, Data Controls, CoreUI Layouts, FlatUI
}
unit ide.palette;

interface

uses
  SysUtils,
  ide.proc;

type
  TPaletteComponent = record
    Category: string;
    ClassName: string;
    Prefix: string;
    Hint: string;
    DefaultW: Int32;
    DefaultH: Int32;
  end;
  TPaletteList = array of TPaletteComponent;

procedure GetPaletteCatalog(out AItems: TPaletteList);
procedure FilterPalette(const AQuery: string; out AItems: TPaletteList);
function BuildComponentFrmSnippet(const AClassName, ACompName: string;
  ALeft, ATop: Int32): string;
function FindPaletteItem(const AClassName: string; out AItem: TPaletteComponent): Boolean;

implementation

procedure PushPal(var AItems: TPaletteList; const ACat, AClass, APrefix, AHint: string;
  AW, AH: Int32);
var
  N: Int32;
begin
  N := Int32(Length(AItems));
  SetLength(AItems, N + 1);
  AItems[N].Category := ACat;
  AItems[N].ClassName := AClass;
  AItems[N].Prefix := APrefix;
  AItems[N].Hint := AHint;
  AItems[N].DefaultW := AW;
  AItems[N].DefaultH := AH;
end;

procedure GetPaletteCatalog(out AItems: TPaletteList);
begin
  SetLength(AItems, 0);

  { Standard }
  PushPal(AItems, 'Standard', 'TLabel', 'Lbl', 'Static text label', 90, 20);
  PushPal(AItems, 'Standard', 'TEdit', 'Edt', 'Single-line Win32 edit box', 160, 26);
  PushPal(AItems, 'Standard', 'TMemo', 'Mem', 'Multi-line text editor', 240, 110);
  PushPal(AItems, 'Standard', 'TButton', 'Btn', 'Standard push button', 100, 30);
  PushPal(AItems, 'Standard', 'TCheckBox', 'Chk', 'Boolean checkbox control', 130, 24);
  PushPal(AItems, 'Standard', 'TRadioButton', 'Rad', 'Mutually exclusive radio button', 130, 24);
  PushPal(AItems, 'Standard', 'TListBox', 'Lst', 'Selectable list of strings', 180, 120);
  PushPal(AItems, 'Standard', 'TComboBox', 'Cmb', 'Drop-down combo box', 160, 26);
  PushPal(AItems, 'Standard', 'TGroupBox', 'Grp', 'Bordered caption container', 220, 140);

  { Additional }
  PushPal(AItems, 'Additional', 'TPanel', 'Pnl', 'Container panel', 240, 120);
  PushPal(AItems, 'Additional', 'TSplitter', 'Spl', 'Resizable dock splitter', 6, 120);
  PushPal(AItems, 'Additional', 'TImage', 'Img', 'Bitmap / PNG display surface', 140, 100);
  PushPal(AItems, 'Additional', 'TBitBtn', 'BBtn', 'Button with standard modal kind', 100, 30);
  PushPal(AItems, 'Additional', 'TSpeedButton', 'Spd', 'Flat toggleable toolbar button', 84, 28);
  PushPal(AItems, 'Additional', 'TStringGrid', 'Grid', 'Double-buffered table grid', 280, 160);
  PushPal(AItems, 'Additional', 'TValueListEditor', 'Vle', 'Key/Value property grid', 240, 160);
  PushPal(AItems, 'Additional', 'TColorBox', 'Clr', 'Win32 color selector combo', 160, 26);

  { Win32 }
  PushPal(AItems, 'Win32', 'TPageControl', 'Pages', 'Tabbed multi-page container', 320, 200);
  PushPal(AItems, 'Win32', 'TTreeView', 'Tree', 'Hierarchical tree control', 200, 180);
  PushPal(AItems, 'Win32', 'TListView', 'Lv', 'Report columns / virtual list view', 280, 160);
  PushPal(AItems, 'Win32', 'TProgressBar', 'Pb', 'Win32 progress indicator', 200, 22);
  PushPal(AItems, 'Win32', 'TTrackBar', 'Trk', 'Win32 slider track bar', 180, 30);
  PushPal(AItems, 'Win32', 'TStatusBar', 'Sts', 'Bottom status strip with panels', 320, 24);
  PushPal(AItems, 'Win32', 'TToolBar', 'Tb', 'Horizontal button bar', 320, 34);
  PushPal(AItems, 'Win32', 'TDateTimePicker', 'Dtp', 'Native Win32 date picker', 160, 26);
  PushPal(AItems, 'Win32', 'TRichEdit', 'Re', 'Formatted text editor', 260, 140);

  { Data Controls }
  PushPal(AItems, 'Data Controls', 'TMemDataset', 'Ds', 'In-memory indexable TDataSet', 36, 36);
  PushPal(AItems, 'Data Controls', 'TDataSource', 'Src', 'Connects TDataSet to data-aware controls', 36, 36);
  PushPal(AItems, 'Data Controls', 'TDBGrid', 'DbGrid', 'Data-bound table grid', 320, 180);
  PushPal(AItems, 'Data Controls', 'TDBNavigator', 'DbNav', 'Record navigation button strip', 280, 32);
  PushPal(AItems, 'Data Controls', 'TDBEdit', 'DbEdt', 'Data-bound single-line edit', 180, 26);
  PushPal(AItems, 'Data Controls', 'TDBComboBox', 'DbCmb', 'Data-bound combo box', 180, 26);

  { CoreUI Layouts }
  PushPal(AItems, 'CoreUI Layouts', 'TUiDockLayout', 'Dock', 'Top/Bottom/Left/Right/Center responsive dock', 320, 220);
  PushPal(AItems, 'CoreUI Layouts', 'TUiFlexLayout', 'Flex', 'Weighted horizontal/vertical flex row', 300, 48);
  PushPal(AItems, 'CoreUI Layouts', 'TUiStackLayout', 'Stack', 'Automatic stacked vertical/horizontal box', 260, 180);
  PushPal(AItems, 'CoreUI Layouts', 'TUiGridLayout', 'LayGrid', 'Responsive column/row track grid', 300, 180);
  PushPal(AItems, 'CoreUI Layouts', 'TUiSplitLayout', 'LaySplit', 'Proportional draggable split view', 320, 200);

  { FlatUI }
  PushPal(AItems, 'FlatUI', 'TFlatCard', 'Card', 'Office 2019 styled bordered card container', 280, 140);
  PushPal(AItems, 'FlatUI', 'TFlatButton', 'FBtn', 'Fluent themed accent button', 120, 32);
  PushPal(AItems, 'FlatUI', 'TFlatTextBox', 'FTxt', 'Themed modern text input', 180, 32);
  PushPal(AItems, 'FlatUI', 'TFlatBadge', 'FBadge', 'Status pill badge', 100, 24);
  PushPal(AItems, 'FlatUI', 'TFlatProgressBar', 'FPb', 'Rounded themed progress bar', 200, 18);
  PushPal(AItems, 'FlatUI', 'TFlatSwitch', 'FSw', 'Animated boolean toggle switch', 54, 26);
end;

procedure FilterPalette(const AQuery: string; out AItems: TPaletteList);
var
  All: TPaletteList;
  Q: string;
  I, N: Int32;
begin
  GetPaletteCatalog(All);
  Q := Trim(AQuery);
  if Q = '' then
  begin
    AItems := All;
    Exit;
  end;
  SetLength(AItems, 0);
  for I := 0 to Int32(Length(All)) - 1 do
  begin
    if (StrPosCI(All[I].ClassName, Q) >= 0) or
       (StrPosCI(All[I].Category, Q) >= 0) or
       (StrPosCI(All[I].Hint, Q) >= 0) then
    begin
      N := Int32(Length(AItems));
      SetLength(AItems, N + 1);
      AItems[N] := All[I];
    end;
  end;
end;

function FindPaletteItem(const AClassName: string; out AItem: TPaletteComponent): Boolean;
var
  All: TPaletteList;
  I: Int32;
begin
  GetPaletteCatalog(All);
  for I := 0 to Int32(Length(All)) - 1 do
    if LowerAsciiStr(All[I].ClassName) = LowerAsciiStr(AClassName) then
    begin
      AItem := All[I];
      Exit(True);
    end;
  Result := False;
end;

function BuildComponentFrmSnippet(const AClassName, ACompName: string;
  ALeft, ATop: Int32): string;
var
  Item: TPaletteComponent;
  W, H: Int32;
begin
  if FindPaletteItem(AClassName, Item) then
  begin
    W := Item.DefaultW;
    H := Item.DefaultH;
  end
  else
  begin
    W := 140;
    H := 30;
  end;
  Result :=
    '  object ' + ACompName + ': ' + AClassName + #10 +
    '    Left = ' + IntToStr(ALeft) + #10 +
    '    Top = ' + IntToStr(ATop) + #10 +
    '    Width = ' + IntToStr(W) + #10 +
    '    Height = ' + IntToStr(H) + #10 +
    '    Caption = ''' + ACompName + '''' + #10 +
    '  end' + #10;
end;

end.
