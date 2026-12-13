{
  FlatUI Controls — Direct2D / DirectWrite Office 2019 & Fluent UI Components
  Includes: TFlatIcon vector renderer, TFlatButton, TFlatSwitch, TFlatCard,
            TFlatBadge, TFlatProgressBar, TFlatRingProgress, TFlatSearchBox,
            TFlatSlider, TFlatExpander
}
unit flat.controls;

interface

uses
  SysUtils,
  Math,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.d2d,
  ui.theme,
  ui.animate;

type
  TFlatIcon = (
    fiNone, fiSave, fiOpen, fiNew, fiCut, fiCopy, fiPaste, fiUndo, fiRedo,
    fiBold, fiItalic, fiUnderline, fiAlignLeft, fiAlignCenter, fiAlignRight,
    fiChart, fiTable, fiSettings, fiTheme, fiExport, fiSearch, fiPlay,
    fiStop, fiCheck, fiClose, fiPlus, fiFolder, fiHome, fiInfo, fiWarning,
    fiLayout, fiDoc,
    fiRefresh, fiTrash, fiFilter, fiLock, fiUnlock, fiUser, fiUsers, fiCalendar,
    fiClock, fiBell, fiPrint, fiShare, fiPin, fiStar, fiMenu, fiUpload,
    fiDownload, fiZoomIn, fiZoomOut, fiChevronLeft, fiChevronRight, fiChevronUp,
    fiChevronDown, fiArrowLeft, fiArrowRight, fiEye, fiEyeOff, fiEdit, fiTag,
    fiLink, fiGlobe, fiMail
  );

  TFlatVariant = (
    fvPrimary,
    fvSecondary,
    fvOutline,
    fvGhost,
    fvSubtle,
    fvSuccess,
    fvWarning,
    fvDanger
  );

  TFlatButton = class(TD2DPaintBox)
  private
    FVariant: TFlatVariant;
    FIcon: TFlatIcon;
    FRadius: Int32;
    FHover: Boolean;
    FPressed: Boolean;
    procedure SetVariant(AValue: TFlatVariant);
    procedure SetIcon(AValue: TFlatIcon);
    procedure SetRadius(AValue: Int32);
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure HandleKeyDown(AVKey: UInt16); override;
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Variant: TFlatVariant read FVariant write SetVariant;
    property Icon: TFlatIcon read FIcon write SetIcon;
    property Radius: Int32 read FRadius write SetRadius;
  end;

  TFlatSwitch = class(TD2DPaintBox)
  private
    FChecked: Boolean;
    FHover: Boolean;
    FKnobPos: Float32;
    FTween: TUiTween;
    FOnChange: TNotifyEvent;
    procedure SetChecked(AValue: Boolean);
    procedure HandleTweenStep(AValue: Float32; ADone: Boolean);
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure HandleKeyDown(AVKey: UInt16); override;
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Toggle;
    property Checked: Boolean read FChecked write SetChecked;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TFlatCard = class(TPanel)
  private
    FCardD2D: TD2DCanvas;
    FTitle: string;
    FSubtitle: string;
    FRadius: Int32;
    FAccentColor: TColor;
    FShowAccentBar: Boolean;
    FShowShadow: Boolean;
    FPadding: Int32;
    procedure SetTitle(const AValue: string);
    procedure SetSubtitle(const AValue: string);
    procedure SetRadius(AValue: Int32);
    procedure SetAccentColor(AValue: TColor);
    procedure SetShowAccentBar(AValue: Boolean);
    procedure SetShowShadow(AValue: Boolean);
  protected
    procedure DoPaint; override;
    procedure DoResize; override;
    procedure HandleDestroy; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function HeaderHeight(): Int32;
    procedure Realign; override;
    property Title: string read FTitle write SetTitle;
    property Subtitle: string read FSubtitle write SetSubtitle;
    property Radius: Int32 read FRadius write SetRadius;
    property AccentColor: TColor read FAccentColor write SetAccentColor;
    property ShowAccentBar: Boolean read FShowAccentBar write SetShowAccentBar;
    property ShowShadow: Boolean read FShowShadow write SetShowShadow;
    property Padding: Int32 read FPadding write FPadding;
  end;

  TFlatBadge = class(TD2DPaintBox)
  private
    FVariant: TFlatVariant;
    FRadius: Int32;
    procedure SetVariant(AValue: TFlatVariant);
    procedure SetRadius(AValue: Int32);
  protected
    procedure DoPaint; override;
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Variant: TFlatVariant read FVariant write SetVariant;
    property Radius: Int32 read FRadius write SetRadius;
  end;

  TFlatProgressBar = class(TD2DPaintBox)
  private
    FMin: Int32;
    FMax: Int32;
    FPosition: Int32;
    FVariant: TFlatVariant;
    FRadius: Int32;
    FShowPercent: Boolean;
    procedure SetMin(AValue: Int32);
    procedure SetMax(AValue: Int32);
    procedure SetPosition(AValue: Int32);
    procedure SetVariant(AValue: TFlatVariant);
    procedure SetShowPercent(AValue: Boolean);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Min: Int32 read FMin write SetMin;
    property Max: Int32 read FMax write SetMax;
    property Position: Int32 read FPosition write SetPosition;
    property Variant: TFlatVariant read FVariant write SetVariant;
    property Radius: Int32 read FRadius write FRadius;
    property ShowPercent: Boolean read FShowPercent write SetShowPercent;
  end;

  TFlatRingProgress = class(TD2DPaintBox)
  private
    FPosition: Float32;
    FMax: Float32;
    FThickness: Float32;
    FAccentColor: TColor;
    FSubLabel: string;
    procedure SetPosition(AValue: Float32);
    procedure SetMax(AValue: Float32);
    procedure SetThickness(AValue: Float32);
    procedure SetAccentColor(AValue: TColor);
    procedure SetSubLabel(const AValue: string);
  protected
    procedure DoPaint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Position: Float32 read FPosition write SetPosition;
    property Max: Float32 read FMax write SetMax;
    property Thickness: Float32 read FThickness write SetThickness;
    property AccentColor: TColor read FAccentColor write SetAccentColor;
    property SubLabel: string read FSubLabel write SetSubLabel;
  end;

  TFlatSearchBox = class;

  TFlatInnerEdit = class(TEdit)
  private
    [Weak] FOwnerBox: TFlatSearchBox;
  protected
    procedure GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
      var AParentHwnd: Pointer); override;
    procedure HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64); override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor CreateWithOwner(AOwner: TComponent; ABox: TFlatSearchBox);
  end;

  TFlatSearchBox = class(TD2DPaintBox)
  private
    FEdit: TFlatInnerEdit;
    FPlaceholder: string;
    FHoverClear: Boolean;
    FOnChange: TNotifyEvent;
    FOnSearch: TNotifyEvent;
    function GetSearchText(): string;
    procedure SetSearchText(const AValue: string);
    procedure SetPlaceholder(const AValue: string);
  protected
    procedure DoPaint; override;
    procedure DoResize; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure FireChange;
    procedure FireSearch;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Realign; override;
    procedure Clear;
    property Text: string read GetSearchText write SetSearchText;
    property Placeholder: string read FPlaceholder write SetPlaceholder;
    property EditControl: TFlatInnerEdit read FEdit;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
    property OnSearch: TNotifyEvent read FOnSearch write FOnSearch;
  end;

  TFlatSlider = class(TD2DPaintBox)
  private
    FMin: Int32;
    FMax: Int32;
    FPosition: Int32;
    FHover: Boolean;
    FDragging: Boolean;
    FOnChange: TNotifyEvent;
    procedure SetMin(AValue: Int32);
    procedure SetMax(AValue: Int32);
    procedure SetPosition(AValue: Int32);
    procedure UpdateFromX(AX: Int32);
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseDown(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure HandleKeyDown(AVKey: UInt16); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Min: Int32 read FMin write SetMin;
    property Max: Int32 read FMax write SetMax;
    property Position: Int32 read FPosition write SetPosition;
    property OnChange: TNotifyEvent read FOnChange write FOnChange;
  end;

  TFlatExpander = class;

  TFlatExpanderHeader = class(TD2DPaintBox)
  private
    [Weak] FOwnerExp: TFlatExpander;
    FHover: Boolean;
  protected
    procedure DoPaint; override;
    procedure DoMouseMove(AX, AY: Int32); override;
    procedure DoMouseLeave; override;
    procedure DoMouseUp(AButton: TMouseButton; AX, AY: Int32); override;
  public
    constructor CreateWithOwner(AOwner: TComponent; AExp: TFlatExpander);
  end;

  TFlatExpander = class(TPanel)
  private
    FHeader: TFlatExpanderHeader;
    FBody: TPanel;
    FExpanded: Boolean;
    FHeaderHeight: Int32;
    FExpandedHeight: Int32;
    FOnToggle: TNotifyEvent;
    procedure SetExpanded(AValue: Boolean);
    procedure SetHeaderHeight(AValue: Int32);
    procedure SetExpandedHeight(AValue: Int32);
  protected
    procedure SetCaption(const AValue: string); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure Toggle;
    property Header: TFlatExpanderHeader read FHeader;
    property Body: TPanel read FBody;
    property Expanded: Boolean read FExpanded write SetExpanded;
    property HeaderHeight: Int32 read FHeaderHeight write SetHeaderHeight;
    property ExpandedHeight: Int32 read FExpandedHeight write SetExpandedHeight;
    property OnToggle: TNotifyEvent read FOnToggle write FOnToggle;
  end;

procedure DrawFlatIcon(D: TD2DCanvas; AIcon: TFlatIcon; X, Y, Size: Float32; const AColor: TD2DColor);
function FlatVariantAccent(AVar: TFlatVariant; const AT: TUiTheme): TColor;

implementation

const
  LOCAL_VK_RETURN = 13;
  LOCAL_TWO_PI    = 6.283185307179586;

function FlatVariantAccent(AVar: TFlatVariant; const AT: TUiTheme): TColor;
begin
  case AVar of
    fvSuccess: Result := AT.Success;
    fvWarning: Result := AT.Warning;
    fvDanger:  Result := AT.Danger;
  else
    Result := AT.Primary;
  end;
end;

procedure DrawFlatIcon(D: TD2DCanvas; AIcon: TFlatIcon; X, Y, Size: Float32; const AColor: TD2DColor);
var
  S, Sw, Cx, Cy: Float32;
  TriPts: array[0..2] of TD2DPoint;
begin
  if (D = nil) or (AIcon = fiNone) or (Size < 6.0) then Exit;
  S := Size;
  Sw := S * 0.095;
  if Sw < 1.25 then Sw := 1.25;
  Cx := X + S * 0.5;
  Cy := Y + S * 0.5;

  case AIcon of
    fiSave:
      begin
        D.DrawRoundRect(X + S * 0.14, Y + S * 0.14, X + S * 0.86, Y + S * 0.86, S * 0.1, S * 0.1, AColor, Sw);
        D.DrawRect(X + S * 0.30, Y + S * 0.14, X + S * 0.68, Y + S * 0.42, AColor, Sw);
        D.FillRect(X + S * 0.28, Y + S * 0.56, X + S * 0.72, Y + S * 0.84, AColor);
      end;
    fiOpen, fiFolder:
      begin
        D.DrawRoundRect(X + S * 0.10, Y + S * 0.28, X + S * 0.90, Y + S * 0.84, S * 0.08, S * 0.08, AColor, Sw);
        D.DrawLine(X + S * 0.12, Y + S * 0.28, X + S * 0.22, Y + S * 0.16, AColor, Sw);
        D.DrawLine(X + S * 0.22, Y + S * 0.16, X + S * 0.46, Y + S * 0.16, AColor, Sw);
        D.DrawLine(X + S * 0.46, Y + S * 0.16, X + S * 0.54, Y + S * 0.28, AColor, Sw);
      end;
    fiNew, fiDoc:
      begin
        D.DrawRoundRect(X + S * 0.20, Y + S * 0.12, X + S * 0.80, Y + S * 0.88, S * 0.06, S * 0.06, AColor, Sw);
        D.DrawLine(X + S * 0.32, Y + S * 0.38, X + S * 0.68, Y + S * 0.38, AColor, Sw);
        D.DrawLine(X + S * 0.32, Y + S * 0.54, X + S * 0.68, Y + S * 0.54, AColor, Sw);
        D.DrawLine(X + S * 0.32, Y + S * 0.70, X + S * 0.56, Y + S * 0.70, AColor, Sw);
      end;
    fiCut:
      begin
        D.DrawEllipse(X + S * 0.28, Y + S * 0.72, S * 0.13, S * 0.13, AColor, Sw);
        D.DrawEllipse(X + S * 0.72, Y + S * 0.72, S * 0.13, S * 0.13, AColor, Sw);
        D.DrawLine(X + S * 0.34, Y + S * 0.60, X + S * 0.74, Y + S * 0.18, AColor, Sw);
        D.DrawLine(X + S * 0.66, Y + S * 0.60, X + S * 0.26, Y + S * 0.18, AColor, Sw);
      end;
    fiCopy:
      begin
        D.DrawRoundRect(X + S * 0.18, Y + S * 0.14, X + S * 0.64, Y + S * 0.68, S * 0.06, S * 0.06, AColor, Sw);
        D.DrawRoundRect(X + S * 0.36, Y + S * 0.32, X + S * 0.82, Y + S * 0.86, S * 0.06, S * 0.06, AColor, Sw);
      end;
    fiPaste:
      begin
        D.DrawRoundRect(X + S * 0.20, Y + S * 0.20, X + S * 0.80, Y + S * 0.88, S * 0.08, S * 0.08, AColor, Sw);
        D.FillRoundRect(X + S * 0.34, Y + S * 0.12, X + S * 0.66, Y + S * 0.26, S * 0.05, S * 0.05, AColor);
        D.DrawLine(X + S * 0.34, Y + S * 0.48, X + S * 0.66, Y + S * 0.48, AColor, Sw);
        D.DrawLine(X + S * 0.34, Y + S * 0.66, X + S * 0.66, Y + S * 0.66, AColor, Sw);
      end;
    fiUndo:
      begin
        D.DrawLine(X + S * 0.22, Y + S * 0.40, X + S * 0.78, Y + S * 0.40, AColor, Sw);
        D.DrawLine(X + S * 0.22, Y + S * 0.40, X + S * 0.40, Y + S * 0.22, AColor, Sw);
        D.DrawLine(X + S * 0.22, Y + S * 0.40, X + S * 0.40, Y + S * 0.58, AColor, Sw);
        D.DrawLine(X + S * 0.78, Y + S * 0.40, X + S * 0.78, Y + S * 0.74, AColor, Sw);
        D.DrawLine(X + S * 0.42, Y + S * 0.74, X + S * 0.78, Y + S * 0.74, AColor, Sw);
      end;
    fiRedo:
      begin
        D.DrawLine(X + S * 0.78, Y + S * 0.40, X + S * 0.22, Y + S * 0.40, AColor, Sw);
        D.DrawLine(X + S * 0.78, Y + S * 0.40, X + S * 0.60, Y + S * 0.22, AColor, Sw);
        D.DrawLine(X + S * 0.78, Y + S * 0.40, X + S * 0.60, Y + S * 0.58, AColor, Sw);
        D.DrawLine(X + S * 0.22, Y + S * 0.40, X + S * 0.22, Y + S * 0.74, AColor, Sw);
        D.DrawLine(X + S * 0.22, Y + S * 0.74, X + S * 0.58, Y + S * 0.74, AColor, Sw);
      end;
    fiBold:
      D.DrawText('B', X, Y, X + S, Y + S, AColor, 'Segoe UI', S * 0.72, True, False, dtaCenter, dvaMiddle, False);
    fiItalic:
      D.DrawText('I', X, Y, X + S, Y + S, AColor, 'Georgia', S * 0.72, True, True, dtaCenter, dvaMiddle, False);
    fiUnderline:
      begin
        D.DrawText('U', X, Y - S * 0.06, X + S, Y + S * 0.90, AColor, 'Segoe UI', S * 0.66, True, False, dtaCenter, dvaMiddle, False);
        D.DrawLine(X + S * 0.24, Y + S * 0.84, X + S * 0.76, Y + S * 0.84, AColor, Sw);
      end;
    fiAlignLeft:
      begin
        D.DrawLine(X + S * 0.14, Y + S * 0.24, X + S * 0.86, Y + S * 0.24, AColor, Sw);
        D.DrawLine(X + S * 0.14, Y + S * 0.44, X + S * 0.64, Y + S * 0.44, AColor, Sw);
        D.DrawLine(X + S * 0.14, Y + S * 0.64, X + S * 0.82, Y + S * 0.64, AColor, Sw);
        D.DrawLine(X + S * 0.14, Y + S * 0.82, X + S * 0.54, Y + S * 0.82, AColor, Sw);
      end;
    fiAlignCenter:
      begin
        D.DrawLine(X + S * 0.14, Y + S * 0.24, X + S * 0.86, Y + S * 0.24, AColor, Sw);
        D.DrawLine(X + S * 0.26, Y + S * 0.44, X + S * 0.74, Y + S * 0.44, AColor, Sw);
        D.DrawLine(X + S * 0.18, Y + S * 0.64, X + S * 0.82, Y + S * 0.64, AColor, Sw);
        D.DrawLine(X + S * 0.30, Y + S * 0.82, X + S * 0.70, Y + S * 0.82, AColor, Sw);
      end;
    fiAlignRight:
      begin
        D.DrawLine(X + S * 0.14, Y + S * 0.24, X + S * 0.86, Y + S * 0.24, AColor, Sw);
        D.DrawLine(X + S * 0.36, Y + S * 0.44, X + S * 0.86, Y + S * 0.44, AColor, Sw);
        D.DrawLine(X + S * 0.18, Y + S * 0.64, X + S * 0.86, Y + S * 0.64, AColor, Sw);
        D.DrawLine(X + S * 0.44, Y + S * 0.82, X + S * 0.86, Y + S * 0.82, AColor, Sw);
      end;
    fiChart:
      begin
        D.FillRect(X + S * 0.16, Y + S * 0.52, X + S * 0.34, Y + S * 0.86, AColor);
        D.FillRect(X + S * 0.41, Y + S * 0.24, X + S * 0.59, Y + S * 0.86, AColor);
        D.FillRect(X + S * 0.66, Y + S * 0.38, X + S * 0.84, Y + S * 0.86, AColor);
      end;
    fiTable, fiLayout:
      begin
        D.DrawRoundRect(X + S * 0.14, Y + S * 0.16, X + S * 0.86, Y + S * 0.84, S * 0.06, S * 0.06, AColor, Sw);
        D.DrawLine(X + S * 0.14, Y + S * 0.42, X + S * 0.86, Y + S * 0.42, AColor, Sw);
        D.DrawLine(X + S * 0.46, Y + S * 0.16, X + S * 0.46, Y + S * 0.84, AColor, Sw);
      end;
    fiSettings:
      begin
        D.DrawEllipse(Cx, Cy, S * 0.28, S * 0.28, AColor, Sw * 1.1);
        D.DrawEllipse(Cx, Cy, S * 0.10, S * 0.10, AColor, Sw);
        D.DrawLine(Cx, Y + S * 0.08, Cx, Y + S * 0.22, AColor, Sw);
        D.DrawLine(Cx, Y + S * 0.78, Cx, Y + S * 0.92, AColor, Sw);
        D.DrawLine(X + S * 0.08, Cy, X + S * 0.22, Cy, AColor, Sw);
        D.DrawLine(X + S * 0.78, Cy, X + S * 0.92, Cy, AColor, Sw);
      end;
    fiTheme:
      begin
        D.DrawEllipse(Cx, Cy, S * 0.34, S * 0.34, AColor, Sw);
        D.FillEllipse(Cx - S * 0.12, Cy - S * 0.10, S * 0.07, S * 0.07, AColor);
        D.FillEllipse(Cx + S * 0.12, Cy - S * 0.10, S * 0.07, S * 0.07, AColor);
        D.FillEllipse(Cx, Cy + S * 0.14, S * 0.08, S * 0.08, AColor);
      end;
    fiExport:
      begin
        D.DrawLine(Cx, Y + S * 0.16, Cx, Y + S * 0.68, AColor, Sw);
        D.DrawLine(Cx, Y + S * 0.16, X + S * 0.30, Y + S * 0.36, AColor, Sw);
        D.DrawLine(Cx, Y + S * 0.16, X + S * 0.70, Y + S * 0.36, AColor, Sw);
        D.DrawLine(X + S * 0.20, Y + S * 0.84, X + S * 0.80, Y + S * 0.84, AColor, Sw);
      end;
    fiSearch:
      begin
        D.DrawEllipse(X + S * 0.42, Y + S * 0.42, S * 0.24, S * 0.24, AColor, Sw);
        D.DrawLine(X + S * 0.60, Y + S * 0.60, X + S * 0.84, Y + S * 0.84, AColor, Sw * 1.2);
      end;
    fiPlay:
      begin
        TriPts[0] := D2DPt(X + S * 0.28, Y + S * 0.18);
        TriPts[1] := D2DPt(X + S * 0.82, Cy);
        TriPts[2] := D2DPt(X + S * 0.28, Y + S * 0.82);
        D.FillPolygon(TriPts, AColor);
      end;
    fiStop:
      D.FillRoundRect(X + S * 0.24, Y + S * 0.24, X + S * 0.76, Y + S * 0.76, S * 0.06, S * 0.06, AColor);
    fiCheck:
      begin
        D.DrawLine(X + S * 0.20, Y + S * 0.52, X + S * 0.42, Y + S * 0.74, AColor, Sw * 1.2);
        D.DrawLine(X + S * 0.42, Y + S * 0.74, X + S * 0.82, Y + S * 0.28, AColor, Sw * 1.2);
      end;
    fiClose:
      begin
        D.DrawLine(X + S * 0.24, Y + S * 0.24, X + S * 0.76, Y + S * 0.76, AColor, Sw);
        D.DrawLine(X + S * 0.76, Y + S * 0.24, X + S * 0.24, Y + S * 0.76, AColor, Sw);
      end;
    fiPlus:
      begin
        D.DrawLine(Cx, Y + S * 0.20, Cx, Y + S * 0.80, AColor, Sw * 1.15);
        D.DrawLine(X + S * 0.20, Cy, X + S * 0.80, Cy, AColor, Sw * 1.15);
      end;
    fiHome:
      begin
        D.DrawLine(X + S * 0.14, Y + S * 0.48, Cx, Y + S * 0.16, AColor, Sw);
        D.DrawLine(Cx, Y + S * 0.16, X + S * 0.86, Y + S * 0.48, AColor, Sw);
        D.DrawRect(X + S * 0.24, Y + S * 0.48, X + S * 0.76, Y + S * 0.86, AColor, Sw);
      end;
    fiInfo:
      begin
        D.DrawEllipse(Cx, Cy, S * 0.36, S * 0.36, AColor, Sw);
        D.DrawLine(Cx, Y + S * 0.44, Cx, Y + S * 0.74, AColor, Sw * 1.1);
        D.FillEllipse(Cx, Y + S * 0.30, S * 0.06, S * 0.06, AColor);
      end;
    fiWarning:
      begin
        TriPts[0] := D2DPt(Cx, Y + S * 0.16);
        TriPts[1] := D2DPt(X + S * 0.86, Y + S * 0.82);
        TriPts[2] := D2DPt(X + S * 0.14, Y + S * 0.82);
        D.DrawPolyline(TriPts, AColor, Sw);
        D.DrawLine(X + S * 0.14, Y + S * 0.82, Cx, Y + S * 0.16, AColor, Sw);
        D.DrawLine(Cx, Y + S * 0.42, Cx, Y + S * 0.62, AColor, Sw);
      end;
    fiRefresh:
      begin
        D.DrawEllipse(Cx, Cy, S * 0.30, S * 0.30, AColor, Sw);
        D.DrawLine(X + S * 0.64, Y + S * 0.16, X + S * 0.82, Y + S * 0.30, AColor, Sw);
        D.DrawLine(X + S * 0.82, Y + S * 0.30, X + S * 0.64, Y + S * 0.40, AColor, Sw);
      end;
    fiTrash:
      begin
        D.DrawLine(X + S * 0.22, Y + S * 0.28, X + S * 0.78, Y + S * 0.28, AColor, Sw);
        D.DrawRect(X + S * 0.38, Y + S * 0.16, X + S * 0.62, Y + S * 0.28, AColor, Sw);
        D.DrawRect(X + S * 0.28, Y + S * 0.28, X + S * 0.72, Y + S * 0.84, AColor, Sw);
        D.DrawLine(Cx - S * 0.08, Y + S * 0.42, Cx - S * 0.08, Y + S * 0.72, AColor, Sw);
        D.DrawLine(Cx + S * 0.08, Y + S * 0.42, Cx + S * 0.08, Y + S * 0.72, AColor, Sw);
      end;
    fiFilter:
      begin
        D.DrawLine(X + S * 0.16, Y + S * 0.22, X + S * 0.84, Y + S * 0.22, AColor, Sw);
        D.DrawLine(X + S * 0.16, Y + S * 0.22, X + S * 0.42, Y + S * 0.54, AColor, Sw);
        D.DrawLine(X + S * 0.84, Y + S * 0.22, X + S * 0.58, Y + S * 0.54, AColor, Sw);
        D.DrawRect(X + S * 0.42, Y + S * 0.54, X + S * 0.58, Y + S * 0.84, AColor, Sw);
      end;
    fiLock, fiUnlock:
      begin
        D.DrawRoundRect(X + S * 0.24, Y + S * 0.44, X + S * 0.76, Y + S * 0.84, 2.0, 2.0, AColor, Sw);
        if AIcon = fiLock then
          D.DrawRect(X + S * 0.34, Y + S * 0.18, X + S * 0.66, Y + S * 0.44, AColor, Sw)
        else
        begin
          D.DrawLine(X + S * 0.34, Y + S * 0.44, X + S * 0.34, Y + S * 0.20, AColor, Sw);
          D.DrawLine(X + S * 0.34, Y + S * 0.20, X + S * 0.64, Y + S * 0.20, AColor, Sw);
        end;
      end;
    fiUser, fiUsers:
      begin
        D.DrawEllipse(Cx, Y + S * 0.32, S * 0.16, S * 0.16, AColor, Sw);
        D.DrawRoundRect(X + S * 0.22, Y + S * 0.56, X + S * 0.78, Y + S * 0.84, 4.0, 4.0, AColor, Sw);
        if AIcon = fiUsers then
          D.DrawEllipse(X + S * 0.76, Y + S * 0.36, S * 0.11, S * 0.11, AColor, Sw);
      end;
    fiCalendar:
      begin
        D.DrawRoundRect(X + S * 0.16, Y + S * 0.22, X + S * 0.84, Y + S * 0.84, 2.0, 2.0, AColor, Sw);
        D.DrawLine(X + S * 0.16, Y + S * 0.40, X + S * 0.84, Y + S * 0.40, AColor, Sw);
        D.DrawLine(X + S * 0.34, Y + S * 0.14, X + S * 0.34, Y + S * 0.26, AColor, Sw);
        D.DrawLine(X + S * 0.66, Y + S * 0.14, X + S * 0.66, Y + S * 0.26, AColor, Sw);
      end;
    fiClock:
      begin
        D.DrawEllipse(Cx, Cy, S * 0.34, S * 0.34, AColor, Sw);
        D.DrawLine(Cx, Cy, Cx, Y + S * 0.28, AColor, Sw);
        D.DrawLine(Cx, Cy, X + S * 0.68, Cy + S * 0.08, AColor, Sw);
      end;
    fiBell:
      begin
        D.DrawRoundRect(X + S * 0.26, Y + S * 0.20, X + S * 0.74, Y + S * 0.68, 6.0, 6.0, AColor, Sw);
        D.DrawLine(X + S * 0.18, Y + S * 0.70, X + S * 0.82, Y + S * 0.70, AColor, Sw);
        D.FillEllipse(Cx, Y + S * 0.80, S * 0.08, S * 0.08, AColor);
      end;
    fiPrint:
      begin
        D.DrawRect(X + S * 0.28, Y + S * 0.16, X + S * 0.72, Y + S * 0.34, AColor, Sw);
        D.DrawRect(X + S * 0.16, Y + S * 0.34, X + S * 0.84, Y + S * 0.68, AColor, Sw);
        D.DrawRect(X + S * 0.30, Y + S * 0.56, X + S * 0.70, Y + S * 0.84, AColor, Sw);
      end;
    fiShare:
      begin
        D.FillEllipse(X + S * 0.24, Cy, S * 0.09, S * 0.09, AColor);
        D.FillEllipse(X + S * 0.74, Y + S * 0.24, S * 0.09, S * 0.09, AColor);
        D.FillEllipse(X + S * 0.74, Y + S * 0.76, S * 0.09, S * 0.09, AColor);
        D.DrawLine(X + S * 0.24, Cy, X + S * 0.74, Y + S * 0.24, AColor, Sw);
        D.DrawLine(X + S * 0.24, Cy, X + S * 0.74, Y + S * 0.76, AColor, Sw);
      end;
    fiPin:
      begin
        D.DrawRect(X + S * 0.32, Y + S * 0.18, X + S * 0.68, Y + S * 0.50, AColor, Sw);
        D.DrawLine(X + S * 0.22, Y + S * 0.52, X + S * 0.78, Y + S * 0.52, AColor, Sw);
        D.DrawLine(Cx, Y + S * 0.52, Cx, Y + S * 0.86, AColor, Sw);
      end;
    fiStar:
      begin
        D.DrawLine(Cx, Y + S * 0.16, X + S * 0.30, Y + S * 0.82, AColor, Sw);
        D.DrawLine(Cx, Y + S * 0.16, X + S * 0.70, Y + S * 0.82, AColor, Sw);
        D.DrawLine(X + S * 0.16, Y + S * 0.42, X + S * 0.84, Y + S * 0.42, AColor, Sw);
      end;
    fiMenu:
      begin
        D.DrawLine(X + S * 0.18, Y + S * 0.28, X + S * 0.82, Y + S * 0.28, AColor, Sw * 1.15);
        D.DrawLine(X + S * 0.18, Cy, X + S * 0.82, Cy, AColor, Sw * 1.15);
        D.DrawLine(X + S * 0.18, Y + S * 0.72, X + S * 0.82, Y + S * 0.72, AColor, Sw * 1.15);
      end;
    fiUpload, fiDownload:
      begin
        D.DrawLine(Cx, Y + S * 0.20, Cx, Y + S * 0.70, AColor, Sw);
        if AIcon = fiUpload then
        begin
          D.DrawLine(X + S * 0.30, Y + S * 0.38, Cx, Y + S * 0.20, AColor, Sw);
          D.DrawLine(Cx, Y + S * 0.20, X + S * 0.70, Y + S * 0.38, AColor, Sw);
        end
        else
        begin
          D.DrawLine(X + S * 0.30, Y + S * 0.52, Cx, Y + S * 0.70, AColor, Sw);
          D.DrawLine(Cx, Y + S * 0.70, X + S * 0.70, Y + S * 0.52, AColor, Sw);
        end;
        D.DrawLine(X + S * 0.20, Y + S * 0.82, X + S * 0.80, Y + S * 0.82, AColor, Sw);
      end;
    fiZoomIn, fiZoomOut:
      begin
        D.DrawEllipse(X + S * 0.42, Y + S * 0.42, S * 0.24, S * 0.24, AColor, Sw);
        D.DrawLine(X + S * 0.60, Y + S * 0.60, X + S * 0.84, Y + S * 0.84, AColor, Sw * 1.2);
        D.DrawLine(X + S * 0.30, Y + S * 0.42, X + S * 0.54, Y + S * 0.42, AColor, Sw);
        if AIcon = fiZoomIn then
          D.DrawLine(X + S * 0.42, Y + S * 0.30, X + S * 0.42, Y + S * 0.54, AColor, Sw);
      end;
    fiChevronLeft:
      begin
        D.DrawLine(X + S * 0.62, Y + S * 0.22, X + S * 0.34, Cy, AColor, Sw * 1.15);
        D.DrawLine(X + S * 0.34, Cy, X + S * 0.62, Y + S * 0.78, AColor, Sw * 1.15);
      end;
    fiChevronRight:
      begin
        D.DrawLine(X + S * 0.38, Y + S * 0.22, X + S * 0.66, Cy, AColor, Sw * 1.15);
        D.DrawLine(X + S * 0.66, Cy, X + S * 0.38, Y + S * 0.78, AColor, Sw * 1.15);
      end;
    fiChevronUp:
      begin
        D.DrawLine(X + S * 0.22, Y + S * 0.62, Cx, Y + S * 0.34, AColor, Sw * 1.15);
        D.DrawLine(Cx, Y + S * 0.34, X + S * 0.78, Y + S * 0.62, AColor, Sw * 1.15);
      end;
    fiChevronDown:
      begin
        D.DrawLine(X + S * 0.22, Y + S * 0.38, Cx, Y + S * 0.66, AColor, Sw * 1.15);
        D.DrawLine(Cx, Y + S * 0.66, X + S * 0.78, Y + S * 0.38, AColor, Sw * 1.15);
      end;
    fiArrowLeft:
      begin
        D.DrawLine(X + S * 0.20, Cy, X + S * 0.80, Cy, AColor, Sw);
        D.DrawLine(X + S * 0.42, Y + S * 0.28, X + S * 0.20, Cy, AColor, Sw);
        D.DrawLine(X + S * 0.20, Cy, X + S * 0.42, Y + S * 0.72, AColor, Sw);
      end;
    fiArrowRight:
      begin
        D.DrawLine(X + S * 0.20, Cy, X + S * 0.80, Cy, AColor, Sw);
        D.DrawLine(X + S * 0.58, Y + S * 0.28, X + S * 0.80, Cy, AColor, Sw);
        D.DrawLine(X + S * 0.80, Cy, X + S * 0.58, Y + S * 0.72, AColor, Sw);
      end;
    fiEye, fiEyeOff:
      begin
        D.DrawEllipse(Cx, Cy, S * 0.36, S * 0.20, AColor, Sw);
        D.FillEllipse(Cx, Cy, S * 0.10, S * 0.10, AColor);
        if AIcon = fiEyeOff then
          D.DrawLine(X + S * 0.20, Y + S * 0.78, X + S * 0.80, Y + S * 0.22, AColor, Sw * 1.15);
      end;
    fiEdit:
      begin
        D.DrawLine(X + S * 0.20, Y + S * 0.80, X + S * 0.72, Y + S * 0.20, AColor, Sw * 1.2);
        D.DrawLine(X + S * 0.20, Y + S * 0.80, X + S * 0.36, Y + S * 0.76, AColor, Sw);
        D.DrawLine(X + S * 0.64, Y + S * 0.28, X + S * 0.80, Y + S * 0.40, AColor, Sw);
      end;
    fiTag:
      begin
        D.DrawRoundRect(X + S * 0.18, Y + S * 0.26, X + S * 0.82, Y + S * 0.74, 4.0, 4.0, AColor, Sw);
        D.FillEllipse(X + S * 0.34, Cy, S * 0.06, S * 0.06, AColor);
      end;
    fiLink:
      begin
        D.DrawRoundRect(X + S * 0.16, Y + S * 0.36, X + S * 0.54, Y + S * 0.64, 4.0, 4.0, AColor, Sw);
        D.DrawRoundRect(X + S * 0.46, Y + S * 0.36, X + S * 0.84, Y + S * 0.64, 4.0, 4.0, AColor, Sw);
      end;
    fiGlobe:
      begin
        D.DrawEllipse(Cx, Cy, S * 0.34, S * 0.34, AColor, Sw);
        D.DrawLine(X + S * 0.16, Cy, X + S * 0.84, Cy, AColor, Sw * 0.85);
        D.DrawLine(Cx, Y + S * 0.16, Cx, Y + S * 0.84, AColor, Sw * 0.85);
      end;
    fiMail:
      begin
        D.DrawRect(X + S * 0.14, Y + S * 0.24, X + S * 0.86, Y + S * 0.76, AColor, Sw);
        D.DrawLine(X + S * 0.14, Y + S * 0.26, Cx, Y + S * 0.54, AColor, Sw);
        D.DrawLine(Cx, Y + S * 0.54, X + S * 0.86, Y + S * 0.26, AColor, Sw);
      end;
  end;
end;

{ TFlatButton }

constructor TFlatButton.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 124;
  Height := 34;
  Cursor := crHandPoint;
  FVariant := fvPrimary;
  FIcon := fiNone;
  FRadius := 4;
  FHover := False;
  FPressed := False;
  TabStop := True;
  AccessibleRole := arButton;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatButton.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatButton.SetVariant(AValue: TFlatVariant);
begin
  if FVariant <> AValue then begin FVariant := AValue; Invalidate(); end;
end;

procedure TFlatButton.SetIcon(AValue: TFlatIcon);
begin
  if FIcon <> AValue then begin FIcon := AValue; Invalidate(); end;
end;

procedure TFlatButton.SetRadius(AValue: Int32);
begin
  if AValue < 0 then AValue := 0;
  if FRadius <> AValue then begin FRadius := AValue; Invalidate(); end;
end;

procedure TFlatButton.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  Invalidate();
end;

procedure TFlatButton.DoMouseMove(AX, AY: Int32);
begin
  inherited DoMouseMove(AX, AY);
  if not FHover then begin FHover := True; Invalidate(); end;
end;

procedure TFlatButton.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then begin SetFocus(); FPressed := True; Invalidate(); end;
end;

procedure TFlatButton.HandleKeyDown(AVKey: UInt16);
begin
  if ((AVKey = 13) or (AVKey = 32)) and Enabled then Click();
  inherited HandleKeyDown(AVKey);
end;

procedure TFlatButton.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
var
  Inside: Boolean;
begin
  inherited DoMouseUp(AButton, AX, AY);
  Inside := (AX >= 0) and (AX < ClientWidth) and (AY >= 0) and (AY < ClientHeight);
  if AButton = mbLeft then
  begin
    FPressed := False;
    Invalidate();
    if Inside and Enabled then Click();
  end;
end;

procedure TFlatButton.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHover or FPressed then
  begin
    FHover := False;
    FPressed := False;
    Invalidate();
  end;
end;

procedure TFlatButton.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Rad, Pad, TextLeft, IconSz, Tw, ThTxt, TotalW, StartX: Float32;
  OuterBg, FillClr, BorderClr, TextClr: TColor;
  BoldTxt: Boolean;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.Primary;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 16.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 16.0 then H := Float32(PH);
    Pad := 1.0;
    Rad := Float32(FRadius);
    if Rad > H * 0.5 then Rad := H * 0.5;

    FillClr := Th.Primary;
    BorderClr := Th.Primary;
    TextClr := Th.TextOnAccent;
    BoldTxt := (FVariant = fvPrimary);

    case FVariant of
      fvSecondary:
        begin
          FillClr := Th.Surface;
          BorderClr := Th.Border;
          TextClr := Th.TextPrimary;
          if FPressed then FillClr := Th.SurfaceHover
          else if FHover then FillClr := Th.SurfaceAlt;
        end;
      fvOutline:
        begin
          FillClr := OuterBg;
          BorderClr := Th.Primary;
          TextClr := Th.Primary;
          if FPressed then FillClr := UiBlendColor(OuterBg, Th.Primary, 0.18)
          else if FHover then FillClr := Th.AccentSubtle;
        end;
      fvGhost:
        begin
          FillClr := OuterBg;
          BorderClr := OuterBg;
          TextClr := Th.TextPrimary;
          if FPressed then begin FillClr := Th.SurfaceAlt; BorderClr := Th.Border; end
          else if FHover then begin FillClr := Th.SurfaceHover; BorderClr := Th.SurfaceHover; end;
        end;
      fvSubtle:
        begin
          FillClr := Th.AccentSubtle;
          BorderClr := UiBlendColor(Th.AccentSubtle, Th.Primary, 0.25);
          TextClr := Th.Primary;
          if FPressed then FillClr := UiBlendColor(Th.Surface, Th.Primary, 0.26)
          else if FHover then FillClr := UiBlendColor(Th.Surface, Th.Primary, 0.20);
        end;
    else
      begin
        FillClr := FlatVariantAccent(FVariant, Th);
        if FPressed then FillClr := UiDarkenColor(FillClr, 0.20)
        else if FHover then FillClr := UiLightenColor(FillClr, 0.10);
        BorderClr := UiDarkenColor(FillClr, 0.08);
        TextClr := Th.TextOnAccent;
      end;
    end;

    if not Enabled then
    begin
      FillClr := Th.SurfaceAlt;
      BorderClr := Th.Border;
      TextClr := Th.TextSecondary;
    end;

    if (FVariant in [fvPrimary, fvSecondary, fvSuccess, fvWarning, fvDanger]) and (Th.ShadowAlpha > 0) and (not FPressed) then
      D.FillRoundRect(Pad + 0.5, Pad + 1.5, W - Pad + 0.5, H - Pad + 1.5, Rad, Rad,
        D2DRGBA(0, 0, 0, Th.ShadowAlpha div 2));

    D.FillRoundRect(Pad, Pad, W - Pad, H - Pad, Rad, Rad, UiColorToD2D(FillClr, 255));
    D.DrawRoundRect(Pad + 0.5, Pad + 0.5, W - Pad - 0.5, H - Pad - 0.5, Rad, Rad,
      UiColorToD2D(BorderClr, 255), 1.0);

    if FIcon <> fiNone then
    begin
      IconSz := 16.0;
      if Caption = '' then
        DrawFlatIcon(D, FIcon, (W - IconSz) * 0.5, (H - IconSz) * 0.5, IconSz, UiColorToD2D(TextClr, 255))
      else
      begin
        if not D.MeasureText(Caption, W - 28.0, H, Tw, ThTxt, Th.FontName, Float32(Th.FontSize), BoldTxt, False, False) then
          Tw := 60.0;
        TotalW := IconSz + 6.0 + Tw;
        StartX := (W - TotalW) * 0.5;
        if StartX < 8.0 then StartX := 8.0;
        DrawFlatIcon(D, FIcon, StartX, (H - IconSz) * 0.5, IconSz, UiColorToD2D(TextClr, 255));
        TextLeft := StartX + IconSz + 6.0;
        D.DrawText(Caption, TextLeft, 0.0, W - 6.0, H, UiColorToD2D(TextClr, 255),
          Th.FontName, Float32(Th.FontSize), BoldTxt, False, dtaLeft, dvaMiddle, False);
      end;
    end
    else
      D.DrawText(Caption, 8.0, 0.0, W - 8.0, H, UiColorToD2D(TextClr, 255),
        Th.FontName, Float32(Th.FontSize), BoldTxt, False, dtaCenter, dvaMiddle, False);
    if Focused then
    begin
      if FVariant in [fvOutline, fvGhost, fvSubtle] then
        D.DrawRoundRect(Pad + 2.0, Pad + 2.0, W - Pad - 2.0, H - Pad - 2.0, Rad, Rad,
          UiColorToD2D(Th.Primary, 230), 1.5)
      else
        D.DrawRoundRect(Pad + 2.5, Pad + 2.5, W - Pad - 2.5, H - Pad - 2.5, Rad, Rad,
          UiColorToD2D(clWhite, 220), 1.4);
    end;
  finally
    D.EndPaint();
  end;
end;

{ TFlatSwitch }

constructor TFlatSwitch.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 150;
  Height := 28;
  Cursor := crHandPoint;
  FChecked := False;
  FHover := False;
  FKnobPos := 0.0;
  TabStop := True;
  AccessibleRole := arCheckBox;
  FTween := TUiTween.Create(Self);
  FTween.DurationMs := 140;
  FTween.Easing := ekEaseOutCubic;
  FTween.OnStep := @Self.HandleTweenStep;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatSwitch.Destroy;
begin
  FOnChange := nil;
  if FTween <> nil then
  begin
    FTween.Stop();
    FTween.OnStep := nil;
  end;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatSwitch.HandleTweenStep(AValue: Float32; ADone: Boolean);
begin
  FKnobPos := AValue;
  Invalidate();
end;

procedure TFlatSwitch.SetChecked(AValue: Boolean);
var
  Ev: TNotifyEvent;
begin
  if FChecked <> AValue then
  begin
    FChecked := AValue;
    if Handle <> nil then
    begin
      FTween.Stop();
      FTween.StartVal := FKnobPos;
      if FChecked then FTween.EndVal := 1.0 else FTween.EndVal := 0.0;
      FTween.Start();
    end
    else
    begin
      if FChecked then FKnobPos := 1.0 else FKnobPos := 0.0;
      Invalidate();
    end;
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TFlatSwitch.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then SetFocus();
end;

procedure TFlatSwitch.HandleKeyDown(AVKey: UInt16);
begin
  if ((AVKey = 13) or (AVKey = 32)) and Enabled then begin Toggle(); Click(); end;
  inherited HandleKeyDown(AVKey);
end;

procedure TFlatSwitch.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  Invalidate();
end;

procedure TFlatSwitch.Toggle;
begin
  Checked := not FChecked;
end;

procedure TFlatSwitch.DoMouseMove(AX, AY: Int32);
begin
  inherited DoMouseMove(AX, AY);
  if not FHover then begin FHover := True; Invalidate(); end;
end;

procedure TFlatSwitch.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and Enabled and
     (AX >= 0) and (AX < ClientWidth) and (AY >= 0) and (AY < ClientHeight) then
  begin
    Toggle();
    Click();
  end;
end;

procedure TFlatSwitch.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHover then
  begin
    FHover := False;
    Invalidate();
  end;
end;

procedure TFlatSwitch.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, TrackW, TrackH, TrackY, KnobR, KnobCx, KnobCy: Float32;
  OuterBg, TrackClr, BorderClr, KnobClr: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := OuterBg;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 16.0 then H := Float32(PH);
    TrackW := 40.0;
    TrackH := 20.0;
    TrackY := (H - TrackH) * 0.5;
    KnobR := 6.5;
    KnobCy := TrackY + TrackH * 0.5;

    if FChecked or (FKnobPos > 0.02) then
    begin
      if FHover then
        TrackClr := UiLerpColor(Th.SurfaceAlt, Th.PrimaryHover, FKnobPos)
      else
        TrackClr := UiLerpColor(Th.Surface, Th.Primary, FKnobPos);
      BorderClr := UiLerpColor(Th.TextSecondary, TrackClr, FKnobPos);
      KnobClr := UiLerpColor(Th.TextSecondary, Th.TextOnAccent, FKnobPos);
      KnobCx := 2.0 + 10.0 + (TrackW - 20.0) * FKnobPos;
      D.FillRoundRect(2.0, TrackY, 2.0 + TrackW, TrackY + TrackH, TrackH * 0.5, TrackH * 0.5,
        UiColorToD2D(TrackClr, 255));
      if FKnobPos < 0.98 then
        D.DrawRoundRect(2.5, TrackY + 0.5, 1.5 + TrackW, TrackY + TrackH - 0.5, TrackH * 0.5, TrackH * 0.5,
          UiColorToD2D(BorderClr, 255), 1.4);
    end
    else
    begin
      TrackClr := Th.Surface;
      if FHover then TrackClr := Th.SurfaceAlt;
      BorderClr := Th.TextSecondary;
      KnobClr := Th.TextSecondary;
      KnobCx := 2.0 + 10.0;
      D.FillRoundRect(2.0, TrackY, 2.0 + TrackW, TrackY + TrackH, TrackH * 0.5, TrackH * 0.5,
        UiColorToD2D(TrackClr, 255));
      D.DrawRoundRect(2.5, TrackY + 0.5, 1.5 + TrackW, TrackY + TrackH - 0.5, TrackH * 0.5, TrackH * 0.5,
        UiColorToD2D(BorderClr, 255), 1.4);
    end;

    D.FillEllipse(KnobCx, KnobCy, KnobR, KnobR, UiColorToD2D(KnobClr, 255));
    if Focused then
      D.DrawRoundRect(0.5, TrackY - 2.0, 4.0 + TrackW, TrackY + TrackH + 2.0,
        TrackH * 0.5 + 2.0, TrackH * 0.5 + 2.0, UiColorToD2D(Th.Primary, 200), 1.4);

    if Caption <> '' then
      D.DrawText(Caption, TrackW + 10.0, 0.0, W - 2.0, H,
        UiColorToD2D(Th.TextPrimary, 255), Th.FontName, Float32(Th.FontSize), False, False, dtaLeft, dvaMiddle, False);
  finally
    D.EndPaint();
  end;
end;

{ TFlatCard }

constructor TFlatCard.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 260;
  Height := 170;
  CustomPaint := True;
  DoubleBuffered := False;
  SkipGdiErase := True;
  FCardD2D := TD2DCanvas.Create();
  FRadius := 6;
  FAccentColor := RGB(43, 87, 154);
  FShowAccentBar := True;
  FShowShadow := True;
  FPadding := 14;
  Color := UiCurrentTheme().Surface;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatCard.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  FCardD2D.Free();
  inherited Destroy();
end;

procedure TFlatCard.HandleDestroy;
begin
  if FCardD2D <> nil then FCardD2D.ReleaseResources();
  inherited HandleDestroy();
end;

procedure TFlatCard.DoResize;
var
  RC: TRect;
  PW, PH: UInt32;
begin
  if (FCardD2D <> nil) and FCardD2D.HasTarget() then
  begin
    GetClientRect(Handle, @RC);
    if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
    if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
    FCardD2D.Resize(PW, PH);
  end;
  inherited DoResize();
  Realign();
end;

function TFlatCard.HeaderHeight(): Int32;
begin
  if (FTitle <> '') and (FSubtitle <> '') then Result := 50
  else if (FTitle <> '') or (FSubtitle <> '') then Result := 34
  else Result := 8;
end;

procedure TFlatCard.Realign;
var
  I, Pad, TopY, CW, CH: Int32;
  C: TControl;
  HDwp: Pointer;
begin
  if Handle = nil then Exit;
  Pad := 12;
  TopY := HeaderHeight() + 4;
  CW := ClientWidth - Pad * 2;
  CH := ClientHeight - TopY - Pad;
  if CW < 16 then CW := 16;
  if CH < 16 then CH := 16;

  HDwp := nil;
  for I := 0 to ControlCount() - 1 do
  begin
    C := GetControl(I);
    if (C = nil) or (not C.Visible) then Continue;
    if (C.Align = alClient) or
       ((C.Align = alNone) and (akLeft in C.Anchors) and (akRight in C.Anchors) and
        (akTop in C.Anchors) and (akBottom in C.Anchors)) then
    begin
      if C is TWinControl then
        TWinControl(C).SetBoundsDeferred(HDwp, Pad, TopY, CW, CH)
      else
        C.SetBounds(Pad, TopY, CW, CH);
    end;
  end;
  inherited Realign();
end;

procedure TFlatCard.SetTitle(const AValue: string); begin if FTitle <> AValue then begin FTitle := AValue; Realign(); Invalidate(); end; end;
procedure TFlatCard.SetSubtitle(const AValue: string); begin if FSubtitle <> AValue then begin FSubtitle := AValue; Realign(); Invalidate(); end; end;
procedure TFlatCard.SetRadius(AValue: Int32); begin if AValue < 0 then AValue := 0; if FRadius <> AValue then begin FRadius := AValue; Invalidate(); end; end;
procedure TFlatCard.SetAccentColor(AValue: TColor); begin if FAccentColor <> AValue then begin FAccentColor := AValue; Invalidate(); end; end;
procedure TFlatCard.SetShowAccentBar(AValue: Boolean); begin if FShowAccentBar <> AValue then begin FShowAccentBar := AValue; Invalidate(); end; end;
procedure TFlatCard.SetShowShadow(AValue: Boolean); begin if FShowShadow <> AValue then begin FShowShadow := AValue; Invalidate(); end; end;

procedure TFlatCard.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  Th: TUiTheme;
  D: TD2DCanvas;
  W, H, Rad, Pad, TopY: Float32;
  OuterBg: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := FCardD2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    Pad := 2.0;
    Rad := Float32(FRadius);

    if FShowShadow and (Th.ShadowAlpha > 0) then
    begin
      D.FillRoundRect(Pad + 1.0, Pad + 2.5, W - Pad + 1.0, H - Pad + 2.5, Rad, Rad,
        D2DRGBA(0, 0, 0, Th.ShadowAlpha));
      D.FillRoundRect(Pad + 0.5, Pad + 1.0, W - Pad + 0.5, H - Pad + 1.0, Rad, Rad,
        D2DRGBA(0, 0, 0, Th.ShadowAlpha div 2));
    end;

    D.FillRoundRect(Pad, Pad, W - Pad, H - Pad, Rad, Rad, UiColorToD2D(Th.Surface, 255));

    if FShowAccentBar then
      D.FillRoundRect(Pad + 12.0, Pad + 12.0, Pad + 15.5, Pad + 32.0, 1.5, 1.5, UiColorToD2D(FAccentColor, 255));

    TopY := Pad + 10.0;
    if FTitle <> '' then
    begin
      D.DrawText(FTitle, Pad + 22.0, TopY, W - Pad - 12.0, TopY + 22.0,
        UiColorToD2D(Th.TextPrimary, 255), Th.FontName, Float32(Th.FontSize) + 1.0, True, False, dtaLeft, dvaMiddle, False);
      TopY := TopY + 22.0;
    end;
    if FSubtitle <> '' then
    begin
      D.DrawText(FSubtitle, Pad + 22.0, TopY, W - Pad - 12.0, TopY + 18.0,
        UiColorToD2D(Th.TextSecondary, 255), Th.FontName, Float32(Th.FontSize) - 1.2, False, False, dtaLeft, dvaTop, False);
      TopY := TopY + 22.0;
    end;
    if (FTitle <> '') or (FSubtitle <> '') then
      D.DrawLine(Pad + 12.0, TopY + 2.0, W - Pad - 12.0, TopY + 2.0, UiColorToD2D(Th.Border, 140), 1.0);

    D.DrawRoundRect(Pad + 0.5, Pad + 0.5, W - Pad - 0.5, H - Pad - 0.5, Rad, Rad,
      UiColorToD2D(Th.Border, 255), 1.0);
  finally
    D.EndPaint();
  end;
end;

{ TFlatBadge }

constructor TFlatBadge.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 86;
  Height := 24;
  FVariant := fvPrimary;
  FRadius := 12;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatBadge.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatBadge.SetVariant(AValue: TFlatVariant); begin if FVariant <> AValue then begin FVariant := AValue; Invalidate(); end; end;
procedure TFlatBadge.SetRadius(AValue: Int32); begin if FRadius <> AValue then begin FRadius := AValue; Invalidate(); end; end;
procedure TFlatBadge.SetCaption(const AValue: string); begin inherited SetCaption(AValue); Invalidate(); end;

procedure TFlatBadge.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, R: Float32;
  OuterBg, Accent, Bg, Fg: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := OuterBg;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 16.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 14.0 then H := Float32(PH);
    Accent := FlatVariantAccent(FVariant, Th);
    if FVariant = fvSecondary then
    begin
      Bg := Th.SurfaceAlt;
      Fg := Th.TextSecondary;
    end
    else
    begin
      Bg := UiBlendColor(Th.Surface, Accent, 0.16);
      Fg := Accent;
    end;
    R := Float32(FRadius);
    if R > H * 0.5 then R := H * 0.5;
    D.FillRoundRect(1.0, 1.0, W - 1.0, H - 1.0, R, R, UiColorToD2D(Bg, 255));
    D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, R, R, UiColorToD2D(UiBlendColor(Bg, Accent, 0.35), 255), 1.0);
    D.DrawText(Caption, 6.0, 0.0, W - 6.0, H, UiColorToD2D(Fg, 255),
      Th.FontName, 8.5, True, False, dtaCenter, dvaMiddle, False);
  finally
    D.EndPaint();
  end;
