object MainForm: TMainForm
  Caption = 'Multi-Form & Multi-RC Demo'
  Width = 500
  Height = 280
  object LblHeader: TLabel
    Left = 20
    Top = 18
    Width = 440
    Height = 22
    Caption = 'Ung dung 2 Form (.frm) + 2 Resource (.rc)'
  end
  object LblResInfo: TLabel
    Left = 20
    Top = 52
    Width = 440
    Height = 44
    Caption = 'Dang cho kiem tra tai nguyen...'
  end
  object BtnAbout: TButton
    Left = 20
    Top = 112
    Width = 180
    Height = 32
    Caption = 'Mo Form About'
    OnClick = BtnAboutClick
  end
end
