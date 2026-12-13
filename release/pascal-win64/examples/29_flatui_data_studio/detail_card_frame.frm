object DetailCardFrame: TFrame
  Width = 680
  Height = 148
  object DetailStack: TUiStackLayout
    Align = alClient
    Orientation = uoVertical
    Gap = 8
    Padding = 8
    object HeaderFlex: TUiFlexLayout
      Height = 46
      Direction = uoHorizontal
      Gap = 10
      object RowAvatar: TFlatAvatar
        FixedSize = 42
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
      Height = 32
      Items = ('FlatUI', 'SQLite', 'Direct2D')
    end
    object RowProgress: TFlatProgressBar
      Height = 24
      Position = 75
      ShowPercent = True
    end
  end
end