end;

{ TFlatProgressBar }

constructor TFlatProgressBar.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 220;
  Height := 16;
  FMin := 0;
  FMax := 100;
  FPosition := 40;
  FVariant := fvPrimary;
  FRadius := 6;
  FShowPercent := True;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatProgressBar.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatProgressBar.SetMin(AValue: Int32); begin FMin := AValue; Invalidate(); end;
procedure TFlatProgressBar.SetMax(AValue: Int32); begin if AValue <= FMin then AValue := FMin + 1; FMax := AValue; Invalidate(); end;
procedure TFlatProgressBar.SetPosition(AValue: Int32);
begin
  if AValue < FMin then AValue := FMin;
  if AValue > FMax then AValue := FMax;
  if FPosition <> AValue then begin FPosition := AValue; Invalidate(); end;
end;
procedure TFlatProgressBar.SetVariant(AValue: TFlatVariant); begin FVariant := AValue; Invalidate(); end;
procedure TFlatProgressBar.SetShowPercent(AValue: Boolean); begin FShowPercent := AValue; Invalidate(); end;

procedure TFlatProgressBar.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, R, FillW: Float32;
  Pct: Int32;
  OuterBg, Accent: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := OuterBg;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 16.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 8.0 then H := Float32(PH);
    R := Float32(FRadius);
    if R > (H - 2.0) * 0.5 then R := (H - 2.0) * 0.5;
    D.FillRoundRect(1.0, 1.0, W - 1.0, H - 1.0, R, R, UiColorToD2D(Th.SurfaceAlt, 255));

    Pct := ((FPosition - FMin) * 100) div (FMax - FMin);
    if Pct < 0 then Pct := 0;
    if Pct > 100 then Pct := 100;
    FillW := ((W - 2.0) * Float32(Pct)) / 100.0;
    Accent := FlatVariantAccent(FVariant, Th);
    if FillW >= 4.0 then
    begin
      D.FillRoundRect(1.0, 1.0, 1.0 + FillW, H - 1.0, R, R, UiColorToD2D(Accent, 255));
    end;
    D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, R, R, UiColorToD2D(Th.Border, 190), 1.0);

    if FShowPercent and (H >= 14.0) then
    begin
      if Pct >= 56 then
        D.DrawText(IntToStr(Pct) + '%', 0.0, 0.0, W, H, UiColorToD2D(Th.TextOnAccent, 255),
          Th.FontName, 8.2, True, False, dtaCenter, dvaMiddle, False)
      else
        D.DrawText(IntToStr(Pct) + '%', 0.0, 0.0, W, H, UiColorToD2D(Th.TextPrimary, 255),
          Th.FontName, 8.2, True, False, dtaCenter, dvaMiddle, False);
    end;
  finally
    D.EndPaint();
  end;
