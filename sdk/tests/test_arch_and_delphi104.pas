{
  Blaise Windows x64 SDK - Architecture & Delphi 10.4 Unit Tests
  Verifies: ui2d.math, ui2d.diagram, sys.messaging / System.Messaging,
  win32.com / System.Win.ComObj, sys.rtti / System.TypInfo,
  System.Net.HttpClient, REST.Client, and merged Net.Mail.Reply in libstdlib.a.
}
program test_arch_and_delphi104;

uses
  SysUtils, Generics.Collections,
  ui2d.math, ui2d.diagram,
  sys.messaging, System.Messaging,
  win32.com, ComObj, System.Win.ComObj,
  sys.rtti, TypInfo, System.TypInfo,
  System.Net.HttpClient, REST.Client,
  Net.Mail.Reply;

var
  GPassed: Int32 = 0;
  GFailed: Int32 = 0;
  GLastTopic: string = '';
  GLastText: string = '';
  GMsgCount: Int32 = 0;

procedure Check(ACond: Boolean; const AName: string);
begin
  if ACond then
  begin
    Inc(GPassed);
    WriteLn('  [PASS] ' + AName);
  end
  else
  begin
    Inc(GFailed);
    WriteLn('  [FAIL] ' + AName);
  end;
end;

procedure OnBusMsg(const ATopic: string; AMessage: TBusMessage);
begin
  Inc(GMsgCount);
  GLastTopic := ATopic;
  if AMessage is TTextMessage then
    GLastText := TTextMessage(AMessage).Text;
end;

procedure TestUi2dMath;
var
  A: TVec2;
  B: TVec2;
  C: TVec2;
  M: TMat2D;
  Poly: array[0..3] of TVec2;
  Hit: TVec2;
  R1: TRect2D;
  R2: TRect2D;
  RU: TRect2D;
begin
  WriteLn('--- Testing ui2d.math ---');
  A := Vec2(3.0, 4.0);
  Check((Vec2Len(A) > 4.99) and (Vec2Len(A) < 5.01), 'Vec2Len(3,4) = 5');

  B := Vec2Rotate(Vec2(1.0, 0.0), 90.0);
  Check((B.X > -0.01) and (B.X < 0.01) and (B.Y > 0.99),
    'Vec2Rotate(1,0, 90deg) = (0,1)');

  M := Mat2DMul(Mat2DScale(2.0, 3.0), Mat2DTranslate(10.0, 20.0));
  C := Mat2DTransformPoint(M, Vec2(5.0, 4.0));
  Check((C.X > 19.99) and (C.X < 20.01) and (C.Y > 31.99) and (C.Y < 32.01),
    'Mat2D scale + translate transform');

  R1 := Rect2D(0.0, 0.0, 100.0, 100.0);
  R2 := Rect2D(50.0, 50.0, 100.0, 100.0);
  Check(Rect2DIntersects(R1, R2), 'Rect2DIntersects overlap');
  RU := Rect2DUnion(R1, R2);
  Check((RU.W > 149.9) and (RU.H > 149.9), 'Rect2DUnion = 150x150');

  Check(PointInCircle(Vec2(3.0, 4.0), Vec2(0.0, 0.0), 5.0),
    'PointInCircle boundary true');
  Poly[0] := Vec2(0.0, 0.0);
  Poly[1] := Vec2(10.0, 0.0);
  Poly[2] := Vec2(10.0, 10.0);
  Poly[3] := Vec2(0.0, 10.0);
  Check(PointInPolygon(Vec2(5.0, 5.0), Poly), 'PointInPolygon inside');
  Check(not PointInPolygon(Vec2(15.0, 5.0), Poly), 'PointInPolygon outside');

  C := BezierQuad(Vec2(0.0, 0.0), Vec2(50.0, 100.0), Vec2(100.0, 0.0), 0.5);
  Check((C.X > 49.9) and (C.X < 50.1) and (C.Y > 49.9) and (C.Y < 50.1),
    'BezierQuad midpoint');

  Check(SegmentIntersect(Vec2(0.0, 0.0), Vec2(10.0, 10.0),
    Vec2(0.0, 10.0), Vec2(10.0, 0.0), Hit), 'SegmentIntersect detects cross');
  Check((Hit.X > 4.99) and (Hit.X < 5.01) and (Hit.Y > 4.99) and (Hit.Y < 5.01),
    'SegmentIntersect hit at (5,5)');
end;

procedure TestUi2dDiagram;
var
  Diag: TDiagram2D;
  N1: Int32;
  N2: Int32;
  N3: Int32;
  B: TRect2D;
  Node: TDiagramNode;
begin
  WriteLn('--- Testing ui2d.diagram ---');
  Diag := TDiagram2D.Create();
  try
    N1 := Diag.AddNode('Client', 0.0, 0.0, 120.0, 48.0);
    N2 := Diag.AddNode('API', 0.0, 0.0, 120.0, 48.0);
    N3 := Diag.AddNode('DB', 0.0, 0.0, 120.0, 48.0);
    Check(Diag.NodeCount = 3, 'Diagram NodeCount = 3');
    Check(Diag.AddEdge(N1, N2, 'REST') = 0, 'Diagram AddEdge 0');
    Check(Diag.AddEdge(N2, N3, 'ODBC') = 1, 'Diagram AddEdge 1');
    Diag.AutoLayoutGrid(2, 30.0, 40.0, 10.0, 10.0);
    Node := Diag.NodeAt(N2);
    Check((Node.X > 159.0) and (Node.X < 161.0), 'AutoLayoutGrid col 1 X=160');
    Check(Diag.HitTestNode(Vec2(Node.X + 10.0, Node.Y + 10.0)) = N2,
      'HitTestNode hits node 1');
    B := Diag.ComputeBounds();
    Check((B.W > 269.0) and (B.H > 135.0), 'ComputeBounds covers all nodes');
  finally
    Diag.Free();
  end;
