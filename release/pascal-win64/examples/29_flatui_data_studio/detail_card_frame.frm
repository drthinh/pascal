object DetailCardFrame: TFrame
  Width = 680
  Height = 128
  object DetailStack: TUiStackLayout
    Align = alClient
    Orientation = uoVertical
    Gap = 6
    Padding = 6
    object HeaderFlex: TUiFlexLayout
      Height = 44
      Direction = uoHorizontal
      Gap = 10
      object RowAvatar: TFlatAvatar
        FixedSize = 40
        Initials = 'DB'
        ShowStatusDot = True
      end
      object RowInfo: TFlatInfoBar
        Flex = 1.0
        Title = 'Selected Dataset Row'
        MessageText = 'Click any row in TFlatDataGrid to inspect metrics and tags.'
        Closable = False
      end
    end
    object RowChips: TFlatChipBar
      Height = 30
      Items = ('FlatUI', 'SQLite', 'Direct2D')
    end
    object RowProgress: TFlatProgressBar
      Height = 22
      Position = 75
      ShowPercent = True
    end
  end
end