end;

{ TFlatRingProgress }

constructor TFlatRingProgress.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 124;
  Height := 124;
  FPosition := 65.0;
  FMax := 100.0;
  FThickness := 9.5;
  FAccentColor := RGB(43, 87, 154);
  FSubLabel := '';
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatRingProgress.Destroy;
begin
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatRingProgress.SetPosition(AValue: Float32);
begin
  if AValue < 0.0 then AValue := 0.0;
  if AValue > FMax then AValue := FMax;
  FPosition := AValue;
  Invalidate();
end;
procedure TFlatRingProgress.SetMax(AValue: Float32); begin if AValue <= 0.0 then AValue := 1.0; FMax := AValue; Invalidate(); end;
procedure TFlatRingProgress.SetThickness(AValue: Float32); begin if AValue < 2.0 then AValue := 2.0; FThickness := AValue; Invalidate(); end;
procedure TFlatRingProgress.SetAccentColor(AValue: TColor); begin FAccentColor := AValue; Invalidate(); end;
procedure TFlatRingProgress.SetSubLabel(const AValue: string); begin FSubLabel := AValue; Invalidate(); end;

procedure TFlatRingProgress.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  Th: TUiTheme;
  D: TD2DCanvas;
  W, H, Cx, Cy, Rad, Frac, StartA, SweepA, A0, A1, X0, Y0, X1, Y1: Float32;
  Segs, I: Int32;
  Pct: Int32;
  PctStr: string;
  OuterBg: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := OuterBg;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    Cx := W * 0.5;
    Cy := H * 0.5;
    if W < H then Rad := (W - FThickness - 8.0) * 0.5
    else Rad := (H - FThickness - 8.0) * 0.5;
    if Rad < 6.0 then Rad := 6.0;

    D.DrawEllipse(Cx, Cy, Rad, Rad, UiColorToD2D(Th.SurfaceAlt, 255), FThickness);

    Frac := FPosition / FMax;
    if Frac < 0.0 then Frac := 0.0;
    if Frac > 1.0 then Frac := 1.0;
    Segs := Trunc(72.0 * Frac);
    if Segs >= 1 then
    begin
      StartA := -LOCAL_TWO_PI * 0.25;
      SweepA := LOCAL_TWO_PI * Frac;
      for I := 0 to Segs - 1 do
      begin
        A0 := StartA + SweepA * (Float32(I) / Float32(Segs));
        A1 := StartA + SweepA * (Float32(I + 1) / Float32(Segs));
        X0 := Cx + Float32(Cos(A0)) * Rad;
        Y0 := Cy + Float32(Sin(A0)) * Rad;
        X1 := Cx + Float32(Cos(A1)) * Rad;
        Y1 := Cy + Float32(Sin(A1)) * Rad;
        D.DrawLine(X0, Y0, X1, Y1, UiColorToD2D(FAccentColor, 255), FThickness);
      end;
      D.FillEllipse(Cx, Cy - Rad, FThickness * 0.5, FThickness * 0.5, UiColorToD2D(FAccentColor, 255));
      D.FillEllipse(Cx + Float32(Cos(StartA + SweepA)) * Rad, Cy + Float32(Sin(StartA + SweepA)) * Rad,
        FThickness * 0.5, FThickness * 0.5, UiColorToD2D(FAccentColor, 255));
    end;

    Pct := Trunc(Frac * 100.0 + 0.5);
    PctStr := IntToStr(Pct) + '%';
    if FSubLabel <> '' then
    begin
      D.DrawText(PctStr, 4.0, Cy - 18.0, W - 4.0, Cy + 6.0,
        UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 14.0, True, False, dtaCenter, dvaMiddle, False);
      D.DrawText(FSubLabel, 4.0, Cy + 4.0, W - 4.0, Cy + 24.0,
        UiColorToD2D(Th.TextSecondary, 255), Th.FontName, 9.0, False, False, dtaCenter, dvaMiddle, False);
    end
    else
      D.DrawText(PctStr, 4.0, Cy - 14.0, W - 4.0, Cy + 14.0,
        UiColorToD2D(Th.TextPrimary, 255), Th.FontName, 14.0, True, False, dtaCenter, dvaMiddle, False);
  finally
    D.EndPaint();
  end;
