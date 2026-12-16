{
  Delphi Compatibility Facade - Graphics (TColor, TFont, TPen, TBrush, TCanvas, TBitmap)
}
unit Graphics;

interface

uses
  gui.graphics;

const
  clBlack     = gui.graphics.clBlack;
  clMaroon    = gui.graphics.clMaroon;
  clGreen     = gui.graphics.clGreen;
  clOlive     = gui.graphics.clOlive;
  clNavy      = gui.graphics.clNavy;
  clPurple    = gui.graphics.clPurple;
  clTeal      = gui.graphics.clTeal;
  clGray      = gui.graphics.clGray;
  clSilver    = gui.graphics.clSilver;
  clRed       = gui.graphics.clRed;
  clLime      = gui.graphics.clLime;
  clYellow    = gui.graphics.clYellow;
  clBlue      = gui.graphics.clBlue;
  clFuchsia   = gui.graphics.clFuchsia;
  clAqua      = gui.graphics.clAqua;
  clWhite     = gui.graphics.clWhite;
  clBtnFace   = gui.graphics.clBtnFace;
  clWindow    = gui.graphics.clWindow;
  clHighlight = gui.graphics.clHighlight;

  fsBold      = gui.graphics.fsBold;
  fsItalic    = gui.graphics.fsItalic;
  fsUnderline = gui.graphics.fsUnderline;
  fsStrikeOut = gui.graphics.fsStrikeOut;

  psSolid     = gui.graphics.psSolid;
  psDash      = gui.graphics.psDash;
  psDot       = gui.graphics.psDot;

type
  TColor      = gui.graphics.TColor;
  TFontStyle  = gui.graphics.TFontStyle;
  TFontStyles = gui.graphics.TFontStyles;
  TPenStyle   = gui.graphics.TPenStyle;
  TFont       = gui.graphics.TFont;
  TPen        = gui.graphics.TPen;
  TBrush      = gui.graphics.TBrush;
  TCanvas     = gui.graphics.TCanvas;
  TBitmap     = gui.graphics.TBitmap;

function RGB(R, G, B: UInt8): TColor;

implementation

function RGB(R, G, B: UInt8): TColor;
begin
  Result := gui.graphics.RGB(R, G, B);
end;

end.
