object CardFrame: TFrame
  Width = 360
  Height = 96
  object FrameFlex: TUiFlexLayout
    Align = alClient
    Direction = uoVertical
    Gap = 6
    Padding = 10
    object LblTitle: TLabel
      FixedSize = 22
      Caption = 'Reusable TFrame Card'
    end
    object LblDesc: TLabel
      FixedSize = 20
      Caption = 'Compiled cleanly by frm2pas v1.4.0'
    end
    object BtnAction: TButton
      FixedSize = 28
      Caption = 'Ping Frame'
      OnClick = OnFrameAction
    end
  end
end