end;

{ TFlatInnerEdit }

constructor TFlatInnerEdit.CreateWithOwner(AOwner: TComponent; ABox: TFlatSearchBox);
begin
  inherited Create(AOwner);
  FOwnerBox := ABox;
end;

procedure TFlatInnerEdit.GetWindowParams(var AClassName: string; var AExStyle, AStyle: UInt32;
  var AParentHwnd: Pointer);
begin
  inherited GetWindowParams(AClassName, AExStyle, AStyle, AParentHwnd);
  AExStyle := 0;
end;

procedure TFlatInnerEdit.HandleCommand(ANotifyCode: UInt32; ACmdId: UInt32; ALParam: Int64);
begin
  inherited HandleCommand(ANotifyCode, ACmdId, ALParam);
  if (ANotifyCode = EN_CHANGE) and (FOwnerBox <> nil) then
    FOwnerBox.FireChange();
end;

procedure TFlatInnerEdit.HandleKeyDown(AVKey: UInt16);
begin
  inherited HandleKeyDown(AVKey);
  if (AVKey = LOCAL_VK_RETURN) and (FOwnerBox <> nil) then
    FOwnerBox.FireSearch();
end;

{ TFlatSearchBox }

constructor TFlatSearchBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 250;
  Height := 32;
  FPlaceholder := 'Tell me what you want to do...';
  FHoverClear := False;
  FEdit := TFlatInnerEdit.CreateWithOwner(Self, Self);
  FEdit.Parent := Self;
  FEdit.TextHint := FPlaceholder;
  FEdit.SetBounds(30, 6, Width - 58, 20);
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatSearchBox.Destroy;
begin
  FOnChange := nil;
  FOnSearch := nil;
  if FEdit <> nil then FEdit.FOwnerBox := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatSearchBox.Realign;
