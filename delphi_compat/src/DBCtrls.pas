{
  Delphi Compatibility Facade - DBCtrls (TDBEdit, TDBComboBox, TDBNavigator, TDBNavButtonKind)
}
unit DBCtrls;

interface

uses
  db.controls;

const
  nbFirst   = db.controls.nbFirst;
  nbPrior   = db.controls.nbPrior;
  nbNext    = db.controls.nbNext;
  nbLast    = db.controls.nbLast;
  nbInsert  = db.controls.nbInsert;
  nbDelete  = db.controls.nbDelete;
  nbEdit    = db.controls.nbEdit;
  nbPost    = db.controls.nbPost;
  nbCancel  = db.controls.nbCancel;
  nbRefresh = db.controls.nbRefresh;

type
  TDBNavButtonKind = db.controls.TDBNavButtonKind;
  TDBNavButtons    = db.controls.TDBNavButtons;
  TDBNavClickEvent = db.controls.TDBNavClickEvent;
  TDBEdit          = db.controls.TDBEdit;
  TDBComboBox      = db.controls.TDBComboBox;
  TDBNavigator     = db.controls.TDBNavigator;

implementation

end.
