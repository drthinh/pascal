object DemoForm: TDemoForm
  Caption = 'GUI Form Compiler (.frm) + Win32 Resource (.rc) Demo'
  Width = 640
  Height = 420
  object TopBanner: TPanel
    Align = alTop
    Height = 46
    Color = $F2F4F8
    object LblTitle: TLabel
      Left = 14
      Top = 12
      Width = 580
      Height = 22
      Font.Size = 11
      Font.Bold = True
      Caption = 'Giao diện sinh từ tệp .frm và tài nguyên nhúng từ .rc'
    end
  end
  object MainStatus: TStatusBar
    SimpleText = 'Sẵn sàng — Biên dịch qua pascal.exe --frm --rc --gui -Os'
  end
  object EdNote: TLabeledEdit
    Left = 16
    Top = 62
    Width = 360
    Height = 46
    EditLabel.Caption = 'Nội dung kiểm tra sự kiện (.frm):'
    Text = 'Xin chào từ gui_frm_demo.frm'
  end
  object RgMode: TRadioGroup
    Left = 16
    Top = 120
    Width = 360
    Height = 88
    Columns = 2
    Caption = 'Chế độ hiển thị (TRadioGroup)'
    Items = (
      'Chế độ Chuẩn'
      'Chế độ Mở rộng'
      'Kiểm tra DPI'
      'Tài nguyên .rc'
    )
    OnClick = RgModeClick
  end
  object SpnCount: TSpinEdit
    Left = 16
    Top = 222
    Width = 120
    Height = 26
    MinValue = 1
    MaxValue = 100
    Value = 10
  end
  object BtnRun: TBitBtn
    Left = 152
    Top = 220
    Width = 140
    Height = 30
    Caption = 'Thực thi sự kiện'
    Hint = 'Nhấn để kích hoạt handler nối tự động từ .frm'
    OnClick = BtnRunClick
  end
  object LblResult: TLabel
    Left = 16
    Top = 266
    Width = 580
    Height = 24
    Caption = 'Trạng thái: Chưa bấm nút'
  end
end