var
  LeftPad, RightPad, EW, EH, EY, AvailH: Int32;
begin
  if (Handle = nil) or (FEdit = nil) then Exit;
  if ClientWidth >= 76 then
  begin
    LeftPad := 28;
    RightPad := 28;
  end
  else if ClientWidth >= 48 then
  begin
    LeftPad := 24;
    RightPad := 6;
  end
  else
  begin
    LeftPad := 4;
    RightPad := 4;
  end;
  EW := ClientWidth - LeftPad - RightPad;
  if EW < 8 then EW := 8;
  if LeftPad + EW > ClientWidth then EW := ClientWidth - LeftPad;
  if EW < 4 then EW := 4;

  AvailH := ClientHeight;
  EH := AvailH - 10;
  if EH > AvailH - 4 then EH := AvailH - 4;
  if (EH < 12) and (AvailH >= 14) then EH := 12;
  if EH > AvailH then EH := AvailH;
  if EH < 4 then EH := 4;
  EY := (AvailH - EH) div 2;
  if EY < 1 then EY := 1;
  if EY + EH > AvailH then
  begin
    EY := AvailH - EH;
    if EY < 0 then begin EY := 0; EH := AvailH; if EH < 1 then EH := 1; end;
  end;
  FEdit.SetBounds(LeftPad, EY, EW, EH);
