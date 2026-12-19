object AboutForm: TAboutForm
  Caption = 'Gioi thieu (Form thu 2)'
  Width = 360
  Height = 200
  object LblAbout: TLabel
    Left = 20
    Top = 24
    Width = 310
    Height = 24
    Caption = 'Day la Form thu 2 tu about_form.frm'
  end
  object BtnClose: TButton
    Left = 20
    Top = 80
    Width = 120
    Height = 30
    Caption = 'Dong'
    OnClick = BtnCloseClick
  end
end
