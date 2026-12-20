{
  Clean-Room Delphi 2010 Compatibility - ExtDlgs (TOpenPictureDialog, TSavePictureDialog)
}
unit ExtDlgs;

interface

uses
  gui.classes, gui.dialogs;

type
  TOpenPictureDialog = class (TOpenDialog)
  public
    constructor Create(AOwner: TComponent); override;
  end;

  TSavePictureDialog = class (TSaveDialog)
  public
    constructor Create(AOwner: TComponent); override;
  end;

implementation

const
  PIC_FILTER = 'Images (*.png;*.jpg;*.jpeg;*.bmp;*.ico;*.gif)|*.png;*.jpg;*.jpeg;*.bmp;*.ico;*.gif|' +
    'PNG (*.png)|*.png|JPEG (*.jpg;*.jpeg)|*.jpg;*.jpeg|Bitmap (*.bmp)|*.bmp|Icon (*.ico)|*.ico|All Files (*.*)|*.*';

constructor TOpenPictureDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Filter := PIC_FILTER;
  Title := 'Open Picture';
end;

constructor TSavePictureDialog.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Filter := PIC_FILTER;
  DefaultExt := 'png';
  Title := 'Save Picture';
end;

end.