end;

procedure TFlatSearchBox.DoResize;
begin
  Realign();
  inherited DoResize();
end;

function TFlatSearchBox.GetSearchText(): string;
begin
  if FEdit <> nil then Result := FEdit.Text else Result := '';
end;

procedure TFlatSearchBox.SetSearchText(const AValue: string);
begin
  if FEdit <> nil then FEdit.Text := AValue;
  Invalidate();
end;

procedure TFlatSearchBox.SetPlaceholder(const AValue: string);
begin
  FPlaceholder := AValue;
  if FEdit <> nil then FEdit.TextHint := AValue;
  Invalidate();
end;

procedure TFlatSearchBox.Clear;
begin
  if FEdit <> nil then FEdit.Text := '';
  Invalidate();
  FireSearch();
end;

procedure TFlatSearchBox.FireChange;
var Ev: TNotifyEvent;
begin
  Invalidate();
  Ev := FOnChange;
  if Assigned(Ev) then Ev(Self);
end;

procedure TFlatSearchBox.FireSearch;
var Ev: TNotifyEvent;
begin
  Ev := FOnSearch;
  if Assigned(Ev) then Ev(Self);
end;

procedure TFlatSearchBox.DoMouseMove(AX, AY: Int32);
var
  Hov: Boolean;
begin
  inherited DoMouseMove(AX, AY);
  Hov := (AX >= ClientWidth - 26) and (AX <= ClientWidth);
  if Hov <> FHoverClear then begin FHoverClear := Hov; Invalidate(); end;
