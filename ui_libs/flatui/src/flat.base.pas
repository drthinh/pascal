{
  FlatUI Base - Shared constants, delegate types, UI metrics, and TFlatEmbeddedEdit
  Cuts circular/horizontal coupling across flat.controls, flat.nav, flat.inputs, flat.lists, and flat.overlays.
}
unit flat.base;

interface

uses
  gui.win32,
  gui.classes,
  gui.controls,
  gui.stdctrls;

const
  FLAT_VK_RETURN = $0D;
  FLAT_VK_SPACE  = $20;
  FLAT_VK_PRIOR  = $21;
  FLAT_VK_NEXT   = $22;
  FLAT_VK_END    = $23;
  FLAT_VK_HOME   = $24;
  FLAT_VK_LEFT   = $25;
  FLAT_VK_UP     = $26;
  FLAT_VK_RIGHT  = $27;
  FLAT_VK_DOWN   = $28;

  FLAT_TWO_PI = 6.283185307179586;

  FLAT_WS_EX_TOOLWINDOW  = $00000080;
  FLAT_WS_EX_TOPMOST     = $00000008;
  FLAT_SW_SHOWNOACTIVATE = 4;

  FLAT_DEFAULT_RADIUS = 6;
  FLAT_PAD_XS         = 4;
  FLAT_PAD_SM         = 8;
  FLAT_PAD_MD         = 12;
  FLAT_ICON_SM        = 12.0;
  FLAT_ICON_MD        = 15.0;
  FLAT_BORDER_ALPHA   = 190;

type
  TFlatNavSelectEvent = procedure(Sender: TObject; AIndex: Int32;
    const ATitle: string) of object;

  { Shared native Win32 borderless single-line edit embedded inside FlatUI Direct2D boxes. }
  TFlatEmbeddedEdit = class(TEdit)
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    procedure HandleKeyDown(AVKey: UInt16); override;
    procedure DoTextChanged; virtual;
    procedure DoReturnKey; virtual;
  end;

implementation

procedure TFlatEmbeddedEdit.GetWindowParams(var AClassName: string;
  var AExStyle, AStyle: UInt32; var AParentHwnd: Pointer);
begin
  inherited GetWindowParams(AClassName, AExStyle, AStyle, AParentHwnd);
  AExStyle := 0;
end;

procedure TFlatEmbeddedEdit.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
begin
  inherited HandleCommand(ANotifyCode, ACmdId, ALParam);
  if ANotifyCode = EN_CHANGE then
    DoTextChanged();
end;

procedure TFlatEmbeddedEdit.HandleKeyDown(AVKey: UInt16);
begin
  inherited HandleKeyDown(AVKey);
  if AVKey = FLAT_VK_RETURN then
    DoReturnKey();
end;

procedure TFlatEmbeddedEdit.DoTextChanged;
begin
end;

procedure TFlatEmbeddedEdit.DoReturnKey;
begin
end;

end.
