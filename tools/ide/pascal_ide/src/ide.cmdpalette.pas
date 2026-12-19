{
  Command Palette (Ctrl+Shift+P): fuzzy-ish search over registered commands
  and execute the selected one. Foundation for keyboard-driven IDE navigation.
}
unit ide.cmdpalette;

interface

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.buttons,
  gui.forms,
  ide.i18n,
  ide.commands;

function ShowCommandPalette(AOwner: TWinControl; const AInitialFilter: string = ''): string;

implementation

function ShowCommandPalette(AOwner: TWinControl; const AInitialFilter: string = ''): string;
var
  Dlg: TForm;
  Edt: TEdit;
  Lst: TListBox;
  BtnOk, BtnCancel: TBitBtn;
  Lbl: TLabel;
  Cmds: TCommandArray;
  I: Int32;
  Vi: Boolean;
  SelId: string;
  L: TIdeLang;
begin
  Result := '';
  SelId := '';
  L := langVi; // fallback; caller may set via settings later
  Vi := (L = langVi);

  Dlg := TForm.Create(nil);
  try
    Dlg.BorderStyle := bsDialog;
    Dlg.Position := poMainFormCenter;
    Dlg.Width := 620;
    Dlg.Height := 420;
    if Vi then Dlg.Caption := 'Lệnh (Ctrl+Shift+P)' else Dlg.Caption := 'Command Palette';

    Lbl := TLabel.Create(Dlg);
    Lbl.Parent := Dlg;
    Lbl.SetBounds(16, 14, 200, 20);
    if Vi then Lbl.Caption := 'Tìm lệnh:' else Lbl.Caption := 'Find command:';

    Edt := TEdit.Create(Dlg);
    Edt.Parent := Dlg;
    Edt.SetBounds(16, 36, 580, 26);
    Edt.Text := AInitialFilter;

    Lst := TListBox.Create(Dlg);
    Lst.Parent := Dlg;
    Lst.SetBounds(16, 70, 580, 260);

    Cmds := CommandRegistry.Search('');
    for I := 0 to Length(Cmds) - 1 do
      Lst.Items.Add(Cmds[I].Category + ' | ' + Cmds[I].Name + '  [' + Cmds[I].Id + ']');

    BtnOk := TBitBtn.Create(Dlg);
    BtnOk.Parent := Dlg;
    BtnOk.Kind := bkOK;
    if Vi then BtnOk.Caption := 'Thực thi' else BtnOk.Caption := 'Execute';
    BtnOk.SetBounds(430, 344, 92, 30);

    BtnCancel := TBitBtn.Create(Dlg);
    BtnCancel.Parent := Dlg;
    BtnCancel.Kind := bkCancel;
    if Vi then BtnCancel.Caption := 'Hủy' else BtnCancel.Caption := 'Cancel';
    BtnCancel.SetBounds(530, 344, 80, 30);

    if Dlg.ShowModal() = mrOk then
    begin
      if Lst.ItemIndex >= 0 then
      begin
        { Parse id from ' [...]' at end of line }
        SelId := Lst.Items.Strings[Lst.ItemIndex];
        I := Pos('[', SelId);
        if I > 0 then
        begin
          SelId := Copy(SelId, I + 1, Length(SelId) - I - 1);
          { strip trailing ']' }
          if (Length(SelId) > 0) and (SelId[Length(SelId)] = ']') then
            SelId := Copy(SelId, 1, Length(SelId) - 1);
        end;
      end;
    end;

    Result := SelId;
  finally
    Dlg.Free();
  end;
end;

end.
