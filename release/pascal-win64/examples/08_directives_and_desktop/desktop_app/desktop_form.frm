object DesktopForm: TDesktopForm
  Caption = 'Desktop Components & Directives Demo'
  Width = 540
  Height = 380
  object LblHeader: TLabel
    Left = 16
    Top = 12
    Width = 500
    Height = 22
    Caption = 'Source directives {$R app_res.rc} + {$R desktop_form.frm}'
  end
  object HdrCols: THeaderControl
    Left = 16
    Top = 40
    Width = 500
    Height = 26
  end
  object TabsMain: TTabControl
    Left = 16
    Top = 74
    Width = 500
    Height = 140
    OnChange = TabsMainChange
  end
  object LblPhone: TLabel
    Left = 16
    Top = 226
    Width = 110
    Height = 20
    Caption = 'Phone (MaskEdit):'
  end
  object EdtPhone: TMaskEdit
    Left = 132
    Top = 224
    Width = 170
    Height = 24
  end
  object BtnIni: TButton
    Left = 16
    Top = 266
    Width = 140
    Height = 30
    Caption = 'Test INI + Registry'
    OnClick = BtnIniClick
  end
  object BtnFind: TButton
    Left = 168
    Top = 266
    Width = 140
    Height = 30
    Caption = 'Find Dialog...'
    OnClick = BtnFindClick
  end
end