end;

procedure TFlatSearchBox.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHoverClear then
  begin
    FHoverClear := False;
    Invalidate();
  end;
end;

procedure TFlatSearchBox.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and (AX >= ClientWidth - 26) and (AX <= ClientWidth) then
  begin
    if Text <> '' then Clear() else FireSearch();
  end
  else if FEdit <> nil then
    FEdit.SetFocus();
end;

procedure TFlatSearchBox.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Rad: Float32;
  OuterBg: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  if FEdit <> nil then
  begin
    if FEdit.Color <> Th.Surface then FEdit.Color := Th.Surface;
    if FEdit.Font.Color <> Th.TextPrimary then FEdit.Font.Color := Th.TextPrimary;
  end;
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 40.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 20.0 then H := Float32(PH);
    Rad := Float32(Th.Radius);
    if Rad < 4.0 then Rad := 4.0;
    D.FillRoundRect(1.0, 1.0, W - 1.0, H - 1.0, Rad, Rad, UiColorToD2D(Th.Surface, 255));
    D.DrawRoundRect(1.5, 1.5, W - 1.5, H - 1.5, Rad, Rad, UiColorToD2D(Th.Border, 255), 1.0);
    DrawFlatIcon(D, fiSearch, 8.0, (H - 15.0) * 0.5, 15.0, UiColorToD2D(Th.TextSecondary, 255));
    if Text <> '' then
    begin
      if FHoverClear then
        D.FillEllipse(W - 15.0, H * 0.5, 9.0, 9.0, UiColorToD2D(Th.SurfaceHover, 255));
      DrawFlatIcon(D, fiClose, W - 21.0, (H - 12.0) * 0.5, 12.0, UiColorToD2D(Th.TextSecondary, 255));
    end;
  finally
    D.EndPaint();
  end;
