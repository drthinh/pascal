program win_tests;

uses
  blaise.testing,
  blaise.testing.runner.text,
  cp.test.pelinker,
  cp.test.assembler,
  cp.test.linker,
  cp.test.nativeopt,
  cp.test.unwind;

begin
  Halt(RunAll());
end.
