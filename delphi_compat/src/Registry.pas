{
  Delphi Compatibility Facade - Registry (TRegistry, KEY_* constants)
}
unit Registry;

interface

uses
  gui.registry;

const
  KEY_QUERY_VALUE        = gui.registry.KEY_QUERY_VALUE;
  KEY_SET_VALUE          = gui.registry.KEY_SET_VALUE;
  KEY_CREATE_SUB_KEY     = gui.registry.KEY_CREATE_SUB_KEY;
  KEY_ENUMERATE_SUB_KEYS = gui.registry.KEY_ENUMERATE_SUB_KEYS;
  KEY_READ               = gui.registry.KEY_READ;
  KEY_WRITE              = gui.registry.KEY_WRITE;
  KEY_ALL_ACCESS         = gui.registry.KEY_ALL_ACCESS;

type
  TRegistry = gui.registry.TRegistry;

implementation

end.
