object DashMain: TForm
  Caption = 'Multi-.frm Modular Dashboard (TForm + TFrame via frm2pas v1.4.0)'
  Width = 1020
  Height = 660
  Position = poScreenCenter
  object RootDock: TUiDockLayout
    Align = alClient
    Padding = 12
    Gap = 10
    object TopFlex: TUiFlexLayout
      Dock = udTop
      Height = 46
      Direction = uoHorizontal
      Gap = 10
      object HeaderBar: TUiSectionHeader
        Flex = 1.0
        Title = 'Modular Multi-.frm Dashboard'
        Subtitle = 'Zero pixel coordinates across dashboard_main.frm + kpi_card_frame.frm'
      end
      object CboTheme: TComboBox
        FixedSize = 175
        Items = ('Office Colorful', 'Office Dark Gray', 'Office Black', 'Nord', 'Light')
        OnChange = OnThemeComboChange
      end
    end
    object Div1: TUiDivider
      Dock = udTop
      Height = 18
      LabelText = 'REUSABLE TFRAME CARDS + DIRECT2D SPARKLINE'
    end
    object MainGrid: TUiGridLayout
      Dock = udCenter
      Columns = 3
      ColumnSpecs = (1.0, 1.0, 1.0)
      RowSpecs = (140.0, 1.0)
      GapX = 12
      GapY = 12
      object LeftKpiHost: TPanel
        GridCol = 0
        GridRow = 0
      end
      object MidKpiHost: TPanel
        GridCol = 1
        GridRow = 0
      end
      object RightKpiTile: TUiKpiTile
        GridCol = 2
        GridRow = 0
        Title = 'Compilation Mode'
        ValueText = 'WIN64 -Oz'
        DeltaText = '0 static imports'
        HintText = 'Direct2D lazy loaded'
      end
      object TelemetryBox: TD2DPaintBox
        GridCol = 0
        GridRow = 1
        ColSpan = 2
        OnPaint = OnTelemetryPaint
      end
      object LogMemo: TMemo
        GridCol = 2
        GridRow = 1
        ReadOnly = True
      end
    end
  end
end
