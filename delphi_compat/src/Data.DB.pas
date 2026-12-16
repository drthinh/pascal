{
  Delphi Compatibility Facade - Data.DB (EDatabaseError, TField, TDataSet, TDataSource, TDataLink, TMemDataset, TSqliteDataset)
}
unit Data.DB;

interface

uses
  db.core,
  db.mem,
  db.sqlite;

const
  ftString   = db.core.ftString;
  ftInteger  = db.core.ftInteger;
  ftInt64    = db.core.ftInt64;
  ftFloat    = db.core.ftFloat;
  ftBoolean  = db.core.ftBoolean;
  ftDateTime = db.core.ftDateTime;

  dsInactive = db.core.dsInactive;
  dsBrowse   = db.core.dsBrowse;
  dsEdit     = db.core.dsEdit;
  dsInsert   = db.core.dsInsert;

type
  EDatabaseError      = db.core.EDatabaseError;
  TFieldType          = db.core.TFieldType;
  TDataSetState       = db.core.TDataSetState;
  TDataEvent          = db.core.TDataEvent;
  TDataSetNotifyEvent = db.core.TDataSetNotifyEvent;
  TFieldChangeEvent   = db.core.TFieldChangeEvent;
  TField              = db.core.TField;
  TDataLink           = db.core.TDataLink;
  TDataSet            = db.core.TDataSet;
  TDataSource         = db.core.TDataSource;
  TMemDataset         = db.mem.TMemDataset;
  TSqliteDataset      = db.sqlite.TSqliteDataset;

implementation

end.
