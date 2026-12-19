object MainFrm: TForm
  Caption = 'Declarative Layout Studio (.frm + frm2pas v1.3.0)'
  Width = 1040
  Height = 680
  Position = poScreenCenter
  object RootDock: TUiDockLayout
    Align = alClient
    Padding = 0
    Gap = 0
    object TopBar: TUiFlexLayout
      Dock = udTop
      Height = 44
      Gap = 10
      Padding = 8
      object Crumb: TFlatBreadcrumb
        Flex = 1.0
        Items = ('SDK', 'Forms', 'Declarative Layout')
      end
      object SearchEd: TFlatSearchBox
        FixedSize = 250
        Placeholder = 'Filter workspace...'
      end
    end
    object StatusStrip: TFlatStatusStrip
      Dock = udBottom
      Height = 26
      LeftText = 'Generated via frm2pas v1.3.0 (0 pixel coordinates)'
      CenterText = 'Dock + Split + Scroll + Grid + Flex + Form'
      RightText = 'Office Colorful'
    end
    object SplitMain: TUiSplitLayout
      Dock = udCenter
      Orientation = uoHorizontal
      Ratio = 0.22
      MinPane1 = 160
      MinPane2 = 420
      object NavBar: TFlatNavBar
        Slot = Pane1
        Align = alClient
        HeaderTitle = 'SECTIONS'
        Items = ('Overview', 'Network Config', 'Telemetry')
        OnSelect = OnNavSelect
      end
      object MainScroll: TUiScrollLayout
        Slot = Pane2
        Align = alClient
        Gap = 12
        Padding = 14
        object HeaderSec: TUiSectionHeader
          Height = 44
          Title = 'Declarative Layout Studio'
          Subtitle = 'Responsive HiDPI tree defined inside layout_form.frm via frm2pas v1.3.0'
        end
        object KpiGrid: TUiGridLayout
          Height = 98
          Columns = 3
          ColumnSpecs = (1.0, 1.0, 1.0)
          GapX = 12
          Padding = 0
          object KpiForms: TUiKpiTile
            GridCol = 0
            GridRow = 0
            Title = 'Pixel Coordinates'
            ValueText = '0'
            DeltaText = '100% declarative'
            HintText = 'Auto DPI scaling'
          end
          object KpiScale: TUiKpiTile
            GridCol = 1
            GridRow = 0
            Title = 'Quota Target'
            ValueText = '75%'
            DeltaText = 'Slider bound'
            HintText = 'Move slider below'
          end
          object KpiEngine: TUiKpiTile
            GridCol = 2
            GridRow = 0
            Title = 'Form Compiler'
            ValueText = 'frm2pas 1.3'
            DeltaText = 'Zero RTTI'
            HintText = 'Static codegen'
          end
        end
        object MiddleGrid: TUiGridLayout
          Height = 240
          Columns = 2
          ColumnSpecs = (1.05, 1.15)
          GapX = 12
          Padding = 0
          object CfgForm: TUiFormLayout
            GridCol = 0
            GridRow = 0
            LabelWidth = 115
            RowGap = 10
            Padding = 10
            AutoHeight = True
            object EdHost: TEdit
              FormLabel = 'Server Host:'
              RowHeight = 28
              TextHint = 'api.pascal.local'
            end
            object IpAddr: TIPAddressEdit
              FormLabel = 'IPv4 Address:'
              RowHeight = 28
            end
            object SliderVal: TFlatSlider
              FormLabel = 'Quota (%):'
              RowHeight = 28
              Position = 75
              OnChange = OnSliderChange
            end
            object SwitchDark: TFlatSwitch
              FormLabel = 'Dark Theme:'
              RowHeight = 28
              Caption = 'Office Dark Gray'
              OnChange = OnThemeSwitch
            end
            object BtnApply: TFlatButton
              FormLabel = 'Apply:'
              RowHeight = 32
              Caption = 'Save Settings'
              Variant = fvPrimary
              OnClick = OnApplyClick
            end
          end
          object ChartNet: TLineChart
            GridCol = 1
            GridRow = 0
            Title = 'Throughput (req/s)'
          end
        end
      end
    end
  end
end
