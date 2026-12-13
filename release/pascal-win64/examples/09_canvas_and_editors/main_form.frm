object CanvasForm: TCanvasForm
  Caption = 'Object Pascal GUI 0.6.0 - Canvas, Bitmap & Editors'
  Width = 700
  Height = 490
  object PbCanvas: TPaintBox
    Left = 16
    Top = 16
    Width = 300
    Height = 216
    OnPaint = PbCanvasPaint
  end
  object VleConfig: TValueListEditor
    Left = 330
    Top = 16
    Width = 338
    Height = 216
  end
  object CmbTheme: TComboBox
    Left = 16
    Top = 244
    Width = 156
    Height = 24
    OnChange = CmbThemeChange
  end
  object EdtLimit: TEdit
    Left = 184
    Top = 244
    Width = 132
    Height = 24
  end
  object PrgWork: TProgressBar
    Left = 330
    Top = 246
    Width = 196
    Height = 20
  end
  object BtnAction: TButton
    Left = 538
    Top = 242
    Width = 130
    Height = 28
    Caption = 'Draw + BMP Test'
    Default = True
    OnClick = BtnActionClick
  end
  object LvItems: TListView
    Left = 16
    Top = 280
    Width = 652
    Height = 134
  end
  object SbMain: TStatusBar
    Left = 0
    Top = 424
    Width = 684
    Height = 22
  end
end
