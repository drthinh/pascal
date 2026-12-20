{
  Clean-Room Delphi 2010 Compatibility - CheckLst (TCheckListBox)
  Original implementation built over gui.comctrls.TListView with LVS_EX_CHECKBOXES.
}
unit CheckLst;

interface

uses
  gui.classes, gui.controls, gui.comctrls;

type
  TCheckListBox = class (TListView)
  private
    FOnClickCheck: TNotifyEvent;
    function GetCount(): Int32;
    function GetItemIndex(): Int32;
    procedure SetItemIndex(AValue: Int32);
    function GetChecked(AIndex: Int32): Boolean;
    procedure SetChecked(AIndex: Int32; AValue: Boolean);
    function GetItemText(AIndex: Int32): string;
    procedure SetItemText(AIndex: Int32; const AValue: string);
  protected
    procedure AfterCreateHandle; override;
  public
    constructor Create(AOwner: TComponent); override;
    function AddItem(const AText: string; AChecked: Boolean = False): Int32;
    procedure Clear;
    property Count: Int32 read GetCount;
    property ItemIndex: Int32 read GetItemIndex write SetItemIndex;
    property Checked[AIndex: Int32]: Boolean read GetChecked write SetChecked;
    property Items[AIndex: Int32]: string read GetItemText write SetItemText;
    property OnClickCheck: TNotifyEvent read FOnClickCheck write FOnClickCheck;
  end;

implementation

constructor TCheckListBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Checkboxes := True;
  Width := 200;
  Height := 160;
end;

procedure TCheckListBox.AfterCreateHandle;
begin
  inherited AfterCreateHandle();
  AddColumn(0, '', ClientWidth - 4);
end;

function TCheckListBox.GetCount(): Int32;
begin
  Result := ItemCount;
end;

function TCheckListBox.GetItemIndex(): Int32;
begin
  Result := SelectedIndex;
end;

procedure TCheckListBox.SetItemIndex(AValue: Int32);
begin
  SelectedIndex := AValue;
end;

function TCheckListBox.GetChecked(AIndex: Int32): Boolean;
begin
  Result := GetItemChecked(AIndex);
end;

procedure TCheckListBox.SetChecked(AIndex: Int32; AValue: Boolean);
begin
  SetItemChecked(AIndex, AValue);
end;

function TCheckListBox.GetItemText(AIndex: Int32): string;
begin
  Result := GetSubItem(AIndex, 0);
end;

procedure TCheckListBox.SetItemText(AIndex: Int32; const AValue: string);
begin
  SetSubItem(AIndex, 0, AValue);
end;

function TCheckListBox.AddItem(const AText: string; AChecked: Boolean = False): Int32;
begin
  Result := AddRow(AText);
  if (Result >= 0) and AChecked then
    SetItemChecked(Result, True);
end;

procedure TCheckListBox.Clear;
begin
  inherited Clear();
end;

end.
