object KpiFrame: TFrame
  Width = 300
  Height = 128
  object CardStack: TUiStackLayout
    Align = alClient
    Orientation = uoVertical
    Gap = 6
    Padding = 8
    object KpiTile: TUiKpiTile
      Height = 76
      Title = 'Metric'
      ValueText = '0'
      DeltaText = 'Live'
      HintText = 'Embedded TFrame'
    end
    object BtnBoost: TButton
      Height = 28
      Caption = 'Sample Action'
      OnClick = OnFrameBoostClick
    end
  end
end
