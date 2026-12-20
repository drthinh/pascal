{
  Delphi Compatibility Facade - Grids (TDrawGrid, TStringGrid, TValueListEditor)
}
unit Grids;

interface

uses
  gui.grids;

const
  gdSelected         = gui.grids.gdSelected;
  gdFocused          = gui.grids.gdFocused;
  gdFixed            = gui.grids.gdFixed;
  goEditing          = gui.grids.goEditing;
  goAlwaysShowEditor = gui.grids.goAlwaysShowEditor;

type
  TGridSelectCellEvent = gui.grids.TGridSelectCellEvent;
  TGridDrawState       = gui.grids.TGridDrawState;
  TGridDrawStates      = gui.grids.TGridDrawStates;
  TDrawCellEvent       = gui.grids.TDrawCellEvent;
  TGridOption          = gui.grids.TGridOption;
  TGridOptions         = gui.grids.TGridOptions;
  TSetEditEvent        = gui.grids.TSetEditEvent;
  TValidateCellEvent   = gui.grids.TValidateCellEvent;
  TDrawGrid            = gui.grids.TDrawGrid;
  TStringGrid          = gui.grids.TStringGrid;
  TValueListEditor     = gui.grids.TValueListEditor;

implementation

end.
