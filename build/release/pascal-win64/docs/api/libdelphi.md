# Tài liệu Tham chiếu API SDK Pascal Windows x64

> Tạo tự động bởi `libinfo 1.2.0` trực tiếp từ metadata `.blaise.iface` (không cần mã nguồn `.pas`).

- **Tổng số Archive**: 1 | **Tổng số Unit**: 43

## Mục lục nhanh
| Archive | Unit | Types | Consts | Vars | Routines |
|---|---|---:|---:|---:|---:|
| `libdelphi.a` | [Windows](#unit-windows) | 18 | 42 | 0 | 0 |
| `libdelphi.a` | [Types](#unit-types) | 4 | 0 | 0 | 5 |
| `libdelphi.a` | [UITypes](#unit-uitypes) | 9 | 9 | 0 | 0 |
| `libdelphi.a` | [Graphics](#unit-graphics) | 9 | 26 | 0 | 1 |
| `libdelphi.a` | [Controls](#unit-controls) | 17 | 32 | 0 | 0 |
| `libdelphi.a` | [StdCtrls](#unit-stdctrls) | 16 | 8 | 0 | 0 |
| `libdelphi.a` | [Buttons](#unit-buttons) | 3 | 11 | 0 | 0 |
| `libdelphi.a` | [Menus](#unit-menus) | 3 | 0 | 0 | 0 |
| `libdelphi.a` | [ActnList](#unit-actnlist) | 2 | 0 | 0 | 0 |
| `libdelphi.a` | [Mask](#unit-mask) | 1 | 0 | 0 | 0 |
| `libdelphi.a` | [Printers](#unit-printers) | 2 | 2 | 0 | 1 |
| `libdelphi.a` | [IniFiles](#unit-inifiles) | 3 | 0 | 0 | 0 |
| `libdelphi.a` | [Registry](#unit-registry) | 1 | 7 | 0 | 0 |
| `libdelphi.a` | [ShellAPI](#unit-shellapi) | 0 | 0 | 0 | 1 |
| `libdelphi.a` | [ExtCtrls](#unit-extctrls) | 22 | 14 | 0 | 0 |
| `libdelphi.a` | [ComCtrls](#unit-comctrls) | 29 | 5 | 0 | 0 |
| `libdelphi.a` | [Grids](#unit-grids) | 11 | 5 | 0 | 0 |
| `libdelphi.a` | [Forms](#unit-forms) | 17 | 11 | 2 | 0 |
| `libdelphi.a` | [Dialogs](#unit-dialogs) | 22 | 13 | 0 | 5 |
| `libdelphi.a` | [Data.DB](#unit-data-db) | 12 | 10 | 0 | 0 |
| `libdelphi.a` | [DBCtrls](#unit-dbctrls) | 6 | 10 | 0 | 0 |
| `libdelphi.a` | [DBGrids](#unit-dbgrids) | 2 | 0 | 0 | 0 |
| `libdelphi.a` | [Winapi.Windows](#unit-winapi-windows) | 18 | 22 | 0 | 0 |
| `libdelphi.a` | [System.Types](#unit-system-types) | 4 | 0 | 0 | 5 |
| `libdelphi.a` | [System.UITypes](#unit-system-uitypes) | 9 | 9 | 0 | 0 |
| `libdelphi.a` | [Vcl.Graphics](#unit-vcl-graphics) | 9 | 26 | 0 | 1 |
| `libdelphi.a` | [Vcl.Controls](#unit-vcl-controls) | 17 | 32 | 0 | 0 |
| `libdelphi.a` | [Vcl.StdCtrls](#unit-vcl-stdctrls) | 16 | 8 | 0 | 0 |
| `libdelphi.a` | [Vcl.Buttons](#unit-vcl-buttons) | 3 | 11 | 0 | 0 |
| `libdelphi.a` | [Vcl.Menus](#unit-vcl-menus) | 3 | 0 | 0 | 0 |
| `libdelphi.a` | [Vcl.ActnList](#unit-vcl-actnlist) | 2 | 0 | 0 | 0 |
| `libdelphi.a` | [Vcl.Mask](#unit-vcl-mask) | 1 | 0 | 0 | 0 |
| `libdelphi.a` | [Vcl.Printers](#unit-vcl-printers) | 2 | 2 | 0 | 1 |
| `libdelphi.a` | [System.IniFiles](#unit-system-inifiles) | 3 | 0 | 0 | 0 |
| `libdelphi.a` | [System.Win.Registry](#unit-system-win-registry) | 1 | 7 | 0 | 0 |
| `libdelphi.a` | [Winapi.ShellAPI](#unit-winapi-shellapi) | 0 | 0 | 0 | 1 |
| `libdelphi.a` | [Vcl.ExtCtrls](#unit-vcl-extctrls) | 22 | 14 | 0 | 0 |
| `libdelphi.a` | [Vcl.ComCtrls](#unit-vcl-comctrls) | 29 | 5 | 0 | 0 |
| `libdelphi.a` | [Vcl.Grids](#unit-vcl-grids) | 11 | 5 | 0 | 0 |
| `libdelphi.a` | [Vcl.Forms](#unit-vcl-forms) | 17 | 11 | 2 | 0 |
| `libdelphi.a` | [Vcl.Dialogs](#unit-vcl-dialogs) | 22 | 13 | 0 | 5 |
| `libdelphi.a` | [Vcl.DBCtrls](#unit-vcl-dbctrls) | 6 | 10 | 0 | 0 |
| `libdelphi.a` | [Vcl.DBGrids](#unit-vcl-dbgrids) | 2 | 0 | 0 | 0 |

---

## Unit `Windows`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 18 | **Consts**: 42 | **Vars**: 0 | **Routines**: 0 | **Source**: `Windows.pas`
- **Uses**: `ClassicPascalTypes,gui.win32`

> Delphi Compatibility Facade - Windows (Win32 types, constants and APIs) Maps classic Delphi Windows unit onto clean-room gui.win32 + ClassicPascalTypes.

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `MB_OK` | `0` |  |
| `MB_OKCANCEL` | `1` |  |
| `MB_YESNO` | `4` |  |
| `MB_YESNOCANCEL` | `3` |  |
| `MB_ICONERROR` | `16` |  |
| `MB_ICONQUESTION` | `32` |  |
| `MB_ICONWARNING` | `48` |  |
| `MB_ICONINFORMATION` | `64` |  |
| `IDOK` | `1` |  |
| `IDCANCEL` | `2` |  |
| `IDABORT` | `3` |  |
| `IDRETRY` | `4` |  |
| `IDIGNORE` | `5` |  |
| `IDYES` | `6` |  |
| `IDNO` | `7` |  |
| `VK_RETURN` | `13` |  |
| `VK_ESCAPE` | `27` |  |
| `VK_SPACE` | `32` |  |
| `VK_LEFT` | `37` |  |
| `VK_UP` | `38` |  |
| `VK_RIGHT` | `39` |  |
| `VK_DOWN` | `40` |  |
| `VK_DELETE` | `46` |  |
| `VK_F1` | `112` |  |
| `VK_F5` | `116` |  |
| `VK_F7` | `118` |  |
| `VK_F8` | `119` |  |
| `VK_F9` | `120` |  |
| `VK_F12` | `123` |  |
| `SW_HIDE` | `0` |  |
| `SW_SHOWNORMAL` | `1` |  |
| `SW_SHOW` | `5` |  |
| `SW_MINIMIZE` | `6` |  |
| `SW_MAXIMIZE` | `3` |  |
| `SW_RESTORE` | `9` |  |
| `WM_CLOSE` | `16` |  |
| `WM_COMMAND` | `273` |  |
| `WM_KEYDOWN` | `256` |  |
| `WM_NOTIFY` | `78` |  |
| `WM_SIZE` | `5` |  |
| `WM_TIMER` | `275` |  |
| `WM_USER` | `1024` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  HWND = Pointer;
  HDC = Pointer;
  HICON = Pointer;
  HFONT = Pointer;
  HBRUSH = Pointer;
  HBITMAP = Pointer;
  THandle = Pointer;
  DWORD = UInt32;
  BOOL = Int32;
  WPARAM = UInt64;
  LPARAM = Int64;
  LRESULT = Int64;
  COLORREF = UInt32;
  TPoint = gui.win32.TPoint;
  TRect = gui.win32.TRect;
  PRect = gui.win32.PRect;
  TMinMaxInfo = gui.win32.TMinMaxInfo;
  TMsg = gui.win32.TMsg;
```

---

## Unit `Types`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5 | **Source**: `Types.pas`
- **Uses**: `gui.win32`

> Delphi Compatibility Facade - Types (Point, Rect, Size geometry helpers)

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TPoint = gui.win32.TPoint;
  TRect = gui.win32.TRect;
  PRect = gui.win32.PRect;
```

#### record `TSize` *(line 16)*

```pascal
  TSize = record
    public cx: Int32;
    public cy: Int32;
  end;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function Point(AX: Int32; AY: Int32): TPoint;` | `Res := Point(0, 0);` | *(L21)* |
| `function Rect(ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32): TRect;` | `Res := Rect(0, 0, 0, 0);` | *(L22)* |
| `function PtInRect(const ARect: TRect; const APt: TPoint): Boolean;` | `Res := PtInRect(AARect, AAPt);` | *(L23)* |
| `function RectWidth(const ARect: TRect): Int32;` | `Res := RectWidth(AARect);` | *(L24)* |
| `function RectHeight(const ARect: TRect): Int32;` | `Res := RectHeight(AARect);` | *(L25)* |

---

## Unit `UITypes`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 9 | **Vars**: 0 | **Routines**: 0 | **Source**: `UITypes.pas`
- **Uses**: `gui.classes,gui.graphics,gui.controls,gui.dialogs`

> Delphi Compatibility Facade - UITypes (Colors, Modal Results, MsgDlg enums)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `mrNone` | `0` |  |
| `mrOk` | `1` |  |
| `mrCancel` | `2` |  |
| `mrAbort` | `3` |  |
| `mrRetry` | `4` |  |
| `mrIgnore` | `5` |  |
| `mrYes` | `6` |  |
| `mrNo` | `7` |  |
| `mrAll` | `8` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TColor = gui.graphics.TColor;
  TFontStyle = gui.graphics.TFontStyle;
  TFontStyles = gui.graphics.TFontStyles;
  TMsgDlgType = gui.dialogs.TMsgDlgType;
  TMsgDlgBtn = gui.dialogs.TMsgDlgBtn;
  TMsgDlgButtons = gui.dialogs.TMsgDlgButtons;
  TMouseButton = gui.classes.TMouseButton;
  TAnchorKind = gui.controls.TAnchorKind;
  TAnchors = gui.controls.TAnchors;
```

---

## Unit `Graphics`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 26 | **Vars**: 0 | **Routines**: 1 | **Source**: `Graphics.pas`
- **Uses**: `gui.graphics`

> Delphi Compatibility Facade - Graphics (TColor, TFont, TPen, TBrush, TCanvas, TBitmap)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `clBlack` | `0` |  |
| `clMaroon` | `128` |  |
| `clGreen` | `32768` |  |
| `clOlive` | `32896` |  |
| `clNavy` | `8388608` |  |
| `clPurple` | `8388736` |  |
| `clTeal` | `8421376` |  |
| `clGray` | `8421504` |  |
| `clSilver` | `12632256` |  |
| `clRed` | `255` |  |
| `clLime` | `65280` |  |
| `clYellow` | `65535` |  |
| `clBlue` | `16711680` |  |
| `clFuchsia` | `16711935` |  |
| `clAqua` | `16776960` |  |
| `clWhite` | `16777215` |  |
| `clBtnFace` | `15790320` |  |
| `clWindow` | `16777215` |  |
| `clHighlight` | `14120960` |  |
| `fsBold` | `0` |  |
| `fsItalic` | `1` |  |
| `fsUnderline` | `2` |  |
| `fsStrikeOut` | `3` |  |
| `psSolid` | `0` |  |
| `psDash` | `1` |  |
| `psDot` | `2` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TColor = gui.graphics.TColor;
  TFontStyle = gui.graphics.TFontStyle;
  TFontStyles = gui.graphics.TFontStyles;
  TPenStyle = gui.graphics.TPenStyle;
  TFont = gui.graphics.TFont;
  TPen = gui.graphics.TPen;
  TBrush = gui.graphics.TBrush;
  TCanvas = gui.graphics.TCanvas;
  TBitmap = gui.graphics.TBitmap;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function RGB(R: UInt8; G: UInt8; B: UInt8): TColor;` | `Res := RGB(0, 0, 0);` | *(L52)* |

---

## Unit `Controls`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 17 | **Consts**: 32 | **Vars**: 0 | **Routines**: 0 | **Source**: `Controls.pas`
- **Uses**: `gui.classes,gui.controls`

> Delphi Compatibility Facade - Controls (TControl, TWinControl, TAlign, TAnchors, ModalResults)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `mrNone` | `0` |  |
| `mrOk` | `1` |  |
| `mrCancel` | `2` |  |
| `mrAbort` | `3` |  |
| `mrRetry` | `4` |  |
| `mrIgnore` | `5` |  |
| `mrYes` | `6` |  |
| `mrNo` | `7` |  |
| `mrAll` | `8` |  |
| `alNone` | `0` |  |
| `alTop` | `1` |  |
| `alBottom` | `2` |  |
| `alLeft` | `3` |  |
| `alRight` | `4` |  |
| `alClient` | `5` |  |
| `akLeft` | `0` |  |
| `akTop` | `1` |  |
| `akRight` | `2` |  |
| `akBottom` | `3` |  |
| `crDefault` | `0` |  |
| `crArrow` | `1` |  |
| `crIBeam` | `2` |  |
| `crWait` | `3` |  |
| `crCross` | `4` |  |
| `crHandPoint` | `5` |  |
| `crSizeAll` | `6` |  |
| `crNo` | `7` |  |
| `crSizeWE` | `8` |  |
| `crSizeNS` | `9` |  |
| `mbLeft` | `0` |  |
| `mbRight` | `1` |  |
| `mbMiddle` | `2` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TAlign = gui.controls.TAlign;
  TAnchorKind = gui.controls.TAnchorKind;
  TAnchors = gui.controls.TAnchors;
  TCursor = gui.controls.TCursor;
  TModalResult = Int32;
  TSizeConstraints = gui.controls.TSizeConstraints;
  TControl = gui.controls.TControl;
  TWinControl = gui.controls.TWinControl;
  TMouseButton = gui.classes.TMouseButton;
  TShiftStateItem = gui.classes.TShiftStateItem;
  TShiftState = gui.classes.TShiftState;
  TMouseEvent = gui.classes.TMouseEvent;
  TMouseMoveEvent = gui.classes.TMouseMoveEvent;
  TMouseWheelEvent = gui.classes.TMouseWheelEvent;
  TKeyEvent = gui.classes.TKeyEvent;
  TNotifyEvent = gui.classes.TNotifyEvent;
  TCloseQueryEvent = gui.classes.TCloseQueryEvent;
```

---

## Unit `StdCtrls`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 16 | **Consts**: 8 | **Vars**: 0 | **Routines**: 0 | **Source**: `StdCtrls.pas`
- **Uses**: `gui.stdctrls`

> Delphi Compatibility Facade - StdCtrls (TLabel, TEdit, TMemo, TButton, TCheckBox, TRadioButton, TListBox, TComboBox, TGroupBox, TScrollBar, TStaticText)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `csDropDown` | `0` |  |
| `csSimple` | `1` |  |
| `csDropDownList` | `2` |  |
| `sbHorizontal` | `0` |  |
| `sbVertical` | `1` |  |
| `sbsNone` | `0` |  |
| `sbsSingle` | `1` |  |
| `sbsSunken` | `2` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TComboBoxStyle = gui.stdctrls.TComboBoxStyle;
  TScrollBarKind = gui.stdctrls.TScrollBarKind;
  TStaticBorderStyle = gui.stdctrls.TStaticBorderStyle;
  TLabel = gui.stdctrls.TLabel;
  TButton = gui.stdctrls.TButton;
  TSplitButton = gui.stdctrls.TSplitButton;
  TCommandLink = gui.stdctrls.TCommandLink;
  TCheckBox = gui.stdctrls.TCheckBox;
  TRadioButton = gui.stdctrls.TRadioButton;
  TGroupBox = gui.stdctrls.TGroupBox;
  TEdit = gui.stdctrls.TEdit;
  TMemo = gui.stdctrls.TMemo;
  TListBox = gui.stdctrls.TListBox;
  TComboBox = gui.stdctrls.TComboBox;
  TScrollBar = gui.stdctrls.TScrollBar;
  TStaticText = gui.stdctrls.TStaticText;
```

---

## Unit `Buttons`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 11 | **Vars**: 0 | **Routines**: 0 | **Source**: `Buttons.pas`
- **Uses**: `gui.buttons`

> Delphi Compatibility Facade - Buttons (TBitBtn, TSpeedButton, TBitBtnKind)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `bkCustom` | `0` |  |
| `bkOK` | `1` |  |
| `bkCancel` | `2` |  |
| `bkHelp` | `3` |  |
| `bkYes` | `4` |  |
| `bkNo` | `5` |  |
| `bkClose` | `6` |  |
| `bkAbort` | `7` |  |
| `bkRetry` | `8` |  |
| `bkIgnore` | `9` |  |
| `bkAll` | `10` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TBitBtnKind = gui.buttons.TBitBtnKind;
  TBitBtn = gui.buttons.TBitBtn;
  TSpeedButton = gui.buttons.TSpeedButton;
```

---

## Unit `Menus`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Menus.pas`
- **Uses**: `gui.menus`

> Delphi Compatibility Facade - Menus (TMenuItem, TMainMenu, TPopupMenu)

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TMenuItem = gui.menus.TMenuItem;
  TMainMenu = gui.menus.TMainMenu;
  TPopupMenu = gui.menus.TPopupMenu;
```

---

## Unit `ActnList`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `ActnList.pas`
- **Uses**: `gui.actnlist`

> Delphi Compatibility Facade - ActnList (TAction, TActionList)

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TAction = gui.actnlist.TAction;
  TActionList = gui.actnlist.TActionList;
```

---

## Unit `Mask`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Mask.pas`
- **Uses**: `gui.mask`

> Delphi Compatibility Facade - Mask (TMaskEdit)

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TMaskEdit = gui.mask.TMaskEdit;
```

---

## Unit `Printers`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 2 | **Vars**: 0 | **Routines**: 1 | **Source**: `Printers.pas`
- **Uses**: `gui.printers`

> Delphi Compatibility Facade - Printers (TPrinter, Printer)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `poPortrait` | `0` |  |
| `poLandscape` | `1` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TPrinterOrientation = gui.printers.TPrinterOrientation;
  TPrinter = gui.printers.TPrinter;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function Printer(): TPrinter;` | `Res := Printer();` | *(L19)* |

---

## Unit `IniFiles`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `IniFiles.pas`
- **Uses**: `gui.inifiles`

> Delphi Compatibility Facade - IniFiles (TCustomIniFile, TIniFile, TMemIniFile)

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TCustomIniFile = gui.inifiles.TCustomIniFile;
  TIniFile = gui.inifiles.TIniFile;
  TMemIniFile = gui.inifiles.TMemIniFile;
```

---

## Unit `Registry`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 7 | **Vars**: 0 | **Routines**: 0 | **Source**: `Registry.pas`
- **Uses**: `gui.registry`

> Delphi Compatibility Facade - Registry (TRegistry, KEY_* constants)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `KEY_QUERY_VALUE` | `1` |  |
| `KEY_SET_VALUE` | `2` |  |
| `KEY_CREATE_SUB_KEY` | `4` |  |
| `KEY_ENUMERATE_SUB_KEYS` | `8` |  |
| `KEY_READ` | `131097` |  |
| `KEY_WRITE` | `131078` |  |
| `KEY_ALL_ACCESS` | `983103` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TRegistry = gui.registry.TRegistry;
```

---

## Unit `ShellAPI`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `ShellAPI.pas`
- **Uses**: `gui.shell`

> Delphi Compatibility Facade - ShellAPI (ShellOpen, Tray constants)

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function ShellOpen(const AFile: string; const AParams: string = <default>; const ADir: string = <default>): Boolean;` | `Res := ShellOpen('...', '...', '...');` | *(L11)* |

---

## Unit `ExtCtrls`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 22 | **Consts**: 14 | **Vars**: 0 | **Routines**: 0 | **Source**: `ExtCtrls.pas`
- **Uses**: `gui.extctrls,gui.shell`

> Delphi Compatibility Facade - ExtCtrls (TPanel, TTimer, TSplitter, TImage, TShape, TBevel, TRadioGroup, TCheckListBox, TLabeledEdit, TScrollBox, TPaintBox, TColorBox, TStackPanel, TFlowPanel, TGridPanel, TCardPanel)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `bsBox` | `0` |  |
| `bsFrame` | `1` |  |
| `bsTopLine` | `2` |  |
| `bsBottomLine` | `3` |  |
| `bsLeftLine` | `4` |  |
| `bsRightLine` | `5` |  |
| `stRectangle` | `0` |  |
| `stSquare` | `1` |  |
| `stRoundRect` | `2` |  |
| `stRoundSquare` | `3` |  |
| `stEllipse` | `4` |  |
| `stCircle` | `5` |  |
| `lpAbove` | `0` |  |
| `lpLeft` | `1` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TBevelShape = gui.extctrls.TBevelShape;
  TShapeType = gui.extctrls.TShapeType;
  TLabelPosition = gui.extctrls.TLabelPosition;
  TStackOrientation = gui.extctrls.TStackOrientation;
  TPanel = gui.extctrls.TPanel;
  TStackPanel = gui.extctrls.TStackPanel;
  TFlowPanel = gui.extctrls.TFlowPanel;
  TGridPanel = gui.extctrls.TGridPanel;
  TCardPanel = gui.extctrls.TCardPanel;
  TCollapsiblePanel = gui.extctrls.TCollapsiblePanel;
  TPaintBox = gui.extctrls.TPaintBox;
  TTimer = gui.extctrls.TTimer;
  TSplitter = gui.extctrls.TSplitter;
  TRadioGroup = gui.extctrls.TRadioGroup;
  TCheckListBox = gui.extctrls.TCheckListBox;
  TBevel = gui.extctrls.TBevel;
  TShape = gui.extctrls.TShape;
  TLabeledEdit = gui.extctrls.TLabeledEdit;
  TScrollBox = gui.extctrls.TScrollBox;
  TImage = gui.extctrls.TImage;
  TColorBox = gui.extctrls.TColorBox;
  TTrayIcon = gui.shell.TTrayIcon;
```

---

## Unit `ComCtrls`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 29 | **Consts**: 5 | **Vars**: 0 | **Routines**: 0 | **Source**: `ComCtrls.pas`
- **Uses**: `gui.comctrls`

> Delphi Compatibility Facade - ComCtrls (TPageControl, TTabSheet, TListView, TTreeView, TProgressBar, TTrackBar, TStatusBar, TToolBar, TRichEdit, TDateTimePicker, TMonthCalendar, TUpDown, TSpinEdit, THotKey, TImageList, TTabControl, THeaderControl, TToolTip, TComboBoxEx, TReBar, TPager)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `tbsButton` | `0` |  |
| `tbsCheck` | `1` |  |
| `tbsSeparator` | `2` |  |
| `dtkDate` | `0` |  |
| `dtkTime` | `1` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TToolButtonStyle = gui.comctrls.TToolButtonStyle;
  TDateTimeKind = gui.comctrls.TDateTimeKind;
  TLvColumnClickEvent = gui.comctrls.TLvColumnClickEvent;
  TLvDataEvent = gui.comctrls.TLvDataEvent;
  TLvCustomDrawEvent = gui.comctrls.TLvCustomDrawEvent;
  TTabSheet = gui.comctrls.TTabSheet;
  TPageControl = gui.comctrls.TPageControl;
  TListView = gui.comctrls.TListView;
  TTreeView = gui.comctrls.TTreeView;
  TProgressBar = gui.comctrls.TProgressBar;
  TTrackBar = gui.comctrls.TTrackBar;
  TStatusBar = gui.comctrls.TStatusBar;
  TToolButton = gui.comctrls.TToolButton;
  TToolBar = gui.comctrls.TToolBar;
  TUpDown = gui.comctrls.TUpDown;
  TSpinEdit = gui.comctrls.TSpinEdit;
  TDateTimePicker = gui.comctrls.TDateTimePicker;
  TMonthCalendar = gui.comctrls.TMonthCalendar;
  TRichEdit = gui.comctrls.TRichEdit;
  THotKey = gui.comctrls.THotKey;
  TLinkLabel = gui.comctrls.TLinkLabel;
  TImageList = gui.comctrls.TImageList;
  TTabControl = gui.comctrls.TTabControl;
  THeaderControl = gui.comctrls.THeaderControl;
  TToolTip = gui.comctrls.TToolTip;
  TIPAddressEdit = gui.comctrls.TIPAddressEdit;
  TComboBoxEx = gui.comctrls.TComboBoxEx;
  TReBar = gui.comctrls.TReBar;
  TPager = gui.comctrls.TPager;
```

---

## Unit `Grids`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 11 | **Consts**: 5 | **Vars**: 0 | **Routines**: 0 | **Source**: `Grids.pas`
- **Uses**: `gui.grids`

> Delphi Compatibility Facade - Grids (TDrawGrid, TStringGrid, TValueListEditor)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `gdSelected` | `0` |  |
| `gdFocused` | `1` |  |
| `gdFixed` | `2` |  |
| `goEditing` | `0` |  |
| `goAlwaysShowEditor` | `1` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TGridSelectCellEvent = gui.grids.TGridSelectCellEvent;
  TGridDrawState = gui.grids.TGridDrawState;
  TGridDrawStates = gui.grids.TGridDrawStates;
  TDrawCellEvent = gui.grids.TDrawCellEvent;
  TGridOption = gui.grids.TGridOption;
  TGridOptions = gui.grids.TGridOptions;
  TSetEditEvent = gui.grids.TSetEditEvent;
  TValidateCellEvent = gui.grids.TValidateCellEvent;
  TDrawGrid = gui.grids.TDrawGrid;
  TStringGrid = gui.grids.TStringGrid;
  TValueListEditor = gui.grids.TValueListEditor;
```

---

## Unit `Forms`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 17 | **Consts**: 11 | **Vars**: 2 | **Routines**: 0 | **Source**: `Forms.pas`
- **Uses**: `gui.forms`

> Delphi Compatibility Facade - Forms (TForm, TFrame, TApplication, TScreen, Application, Screen)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `poDesigned` | `0` |  |
| `poScreenCenter` | `1` |  |
| `poMainFormCenter` | `2` |  |
| `poDesktopCenter` | `3` |  |
| `bsSizeable` | `0` |  |
| `bsDialog` | `1` |  |
| `wsNormal` | `0` |  |
| `wsMinimized` | `1` |  |
| `wsMaximized` | `2` |  |
| `fsNormal` | `0` |  |
| `fsStayOnTop` | `1` |  |

### Biến toàn cục (`var`)
| Tên | Kiểu | Mô tả |
|---|---|---|
| `Application` | `TApplication` |  |
| `Screen` | `TScreen` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TCloseAction = (caNone, caHide, caFree, caMinimize);
  TFormPosition = gui.forms.TFormPosition;
  TPosition = gui.forms.TPosition;
  TFormBorderStyle = gui.forms.TFormBorderStyle;
  TBorderStyle = gui.forms.TBorderStyle;
  TFormWindowState = gui.forms.TFormWindowState;
  TWindowState = gui.forms.TWindowState;
  TFormStyle = gui.forms.TFormStyle;
  TDpiChangedEvent = gui.forms.TDpiChangedEvent;
  TIdleEvent = gui.forms.TIdleEvent;
  TExceptionEvent = gui.forms.TExceptionEvent;
  TAppHintEvent = gui.forms.TAppHintEvent;
  TScreen = gui.forms.TScreen;
  TForm = gui.forms.TForm;
  TFrame = gui.forms.TFrame;
  TApplicationEvents = gui.forms.TApplicationEvents;
  TApplication = gui.forms.TApplication;
```

---

## Unit `Dialogs`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 22 | **Consts**: 13 | **Vars**: 0 | **Routines**: 5 | **Source**: `Dialogs.pas`
- **Uses**: `gui.dialogs,gui.forms`

> Delphi Compatibility Facade - Dialogs (ShowMessage, MessageDlg, InputQuery, InputBox, Common Dialogs)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `mtInformation` | `0` |  |
| `mtWarning` | `1` |  |
| `mtError` | `2` |  |
| `mtConfirmation` | `3` |  |
| `mbOk` | `0` |  |
| `mbCancel` | `1` |  |
| `mbYes` | `2` |  |
| `mbNo` | `3` |  |
| `frMatchCase` | `0` |  |
| `frWholeWord` | `1` |  |
| `frFindNext` | `2` |  |
| `frReplace` | `3` |  |
| `frReplaceAll` | `4` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TMsgDlgType = gui.dialogs.TMsgDlgType;
  TMsgDlgBtn = gui.dialogs.TMsgDlgBtn;
  TMsgDlgButtons = gui.dialogs.TMsgDlgButtons;
  TCommonDialog = gui.dialogs.TCommonDialog;
  TOpenDialog = gui.dialogs.TOpenDialog;
  TSaveDialog = gui.dialogs.TSaveDialog;
  TOpenPictureDialog = gui.dialogs.TOpenPictureDialog;
  TSavePictureDialog = gui.dialogs.TSavePictureDialog;
  TPrinterSetupDialog = gui.dialogs.TPrinterSetupDialog;
  TColorDialog = gui.dialogs.TColorDialog;
  TFontDialog = gui.dialogs.TFontDialog;
  TClipboard = gui.dialogs.TClipboard;
  TTaskDialogIcon = gui.dialogs.TTaskDialogIcon;
  TTaskDialogBtn = gui.dialogs.TTaskDialogBtn;
  TTaskDialogButtons = gui.dialogs.TTaskDialogButtons;
  TTaskDialog = gui.dialogs.TTaskDialog;
  TFindOption = gui.dialogs.TFindOption;
  TFindOptions = gui.dialogs.TFindOptions;
  TFindDialog = gui.dialogs.TFindDialog;
  TReplaceDialog = gui.dialogs.TReplaceDialog;
  TPrintDialog = gui.dialogs.TPrintDialog;
  TPageSetupDialog = gui.dialogs.TPageSetupDialog;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure ShowMessage(const AMsg: string);` | `ShowMessage('...');` | *(L53)* |
| `function MessageDlg(const AMsg: string; ADlgType: TMsgDlgType; AButtons: TMsgDlgButtons): Int32;` | `Res := MessageDlg('...', AADlgType, AAButtons);` | *(L54)* |
| `function SelectDirectory(const ACaption: string; var ADirectory: string): Boolean;` | `Res := SelectDirectory('...', OutADirectory);` | *(L56)* |
| `function InputQuery(const ACaption: string; const APrompt: string; var AValue: string): Boolean;` | `Res := InputQuery('...', '...', OutAValue);` | *(L57)* |
| `function InputBox(const ACaption: string; const APrompt: string; const ADefault: string): string;` | `Res := InputBox('...', '...', '...');` | *(L58)* |

---

## Unit `Data.DB`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 12 | **Consts**: 10 | **Vars**: 0 | **Routines**: 0 | **Source**: `Data.DB.pas`
- **Uses**: `db.core,db.mem,db.sqlite`

> Delphi Compatibility Facade - Data.DB (EDatabaseError, TField, TDataSet, TDataSource, TDataLink, TMemDataset, TSqliteDataset)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `ftString` | `0` |  |
| `ftInteger` | `1` |  |
| `ftInt64` | `2` |  |
| `ftFloat` | `3` |  |
| `ftBoolean` | `4` |  |
| `ftDateTime` | `5` |  |
| `dsInactive` | `0` |  |
| `dsBrowse` | `1` |  |
| `dsEdit` | `2` |  |
| `dsInsert` | `3` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  EDatabaseError = db.core.EDatabaseError;
  TFieldType = db.core.TFieldType;
  TDataSetState = db.core.TDataSetState;
  TDataEvent = db.core.TDataEvent;
  TDataSetNotifyEvent = db.core.TDataSetNotifyEvent;
  TFieldChangeEvent = db.core.TFieldChangeEvent;
  TField = db.core.TField;
  TDataLink = db.core.TDataLink;
  TDataSet = db.core.TDataSet;
  TDataSource = db.core.TDataSource;
  TMemDataset = db.mem.TMemDataset;
  TSqliteDataset = db.sqlite.TSqliteDataset;
```

---

## Unit `DBCtrls`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 6 | **Consts**: 10 | **Vars**: 0 | **Routines**: 0 | **Source**: `DBCtrls.pas`
- **Uses**: `db.controls`

> Delphi Compatibility Facade - DBCtrls (TDBEdit, TDBComboBox, TDBNavigator, TDBNavButtonKind)

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `nbFirst` | `0` |  |
| `nbPrior` | `1` |  |
| `nbNext` | `2` |  |
| `nbLast` | `3` |  |
| `nbInsert` | `4` |  |
| `nbDelete` | `5` |  |
| `nbEdit` | `6` |  |
| `nbPost` | `7` |  |
| `nbCancel` | `8` |  |
| `nbRefresh` | `9` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TDBNavButtonKind = db.controls.TDBNavButtonKind;
  TDBNavButtons = db.controls.TDBNavButtons;
  TDBNavClickEvent = db.controls.TDBNavClickEvent;
  TDBEdit = db.controls.TDBEdit;
  TDBComboBox = db.controls.TDBComboBox;
  TDBNavigator = db.controls.TDBNavigator;
```

---

## Unit `DBGrids`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `DBGrids.pas`
- **Uses**: `db.controls`

> Delphi Compatibility Facade - DBGrids (TDBGrid, TDBGridColumn)

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TDBGridColumn = db.controls.TDBGridColumn;
  TDBGrid = db.controls.TDBGrid;
```

---

## Unit `Winapi.Windows`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 18 | **Consts**: 22 | **Vars**: 0 | **Routines**: 0 | **Source**: `Winapi.Windows.pas`
- **Uses**: `ClassicPascalTypes,gui.win32`

> Delphi XE/2010+ Dotted Facade - Winapi.Windows

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `MB_OK` | `0` |  |
| `MB_OKCANCEL` | `1` |  |
| `MB_YESNO` | `4` |  |
| `MB_YESNOCANCEL` | `3` |  |
| `MB_ICONERROR` | `16` |  |
| `MB_ICONQUESTION` | `32` |  |
| `MB_ICONWARNING` | `48` |  |
| `MB_ICONINFORMATION` | `64` |  |
| `IDOK` | `1` |  |
| `IDCANCEL` | `2` |  |
| `IDYES` | `6` |  |
| `IDNO` | `7` |  |
| `VK_RETURN` | `13` |  |
| `VK_ESCAPE` | `27` |  |
| `VK_F1` | `112` |  |
| `VK_F5` | `116` |  |
| `VK_F7` | `118` |  |
| `VK_F8` | `119` |  |
| `VK_F9` | `120` |  |
| `VK_F12` | `123` |  |
| `SW_HIDE` | `0` |  |
| `SW_SHOW` | `5` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  HWND = Pointer;
  HDC = Pointer;
  HICON = Pointer;
  HFONT = Pointer;
  HBRUSH = Pointer;
  HBITMAP = Pointer;
  THandle = Pointer;
  DWORD = UInt32;
  BOOL = Int32;
  WPARAM = UInt64;
  LPARAM = Int64;
  LRESULT = Int64;
  COLORREF = UInt32;
  TPoint = gui.win32.TPoint;
  TRect = gui.win32.TRect;
  PRect = gui.win32.PRect;
  TMinMaxInfo = gui.win32.TMinMaxInfo;
  TMsg = gui.win32.TMsg;
```

---

## Unit `System.Types`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 4 | **Consts**: 0 | **Vars**: 0 | **Routines**: 5 | **Source**: `System.Types.pas`
- **Uses**: `gui.win32`

> Delphi XE/2010+ Dotted Facade - System.Types

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TPoint = gui.win32.TPoint;
  TRect = gui.win32.TRect;
  PRect = gui.win32.PRect;
```

#### record `TSize` *(line 16)*

```pascal
  TSize = record
    public cx: Int32;
    public cy: Int32;
  end;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function Point(AX: Int32; AY: Int32): TPoint;` | `Res := Point(0, 0);` | *(L21)* |
| `function Rect(ALeft: Int32; ATop: Int32; ARight: Int32; ABottom: Int32): TRect;` | `Res := Rect(0, 0, 0, 0);` | *(L22)* |
| `function PtInRect(const ARect: TRect; const APt: TPoint): Boolean;` | `Res := PtInRect(AARect, AAPt);` | *(L23)* |
| `function RectWidth(const ARect: TRect): Int32;` | `Res := RectWidth(AARect);` | *(L24)* |
| `function RectHeight(const ARect: TRect): Int32;` | `Res := RectHeight(AARect);` | *(L25)* |

---

## Unit `System.UITypes`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 9 | **Vars**: 0 | **Routines**: 0 | **Source**: `System.UITypes.pas`
- **Uses**: `gui.classes,gui.graphics,gui.controls,gui.dialogs`

> Delphi XE/2010+ Dotted Facade - System.UITypes

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `mrNone` | `0` |  |
| `mrOk` | `1` |  |
| `mrCancel` | `2` |  |
| `mrAbort` | `3` |  |
| `mrRetry` | `4` |  |
| `mrIgnore` | `5` |  |
| `mrYes` | `6` |  |
| `mrNo` | `7` |  |
| `mrAll` | `8` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TColor = gui.graphics.TColor;
  TFontStyle = gui.graphics.TFontStyle;
  TFontStyles = gui.graphics.TFontStyles;
  TMsgDlgType = gui.dialogs.TMsgDlgType;
  TMsgDlgBtn = gui.dialogs.TMsgDlgBtn;
  TMsgDlgButtons = gui.dialogs.TMsgDlgButtons;
  TMouseButton = gui.classes.TMouseButton;
  TAnchorKind = gui.controls.TAnchorKind;
  TAnchors = gui.controls.TAnchors;
```

---

## Unit `Vcl.Graphics`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 9 | **Consts**: 26 | **Vars**: 0 | **Routines**: 1 | **Source**: `Vcl.Graphics.pas`
- **Uses**: `gui.graphics`

> Delphi XE/2010+ Dotted Facade - Vcl.Graphics

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `clBlack` | `0` |  |
| `clMaroon` | `128` |  |
| `clGreen` | `32768` |  |
| `clOlive` | `32896` |  |
| `clNavy` | `8388608` |  |
| `clPurple` | `8388736` |  |
| `clTeal` | `8421376` |  |
| `clGray` | `8421504` |  |
| `clSilver` | `12632256` |  |
| `clRed` | `255` |  |
| `clLime` | `65280` |  |
| `clYellow` | `65535` |  |
| `clBlue` | `16711680` |  |
| `clFuchsia` | `16711935` |  |
| `clAqua` | `16776960` |  |
| `clWhite` | `16777215` |  |
| `clBtnFace` | `15790320` |  |
| `clWindow` | `16777215` |  |
| `clHighlight` | `14120960` |  |
| `fsBold` | `0` |  |
| `fsItalic` | `1` |  |
| `fsUnderline` | `2` |  |
| `fsStrikeOut` | `3` |  |
| `psSolid` | `0` |  |
| `psDash` | `1` |  |
| `psDot` | `2` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TColor = gui.graphics.TColor;
  TFontStyle = gui.graphics.TFontStyle;
  TFontStyles = gui.graphics.TFontStyles;
  TPenStyle = gui.graphics.TPenStyle;
  TFont = gui.graphics.TFont;
  TPen = gui.graphics.TPen;
  TBrush = gui.graphics.TBrush;
  TCanvas = gui.graphics.TCanvas;
  TBitmap = gui.graphics.TBitmap;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function RGB(R: UInt8; G: UInt8; B: UInt8): TColor;` | `Res := RGB(0, 0, 0);` | *(L50)* |

---

## Unit `Vcl.Controls`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 17 | **Consts**: 32 | **Vars**: 0 | **Routines**: 0 | **Source**: `Vcl.Controls.pas`
- **Uses**: `gui.classes,gui.controls`

> Delphi XE/2010+ Dotted Facade - Vcl.Controls

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `mrNone` | `0` |  |
| `mrOk` | `1` |  |
| `mrCancel` | `2` |  |
| `mrAbort` | `3` |  |
| `mrRetry` | `4` |  |
| `mrIgnore` | `5` |  |
| `mrYes` | `6` |  |
| `mrNo` | `7` |  |
| `mrAll` | `8` |  |
| `alNone` | `0` |  |
| `alTop` | `1` |  |
| `alBottom` | `2` |  |
| `alLeft` | `3` |  |
| `alRight` | `4` |  |
| `alClient` | `5` |  |
| `akLeft` | `0` |  |
| `akTop` | `1` |  |
| `akRight` | `2` |  |
| `akBottom` | `3` |  |
| `crDefault` | `0` |  |
| `crArrow` | `1` |  |
| `crIBeam` | `2` |  |
| `crWait` | `3` |  |
| `crCross` | `4` |  |
| `crHandPoint` | `5` |  |
| `crSizeAll` | `6` |  |
| `crNo` | `7` |  |
| `crSizeWE` | `8` |  |
| `crSizeNS` | `9` |  |
| `mbLeft` | `0` |  |
| `mbRight` | `1` |  |
| `mbMiddle` | `2` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TAlign = gui.controls.TAlign;
  TAnchorKind = gui.controls.TAnchorKind;
  TAnchors = gui.controls.TAnchors;
  TCursor = gui.controls.TCursor;
  TModalResult = Int32;
  TSizeConstraints = gui.controls.TSizeConstraints;
  TControl = gui.controls.TControl;
  TWinControl = gui.controls.TWinControl;
  TMouseButton = gui.classes.TMouseButton;
  TShiftStateItem = gui.classes.TShiftStateItem;
  TShiftState = gui.classes.TShiftState;
  TMouseEvent = gui.classes.TMouseEvent;
  TMouseMoveEvent = gui.classes.TMouseMoveEvent;
  TMouseWheelEvent = gui.classes.TMouseWheelEvent;
  TKeyEvent = gui.classes.TKeyEvent;
  TNotifyEvent = gui.classes.TNotifyEvent;
  TCloseQueryEvent = gui.classes.TCloseQueryEvent;
```

---

## Unit `Vcl.StdCtrls`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 16 | **Consts**: 8 | **Vars**: 0 | **Routines**: 0 | **Source**: `Vcl.StdCtrls.pas`
- **Uses**: `gui.stdctrls`

> Delphi XE/2010+ Dotted Facade - Vcl.StdCtrls

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `csDropDown` | `0` |  |
| `csSimple` | `1` |  |
| `csDropDownList` | `2` |  |
| `sbHorizontal` | `0` |  |
| `sbVertical` | `1` |  |
| `sbsNone` | `0` |  |
| `sbsSingle` | `1` |  |
| `sbsSunken` | `2` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TComboBoxStyle = gui.stdctrls.TComboBoxStyle;
  TScrollBarKind = gui.stdctrls.TScrollBarKind;
  TStaticBorderStyle = gui.stdctrls.TStaticBorderStyle;
  TLabel = gui.stdctrls.TLabel;
  TButton = gui.stdctrls.TButton;
  TSplitButton = gui.stdctrls.TSplitButton;
  TCommandLink = gui.stdctrls.TCommandLink;
  TCheckBox = gui.stdctrls.TCheckBox;
  TRadioButton = gui.stdctrls.TRadioButton;
  TGroupBox = gui.stdctrls.TGroupBox;
  TEdit = gui.stdctrls.TEdit;
  TMemo = gui.stdctrls.TMemo;
  TListBox = gui.stdctrls.TListBox;
  TComboBox = gui.stdctrls.TComboBox;
  TScrollBar = gui.stdctrls.TScrollBar;
  TStaticText = gui.stdctrls.TStaticText;
```

---

## Unit `Vcl.Buttons`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 11 | **Vars**: 0 | **Routines**: 0 | **Source**: `Vcl.Buttons.pas`
- **Uses**: `gui.buttons`

> Delphi XE/2010+ Dotted Facade - Vcl.Buttons

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `bkCustom` | `0` |  |
| `bkOK` | `1` |  |
| `bkCancel` | `2` |  |
| `bkHelp` | `3` |  |
| `bkYes` | `4` |  |
| `bkNo` | `5` |  |
| `bkClose` | `6` |  |
| `bkAbort` | `7` |  |
| `bkRetry` | `8` |  |
| `bkIgnore` | `9` |  |
| `bkAll` | `10` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TBitBtnKind = gui.buttons.TBitBtnKind;
  TBitBtn = gui.buttons.TBitBtn;
  TSpeedButton = gui.buttons.TSpeedButton;
```

---

## Unit `Vcl.Menus`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Vcl.Menus.pas`
- **Uses**: `gui.menus`

> Delphi XE/2010+ Dotted Facade - Vcl.Menus

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TMenuItem = gui.menus.TMenuItem;
  TMainMenu = gui.menus.TMainMenu;
  TPopupMenu = gui.menus.TPopupMenu;
```

---

## Unit `Vcl.ActnList`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Vcl.ActnList.pas`
- **Uses**: `gui.actnlist`

> Delphi XE/2010+ Dotted Facade - Vcl.ActnList

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TAction = gui.actnlist.TAction;
  TActionList = gui.actnlist.TActionList;
```

---

## Unit `Vcl.Mask`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Vcl.Mask.pas`
- **Uses**: `gui.mask`

> Delphi XE/2010+ Dotted Facade - Vcl.Mask

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TMaskEdit = gui.mask.TMaskEdit;
```

---

## Unit `Vcl.Printers`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 2 | **Vars**: 0 | **Routines**: 1 | **Source**: `Vcl.Printers.pas`
- **Uses**: `gui.printers`

> Delphi XE/2010+ Dotted Facade - Vcl.Printers

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `poPortrait` | `0` |  |
| `poLandscape` | `1` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TPrinterOrientation = gui.printers.TPrinterOrientation;
  TPrinter = gui.printers.TPrinter;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function Printer(): TPrinter;` | `Res := Printer();` | *(L19)* |

---

## Unit `System.IniFiles`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 3 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `System.IniFiles.pas`
- **Uses**: `gui.inifiles`

> Delphi XE/2010+ Dotted Facade - System.IniFiles

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TCustomIniFile = gui.inifiles.TCustomIniFile;
  TIniFile = gui.inifiles.TIniFile;
  TMemIniFile = gui.inifiles.TMemIniFile;
```

---

## Unit `System.Win.Registry`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 1 | **Consts**: 7 | **Vars**: 0 | **Routines**: 0 | **Source**: `System.Win.Registry.pas`
- **Uses**: `gui.registry`

> Delphi XE/2010+ Dotted Facade - System.Win.Registry

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `KEY_QUERY_VALUE` | `1` |  |
| `KEY_SET_VALUE` | `2` |  |
| `KEY_CREATE_SUB_KEY` | `4` |  |
| `KEY_ENUMERATE_SUB_KEYS` | `8` |  |
| `KEY_READ` | `131097` |  |
| `KEY_WRITE` | `131078` |  |
| `KEY_ALL_ACCESS` | `983103` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TRegistry = gui.registry.TRegistry;
```

---

## Unit `Winapi.ShellAPI`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 0 | **Consts**: 0 | **Vars**: 0 | **Routines**: 1 | **Source**: `Winapi.ShellAPI.pas`
- **Uses**: `gui.shell`

> Delphi XE/2010+ Dotted Facade - Winapi.ShellAPI

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `function ShellOpen(const AFile: string; const AParams: string = <default>; const ADir: string = <default>): Boolean;` | `Res := ShellOpen('...', '...', '...');` | *(L11)* |

---

## Unit `Vcl.ExtCtrls`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 22 | **Consts**: 14 | **Vars**: 0 | **Routines**: 0 | **Source**: `Vcl.ExtCtrls.pas`
- **Uses**: `gui.extctrls,gui.shell`

> Delphi XE/2010+ Dotted Facade - Vcl.ExtCtrls

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `bsBox` | `0` |  |
| `bsFrame` | `1` |  |
| `bsTopLine` | `2` |  |
| `bsBottomLine` | `3` |  |
| `bsLeftLine` | `4` |  |
| `bsRightLine` | `5` |  |
| `stRectangle` | `0` |  |
| `stSquare` | `1` |  |
| `stRoundRect` | `2` |  |
| `stRoundSquare` | `3` |  |
| `stEllipse` | `4` |  |
| `stCircle` | `5` |  |
| `lpAbove` | `0` |  |
| `lpLeft` | `1` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TBevelShape = gui.extctrls.TBevelShape;
  TShapeType = gui.extctrls.TShapeType;
  TLabelPosition = gui.extctrls.TLabelPosition;
  TStackOrientation = gui.extctrls.TStackOrientation;
  TPanel = gui.extctrls.TPanel;
  TStackPanel = gui.extctrls.TStackPanel;
  TFlowPanel = gui.extctrls.TFlowPanel;
  TGridPanel = gui.extctrls.TGridPanel;
  TCardPanel = gui.extctrls.TCardPanel;
  TCollapsiblePanel = gui.extctrls.TCollapsiblePanel;
  TPaintBox = gui.extctrls.TPaintBox;
  TTimer = gui.extctrls.TTimer;
  TSplitter = gui.extctrls.TSplitter;
  TRadioGroup = gui.extctrls.TRadioGroup;
  TCheckListBox = gui.extctrls.TCheckListBox;
  TBevel = gui.extctrls.TBevel;
  TShape = gui.extctrls.TShape;
  TLabeledEdit = gui.extctrls.TLabeledEdit;
  TScrollBox = gui.extctrls.TScrollBox;
  TImage = gui.extctrls.TImage;
  TColorBox = gui.extctrls.TColorBox;
  TTrayIcon = gui.shell.TTrayIcon;
```

---

## Unit `Vcl.ComCtrls`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 29 | **Consts**: 5 | **Vars**: 0 | **Routines**: 0 | **Source**: `Vcl.ComCtrls.pas`
- **Uses**: `gui.comctrls`

> Delphi XE/2010+ Dotted Facade - Vcl.ComCtrls

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `tbsButton` | `0` |  |
| `tbsCheck` | `1` |  |
| `tbsSeparator` | `2` |  |
| `dtkDate` | `0` |  |
| `dtkTime` | `1` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TToolButtonStyle = gui.comctrls.TToolButtonStyle;
  TDateTimeKind = gui.comctrls.TDateTimeKind;
  TLvColumnClickEvent = gui.comctrls.TLvColumnClickEvent;
  TLvDataEvent = gui.comctrls.TLvDataEvent;
  TLvCustomDrawEvent = gui.comctrls.TLvCustomDrawEvent;
  TTabSheet = gui.comctrls.TTabSheet;
  TPageControl = gui.comctrls.TPageControl;
  TListView = gui.comctrls.TListView;
  TTreeView = gui.comctrls.TTreeView;
  TProgressBar = gui.comctrls.TProgressBar;
  TTrackBar = gui.comctrls.TTrackBar;
  TStatusBar = gui.comctrls.TStatusBar;
  TToolButton = gui.comctrls.TToolButton;
  TToolBar = gui.comctrls.TToolBar;
  TUpDown = gui.comctrls.TUpDown;
  TSpinEdit = gui.comctrls.TSpinEdit;
  TDateTimePicker = gui.comctrls.TDateTimePicker;
  TMonthCalendar = gui.comctrls.TMonthCalendar;
  TRichEdit = gui.comctrls.TRichEdit;
  THotKey = gui.comctrls.THotKey;
  TLinkLabel = gui.comctrls.TLinkLabel;
  TImageList = gui.comctrls.TImageList;
  TTabControl = gui.comctrls.TTabControl;
  THeaderControl = gui.comctrls.THeaderControl;
  TToolTip = gui.comctrls.TToolTip;
  TIPAddressEdit = gui.comctrls.TIPAddressEdit;
  TComboBoxEx = gui.comctrls.TComboBoxEx;
  TReBar = gui.comctrls.TReBar;
  TPager = gui.comctrls.TPager;
```

---

## Unit `Vcl.Grids`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 11 | **Consts**: 5 | **Vars**: 0 | **Routines**: 0 | **Source**: `Vcl.Grids.pas`
- **Uses**: `gui.grids`

> Delphi XE/2010+ Dotted Facade - Vcl.Grids

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `gdSelected` | `0` |  |
| `gdFocused` | `1` |  |
| `gdFixed` | `2` |  |
| `goEditing` | `0` |  |
| `goAlwaysShowEditor` | `1` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TGridSelectCellEvent = gui.grids.TGridSelectCellEvent;
  TGridDrawState = gui.grids.TGridDrawState;
  TGridDrawStates = gui.grids.TGridDrawStates;
  TDrawCellEvent = gui.grids.TDrawCellEvent;
  TGridOption = gui.grids.TGridOption;
  TGridOptions = gui.grids.TGridOptions;
  TSetEditEvent = gui.grids.TSetEditEvent;
  TValidateCellEvent = gui.grids.TValidateCellEvent;
  TDrawGrid = gui.grids.TDrawGrid;
  TStringGrid = gui.grids.TStringGrid;
  TValueListEditor = gui.grids.TValueListEditor;
```

---

## Unit `Vcl.Forms`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 17 | **Consts**: 11 | **Vars**: 2 | **Routines**: 0 | **Source**: `Vcl.Forms.pas`
- **Uses**: `gui.forms`

> Delphi XE/2010+ Dotted Facade - Vcl.Forms

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `poDesigned` | `0` |  |
| `poScreenCenter` | `1` |  |
| `poMainFormCenter` | `2` |  |
| `poDesktopCenter` | `3` |  |
| `bsSizeable` | `0` |  |
| `bsDialog` | `1` |  |
| `wsNormal` | `0` |  |
| `wsMinimized` | `1` |  |
| `wsMaximized` | `2` |  |
| `fsNormal` | `0` |  |
| `fsStayOnTop` | `1` |  |

### Biến toàn cục (`var`)
| Tên | Kiểu | Mô tả |
|---|---|---|
| `Application` | `TApplication` |  |
| `Screen` | `TScreen` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TCloseAction = (caNone, caHide, caFree, caMinimize);
  TFormPosition = gui.forms.TFormPosition;
  TPosition = gui.forms.TPosition;
  TFormBorderStyle = gui.forms.TFormBorderStyle;
  TBorderStyle = gui.forms.TBorderStyle;
  TFormWindowState = gui.forms.TFormWindowState;
  TWindowState = gui.forms.TWindowState;
  TFormStyle = gui.forms.TFormStyle;
  TDpiChangedEvent = gui.forms.TDpiChangedEvent;
  TIdleEvent = gui.forms.TIdleEvent;
  TExceptionEvent = gui.forms.TExceptionEvent;
  TAppHintEvent = gui.forms.TAppHintEvent;
  TScreen = gui.forms.TScreen;
  TForm = gui.forms.TForm;
  TFrame = gui.forms.TFrame;
  TApplicationEvents = gui.forms.TApplicationEvents;
  TApplication = gui.forms.TApplication;
```

---

## Unit `Vcl.Dialogs`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 22 | **Consts**: 13 | **Vars**: 0 | **Routines**: 5 | **Source**: `Vcl.Dialogs.pas`
- **Uses**: `gui.dialogs,gui.forms`

> Delphi XE/2010+ Dotted Facade - Vcl.Dialogs

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `mtInformation` | `0` |  |
| `mtWarning` | `1` |  |
| `mtError` | `2` |  |
| `mtConfirmation` | `3` |  |
| `mbOk` | `0` |  |
| `mbCancel` | `1` |  |
| `mbYes` | `2` |  |
| `mbNo` | `3` |  |
| `frMatchCase` | `0` |  |
| `frWholeWord` | `1` |  |
| `frFindNext` | `2` |  |
| `frReplace` | `3` |  |
| `frReplaceAll` | `4` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TMsgDlgType = gui.dialogs.TMsgDlgType;
  TMsgDlgBtn = gui.dialogs.TMsgDlgBtn;
  TMsgDlgButtons = gui.dialogs.TMsgDlgButtons;
  TCommonDialog = gui.dialogs.TCommonDialog;
  TOpenDialog = gui.dialogs.TOpenDialog;
  TSaveDialog = gui.dialogs.TSaveDialog;
  TOpenPictureDialog = gui.dialogs.TOpenPictureDialog;
  TSavePictureDialog = gui.dialogs.TSavePictureDialog;
  TPrinterSetupDialog = gui.dialogs.TPrinterSetupDialog;
  TColorDialog = gui.dialogs.TColorDialog;
  TFontDialog = gui.dialogs.TFontDialog;
  TClipboard = gui.dialogs.TClipboard;
  TTaskDialogIcon = gui.dialogs.TTaskDialogIcon;
  TTaskDialogBtn = gui.dialogs.TTaskDialogBtn;
  TTaskDialogButtons = gui.dialogs.TTaskDialogButtons;
  TTaskDialog = gui.dialogs.TTaskDialog;
  TFindOption = gui.dialogs.TFindOption;
  TFindOptions = gui.dialogs.TFindOptions;
  TFindDialog = gui.dialogs.TFindDialog;
  TReplaceDialog = gui.dialogs.TReplaceDialog;
  TPrintDialog = gui.dialogs.TPrintDialog;
  TPageSetupDialog = gui.dialogs.TPageSetupDialog;
```

### Hàm & Thủ tục (`routines`)
| Khai báo | Mẫu gọi nhanh | Mô tả |
|---|---|---|
| `procedure ShowMessage(const AMsg: string);` | `ShowMessage('...');` | *(L51)* |
| `function MessageDlg(const AMsg: string; ADlgType: TMsgDlgType; AButtons: TMsgDlgButtons): Int32;` | `Res := MessageDlg('...', AADlgType, AAButtons);` | *(L52)* |
| `function SelectDirectory(const ACaption: string; var ADirectory: string): Boolean;` | `Res := SelectDirectory('...', OutADirectory);` | *(L54)* |
| `function InputQuery(const ACaption: string; const APrompt: string; var AValue: string): Boolean;` | `Res := InputQuery('...', '...', OutAValue);` | *(L55)* |
| `function InputBox(const ACaption: string; const APrompt: string; const ADefault: string): string;` | `Res := InputBox('...', '...', '...');` | *(L56)* |

---

## Unit `Vcl.DBCtrls`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 6 | **Consts**: 10 | **Vars**: 0 | **Routines**: 0 | **Source**: `Vcl.DBCtrls.pas`
- **Uses**: `db.controls`

> Delphi XE/2010+ Dotted Facade - Vcl.DBCtrls

### Hằng số (`const`)
| Tên | Giá trị | Mô tả |
|---|---|---|
| `nbFirst` | `0` |  |
| `nbPrior` | `1` |  |
| `nbNext` | `2` |  |
| `nbLast` | `3` |  |
| `nbInsert` | `4` |  |
| `nbDelete` | `5` |  |
| `nbEdit` | `6` |  |
| `nbPost` | `7` |  |
| `nbCancel` | `8` |  |
| `nbRefresh` | `9` |  |

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TDBNavButtonKind = db.controls.TDBNavButtonKind;
  TDBNavButtons = db.controls.TDBNavButtons;
  TDBNavClickEvent = db.controls.TDBNavClickEvent;
  TDBEdit = db.controls.TDBEdit;
  TDBComboBox = db.controls.TDBComboBox;
  TDBNavigator = db.controls.TDBNavigator;
```

---

## Unit `Vcl.DBGrids`

- **Archive / Object**: `libdelphi.a` | **Target**: `windows-x86_64` | **Types**: 2 | **Consts**: 0 | **Vars**: 0 | **Routines**: 0 | **Source**: `Vcl.DBGrids.pas`
- **Uses**: `db.controls`

> Delphi XE/2010+ Dotted Facade - Vcl.DBGrids

### Kiểu dữ liệu cơ bản (`type`: Alias, Enum, Set, Procedural)
```pascal
type
  TDBGridColumn = db.controls.TDBGridColumn;
  TDBGrid = db.controls.TDBGrid;
```