end;

procedure TestMessaging;
var
  Mgr: TMessageManager;
  SubId: Int32;
begin
  WriteLn('--- Testing sys.messaging / System.Messaging ---');
  GMsgCount := 0;
  GLastTopic := '';
  GLastText := '';
  Mgr := DefaultMessageManager();
  Mgr.Clear();
  SubId := Mgr.Subscribe('app.theme', @OnBusMsg);
  Check(Mgr.SubscriberCount('app.theme') = 1, 'SubscriberCount = 1');
  Mgr.PublishText('app.theme', 'dark');
  Check((GMsgCount = 1) and (GLastTopic = 'app.theme') and (GLastText = 'dark'),
    'PublishText delivered to subscriber');
  Check(Mgr.Unsubscribe(SubId), 'Unsubscribe returns True');
  Mgr.PublishText('app.theme', 'light');
  Check(GMsgCount = 1, 'No delivery after unsubscribe');
end;

procedure TestCom;
var
  Sess: TComSession;
  GStr: string;
begin
  WriteLn('--- Testing win32.com / System.Win.ComObj ---');
  Sess := System.Win.ComObj.TComSession.Create();
  try
    System.Win.ComObj.OleCheck(0);
    GStr := System.Win.ComObj.CreateClassID();
    Check((Length(GStr) = 38) and (GStr[0] = '{') and (GStr[37] = '}'),
      'CreateClassID returns valid {GUID}');
    Check(System.Win.ComObj.ProgIdExists('Scripting.FileSystemObject'),
      'ProgIdExists(Scripting.FileSystemObject)');
    Check(not System.Win.ComObj.ProgIdExists('Blaise.NonExistent.ProgId.99'),
      'ProgIdExists returns False for unknown ProgID');
  finally
    Sess.Free();
  end;
end;

procedure TestRtti;
var
  Names: array[0..2] of string;
  Info: System.TypInfo.TPropInfo;
  Props: TList<string>;
begin
  WriteLn('--- Testing sys.rtti / System.TypInfo ---');
  Names[0] := 'tmLight';
  Names[1] := 'tmDark';
  Names[2] := 'tmSystem';
  System.TypInfo.RegisterEnum('TThemeMode', Names);
  Check(System.TypInfo.GetEnumName('TThemeMode', 1) = 'tmDark',
    'GetEnumName index 1 = tmDark');
  Check(System.TypInfo.GetEnumValue('TThemeMode', 'tmSystem') = 2,
    'GetEnumValue tmSystem = 2');

  System.TypInfo.RegisterProp('TUser', 'Name', rtkString, False);
  System.TypInfo.RegisterProp('TUser', 'Id', rtkInt64, True);
  Check(System.TypInfo.HasProp('TUser', 'Name'), 'HasProp TUser.Name');
  Check(System.TypInfo.GetPropInfo('TUser', 'Id', Info) and Info.ReadOnly,
    'GetPropInfo TUser.Id ReadOnly');
  Props := System.TypInfo.ListProps('TUser');
  try
    Check(Props.Count = 2, 'ListProps TUser count = 2');
  finally
    Props.Free();
  end;
end;

procedure TestFacadesAndMail;
var
  Http: THTTPClient;
  Rest: TRESTClient;
  Stuffed: string;
begin
  WriteLn('--- Testing Delphi HTTP/REST facades & merged Net.Mail.Reply ---');
  Http := THTTPClient.Create();
  try
    Http.MaxRedirects := 3;
    Check(Http.MaxRedirects = 3, 'System.Net.HttpClient facade works');
  finally
    Http.Free();
  end;

  Rest := TRESTClient.Create();
  try
    Rest.BaseUrl := 'https://example.org/';
    Check(Rest.BuildUrl('/api/v1') = 'https://example.org/api/v1',
      'REST.Client facade BuildUrl works');
  finally
    Rest.Free();
  end;

  Stuffed := DotStuffBody('.hello');
  Check(Pos('..hello', Stuffed) = 0,
    'Merged Net.Mail.Reply DotStuffBody(".hello") starts with "..hello"');
  Check(UnDotStuff('..hello') = '.hello',
    'Merged Net.Mail.Reply UnDotStuff("..hello") = ".hello"');
end;

begin
  WriteLn('=== Blaise Architecture & Delphi 10.4 Tests ===');
  TestUi2dMath();
  TestUi2dDiagram();
  TestMessaging();
  TestCom();
  TestRtti();
  TestFacadesAndMail();
  WriteLn('=== Summary: ' + IntToStr(GPassed) + ' passed, ' +
    IntToStr(GFailed) + ' failed ===');
  if GFailed > 0 then
    Halt(1);
end.