end;

{ TFlatSlider }

constructor TFlatSlider.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 200;
  Height := 28;
  Cursor := crHandPoint;
  FMin := 0;
  FMax := 100;
  FPosition := 50;
  FHover := False;
  FDragging := False;
  TabStop := True;
  AccessibleRole := arSlider;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatSlider.Destroy;
begin
  FOnChange := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatSlider.SetMin(AValue: Int32); begin FMin := AValue; Invalidate(); end;
procedure TFlatSlider.SetMax(AValue: Int32); begin if AValue <= FMin then AValue := FMin + 1; FMax := AValue; Invalidate(); end;

procedure TFlatSlider.SetPosition(AValue: Int32);
var Ev: TNotifyEvent;
begin
  if AValue < FMin then AValue := FMin;
  if AValue > FMax then AValue := FMax;
  if FPosition <> AValue then
  begin
    FPosition := AValue;
    Invalidate();
    Ev := FOnChange;
    if Assigned(Ev) then Ev(Self);
  end;
end;

procedure TFlatSlider.UpdateFromX(AX: Int32);
var
  Pad, Span: Float32;
  Frac: Float32;
begin
  Pad := 10.0;
  Span := Float32(ClientWidth) - Pad * 2.0;
  if Span <= 1.0 then Exit;
  Frac := (Float32(AX) - Pad) / Span;
  if Frac < 0.0 then Frac := 0.0;
  if Frac > 1.0 then Frac := 1.0;
  Position := FMin + Trunc(Frac * Float32(FMax - FMin) + 0.5);
end;

procedure TFlatSlider.DoMouseMove(AX, AY: Int32);
begin
  inherited DoMouseMove(AX, AY);
  if not FHover then begin FHover := True; Invalidate(); end;
  if FDragging then UpdateFromX(AX);
end;

procedure TFlatSlider.DoMouseDown(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseDown(AButton, AX, AY);
  if AButton = mbLeft then
  begin
    SetFocus();
    FDragging := True;
    SetCapture(HandleNeeded());
    UpdateFromX(AX);
  end;
end;

procedure TFlatSlider.HandleKeyDown(AVKey: UInt16);
begin
  case AVKey of
    35: Position := FMax;
    36: Position := FMin;
    37: Position := FPosition - 1;
    39: Position := FPosition + 1;
  end;
  inherited HandleKeyDown(AVKey);
end;

procedure TFlatSlider.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if FDragging then
  begin
    FDragging := False;
    ReleaseCapture();
    Invalidate();
  end;
end;

procedure TFlatSlider.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHover then
  begin
    FHover := False;
    Invalidate();
  end;
end;

procedure TFlatSlider.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Pad, MidY, KnobX, Frac, ThumbR: Float32;
  OuterBg: TColor;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  OuterBg := UiResolveParentBg(Self);
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := OuterBg;
    inherited DoPaint();
    Exit;
  end;
  try
    D.Clear(UiColorToD2D(OuterBg, 255));
    W := Float32(ClientWidth); if W < 30.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 14.0 then H := Float32(PH);
    Pad := 10.0;
    MidY := H * 0.5;
    Frac := Float32(FPosition - FMin) / Float32(FMax - FMin);
    if Frac < 0.0 then Frac := 0.0;
    if Frac > 1.0 then Frac := 1.0;
    KnobX := Pad + (W - Pad * 2.0) * Frac;

    D.FillRoundRect(Pad, MidY - 2.0, W - Pad, MidY + 2.0, 2.0, 2.0, UiColorToD2D(Th.Border, 255));
    if KnobX > Pad + 2.0 then
      D.FillRoundRect(Pad, MidY - 2.0, KnobX, MidY + 2.0, 2.0, 2.0, UiColorToD2D(Th.Primary, 255));

    if FDragging or FHover then
      D.FillEllipse(KnobX, MidY, 10.0, 10.0, UiColorToD2D(Th.Primary, 55));
    if FDragging then ThumbR := 8.0 else ThumbR := 7.0;
    D.FillEllipse(KnobX, MidY, ThumbR, ThumbR, UiColorToD2D(Th.Surface, 255));
    D.DrawEllipse(KnobX, MidY, ThumbR, ThumbR, UiColorToD2D(Th.Primary, 255), 2.2);
  finally
    D.EndPaint();
  end;
end;

{ TFlatExpanderHeader & TFlatExpander }

constructor TFlatExpanderHeader.CreateWithOwner(AOwner: TComponent; AExp: TFlatExpander);
begin
  inherited Create(AOwner);
  FOwnerExp := AExp;
  Cursor := crHandPoint;
  FHover := False;
end;

procedure TFlatExpanderHeader.DoMouseMove(AX, AY: Int32);
begin
  inherited DoMouseMove(AX, AY);
  if not FHover then begin FHover := True; Invalidate(); end;
end;

procedure TFlatExpanderHeader.DoMouseLeave;
begin
  inherited DoMouseLeave();
  if FHover then
  begin
    FHover := False;
    Invalidate();
  end;
end;

procedure TFlatExpanderHeader.DoMouseUp(AButton: TMouseButton; AX, AY: Int32);
begin
  inherited DoMouseUp(AButton, AX, AY);
  if (AButton = mbLeft) and (FOwnerExp <> nil) then
    FOwnerExp.Toggle();
end;

procedure TFlatExpanderHeader.DoPaint;
var
  RC: TRect;
  PW, PH: UInt32;
  D: TD2DCanvas;
  Th: TUiTheme;
  W, H, Cy: Float32;
  Bg, Fg: TColor;
  Exp: Boolean;
  Cap: string;
begin
  if Handle = nil then Exit;
  GetClientRect(Handle, @RC);
  if RC.Right > RC.Left then PW := UInt32(RC.Right - RC.Left) else PW := 1;
  if RC.Bottom > RC.Top then PH := UInt32(RC.Bottom - RC.Top) else PH := 1;
  Th := UiCurrentTheme();
  D := D2D;
  if (D = nil) or (not D.BeginPaint(Handle, EffectiveDpi(), PW, PH)) then
  begin
    Color := Th.Surface;
    inherited DoPaint();
    Exit;
  end;
  try
    W := Float32(ClientWidth); if W < 20.0 then W := Float32(PW);
    H := Float32(ClientHeight); if H < 16.0 then H := Float32(PH);
    if FHover then Bg := Th.SurfaceHover else Bg := Th.SurfaceAlt;
    Fg := Th.TextPrimary;
    Exp := True;
    Cap := Caption;
    if FOwnerExp <> nil then
    begin
      Exp := FOwnerExp.Expanded;
      Cap := FOwnerExp.Caption;
    end;
    D.Clear(UiColorToD2D(Bg, 255));
    D.DrawLine(0.0, H - 1.0, W, H - 1.0, UiColorToD2D(Th.Border, 255), 1.0);
    Cy := H * 0.5;
    if Exp then
    begin
      D.DrawLine(12.0, Cy - 3.0, 17.0, Cy + 3.0, UiColorToD2D(Fg, 255), 1.6);
      D.DrawLine(17.0, Cy + 3.0, 22.0, Cy - 3.0, UiColorToD2D(Fg, 255), 1.6);
    end
    else
    begin
      D.DrawLine(14.0, Cy - 5.0, 20.0, Cy, UiColorToD2D(Fg, 255), 1.6);
      D.DrawLine(20.0, Cy, 14.0, Cy + 5.0, UiColorToD2D(Fg, 255), 1.6);
    end;
    D.DrawText(Cap, 30.0, 0.0, W - 8.0, H, UiColorToD2D(Fg, 255),
      Th.FontName, Float32(Th.FontSize), True, False, dtaLeft, dvaMiddle, False);
  finally
    D.EndPaint();
  end;
end;

constructor TFlatExpander.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Width := 280;
  FHeaderHeight := 32;
  FExpandedHeight := 160;
  FExpanded := True;
  Height := FExpandedHeight;
  FHeader := TFlatExpanderHeader.CreateWithOwner(Self, Self);
  FHeader.Parent := Self;
  FHeader.Align := alTop;
  FHeader.Height := FHeaderHeight;
  FBody := TPanel.Create(Self);
  FBody.Parent := Self;
  FBody.Align := alClient;
  UiThemeManager().SubscribeControl(Self);
end;

destructor TFlatExpander.Destroy;
begin
  FOnToggle := nil;
  if FHeader <> nil then FHeader.FOwnerExp := nil;
  UiThemeManager().UnsubscribeControl(Self);
  inherited Destroy();
end;

procedure TFlatExpander.SetCaption(const AValue: string);
begin
  inherited SetCaption(AValue);
  if FHeader <> nil then FHeader.Invalidate();
end;

procedure TFlatExpander.SetExpanded(AValue: Boolean);
var
  Ev: TNotifyEvent;
begin
  if FExpanded = AValue then Exit;
  FExpanded := AValue;
  if FBody <> nil then FBody.Visible := FExpanded;
  if FExpanded then Height := FExpandedHeight else Height := FHeaderHeight;
  if FHeader <> nil then FHeader.Invalidate();
  if Self.Parent <> nil then Self.Parent.Realign() else Realign();
  Ev := FOnToggle;
  if Assigned(Ev) then Ev(Self);
end;

procedure TFlatExpander.SetHeaderHeight(AValue: Int32);
begin
  if AValue < 22 then AValue := 22;
  FHeaderHeight := AValue;
  if FHeader <> nil then FHeader.Height := FHeaderHeight;
  if not FExpanded then Height := FHeaderHeight;
  Realign();
end;

procedure TFlatExpander.SetExpandedHeight(AValue: Int32);
begin
  if AValue < FHeaderHeight + 16 then AValue := FHeaderHeight + 16;
  FExpandedHeight := AValue;
  if FExpanded then Height := FExpandedHeight;
  if Self.Parent <> nil then Self.Parent.Realign() else Realign();
end;

procedure TFlatExpander.Toggle;
begin
  Expanded := not FExpanded;
end;

end.
