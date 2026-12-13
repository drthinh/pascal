{ Unit nhung resource truc tiep qua chi thi $R -> dong goi thanh .a }
unit res_unit;

{$R unit_strings.rc}

interface

function ResUnitVersion(): string;

implementation

function ResUnitVersion(): string;
begin
  Result := 'res_unit 1.0 (.a embedded .rc)';
end;

end.
