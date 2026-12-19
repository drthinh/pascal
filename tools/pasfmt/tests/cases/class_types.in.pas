UNIT ClassTypes;

INTERFACE

USES
    SysUtils,Classes;

TYPE
    TColor=(clRed,clGreen);
    TBox<T>=CLASS
    PRIVATE
        FItems:ARRAY OF T;
        FCount:Int32;
        PROCEDURE SetCount(AValue:Int32);
    PROTECTED
        PROCEDURE DoChange;virtual;
    PUBLIC
        CONSTRUCTOR Create;
        DESTRUCTOR Destroy;override;
        PROPERTY Count:Int32 read FCount write SetCount;
    END;

    TPoint=RECORD
        X,Y:Int32;
    END;

    PPoint=^TPoint;

IMPLEMENTATION

CONSTRUCTOR TBox<T>.Create;
BEGIN
    INHERITED Create();
    FCount:=0;
END;

DESTRUCTOR TBox<T>.Destroy;
BEGIN
    INHERITED Destroy();
END;

PROCEDURE TBox<T>.SetCount(AValue:Int32);
BEGIN
    IF FCount<>AValue THEN
    BEGIN
        FCount:=AValue;
        DoChange();
    END;
END;

PROCEDURE TBox<T>.DoChange;
BEGIN
END;



END.
