{$APPTYPE GUI}
{
  Example 26: Calendar & Task Scheduler App (libgui.a + libcoreui.a)
  Uses: TUiDockLayout, TUiSplitLayout, TMonthCalendar, TDateTimePicker, TCheckListBox,
        TProgressBar, TColorBox, TDrawGrid (custom weekly grid), TUiEmptyState, TTrayIcon, TTimer.
}
program CalendarSchedulerApp;

uses
  SysUtils,
  gui.win32,
  gui.classes,
  gui.graphics,
  gui.controls,
  gui.stdctrls,
  gui.extctrls,
  gui.grids,
  gui.comctrls,
  gui.forms,
  gui.shell,
  ui.theme,
  ui.layout,
  ui.widgets;

type
  TSchedulerForm = class (TForm)
  public
    RootDock: TUiDockLayout;
    TopBar: TUiFlexLayout;
    DtPicker: TDateTimePicker;
    EdTask: TEdit;
    ColorTag: TColorBox;
    BtnAddTask: TButton;
    BtnEmptyToggle: TButton;
    ProgDone: TProgressBar;

    SplitMain: TUiSplitLayout;
    LeftStack: TUiStackLayout;
    CalWidget: TMonthCalendar;
    TaskChecks: TCheckListBox;

    RightCards: TPanel;
    WeekGrid: TDrawGrid;
    EmptyNotice: TUiEmptyState;

    TrayIcon1: TTrayIcon;
    ClockTimer: TTimer;
    GridDrawHits: Int32;
    ShowingEmpty: Boolean;

    procedure BuildUi;
    procedure ClearEvents;
    procedure UpdateProgress;
    procedure ToggleEmptyView(AEmpty: Boolean);
    procedure HandleAddTask(Sender: TObject);
    procedure HandleToggleEmpty(Sender: TObject);
    procedure HandleTaskCheckClick(Sender: TObject);
    procedure HandleWeekDrawCell(Sender: TObject; ACol, ARow: Int32;
      ALeft, ATop, ARight, ABottom: Int32; AState: TGridDrawStates);
    procedure HandleTimerTick(Sender: TObject);
  end;

procedure TSchedulerForm.BuildUi;
begin
  Width := 980;
  Height := 640;
  Position := poScreenCenter;
  Caption := 'Calendar & Task Scheduler — TMonthCalendar + TDrawGrid + TCheckListBox';

  TrayIcon1 := TTrayIcon.Create(Self);
  TrayIcon1.Hint := 'Pascal Scheduler Ready';
  TrayIcon1.IconHandle := LoadAppExeIcon(True);

  ClockTimer := TTimer.Create(Self);
  ClockTimer.Interval := 1500;
  ClockTimer.OnTimer := @Self.HandleTimerTick;
  ClockTimer.Enabled := False;

  RootDock := TUiDockLayout.Create(Self);
  RootDock.Parent := Self;
  RootDock.Align := alClient;
  RootDock.SetPadding(10);
  RootDock.Gap := 10;

  TopBar := TUiFlexLayout.Create(Self);
  TopBar.Parent := RootDock;
  TopBar.Height := 34;
  TopBar.Gap := 8;

  DtPicker := TDateTimePicker.Create(Self); DtPicker.Parent := TopBar; DtPicker.SetDate(2026, 12, 14);
  TopBar.AddFixed(DtPicker, 130);

  EdTask := TEdit.Create(Self); EdTask.Parent := TopBar; EdTask.TextHint := 'New task title...'; EdTask.Text := 'Review Win64 Release';
  TopBar.AddFlex(EdTask, 1.0);

  ColorTag := TColorBox.Create(Self); ColorTag.Parent := TopBar; ColorTag.Selected := RGB(0, 120, 212);
  TopBar.AddFixed(ColorTag, 145);

  BtnAddTask := TButton.Create(Self); BtnAddTask.Parent := TopBar; BtnAddTask.Caption := 'Add Task';
  BtnAddTask.OnClick := @Self.HandleAddTask;
  TopBar.AddFixed(BtnAddTask, 95);

  BtnEmptyToggle := TButton.Create(Self); BtnEmptyToggle.Parent := TopBar; BtnEmptyToggle.Caption := 'Toggle Empty';
  BtnEmptyToggle.OnClick := @Self.HandleToggleEmpty;
  TopBar.AddFixed(BtnEmptyToggle, 105);

  RootDock.DockTop(TopBar);

  ProgDone := TProgressBar.Create(Self);
  ProgDone.Parent := RootDock;
  ProgDone.Height := 18;
  ProgDone.Min := 0;
  ProgDone.Max := 100;
  RootDock.DockBottom(ProgDone);

  SplitMain := TUiSplitLayout.Create(Self);
  SplitMain.Parent := RootDock;
  SplitMain.Orientation := uoHorizontal;
  SplitMain.Ratio := 0.30;
  SplitMain.MinPane1 := 240;

  LeftStack := TUiStackLayout.Create(Self);
  LeftStack.Parent := SplitMain.Pane1;
  LeftStack.Align := alClient;
  LeftStack.Orientation := uoVertical;
  LeftStack.SetPadding(6);
  LeftStack.Gap := 8;

  CalWidget := TMonthCalendar.Create(Self);
  CalWidget.Parent := LeftStack;
  CalWidget.Height := 180;
  CalWidget.SetDate(2026, 12, 14);

  TaskChecks := TCheckListBox.Create(Self);
  TaskChecks.Parent := LeftStack;
  TaskChecks.Height := 240;
  TaskChecks.AddItem('Morning architecture standup', True);
  TaskChecks.AddItem('Compile libgui.a 20 units', True);
  TaskChecks.AddItem('Verify 0 leaks under --debug', False);
  TaskChecks.OnClick := @Self.HandleTaskCheckClick;

  RightCards := TPanel.Create(Self);
  RightCards.Parent := SplitMain.Pane2;
  RightCards.Align := alClient;

  WeekGrid := TDrawGrid.Create(Self);
  WeekGrid.Parent := RightCards;
  WeekGrid.Align := alClient;
  WeekGrid.ColCount := 6;
  WeekGrid.RowCount := 9;
  WeekGrid.DefaultColWidth := 95;
  WeekGrid.DefaultRowHeight := 48;
  WeekGrid.OnDrawCell := @Self.HandleWeekDrawCell;

  EmptyNotice := TUiEmptyState.Create(Self);
  EmptyNotice.Parent := RightCards;
  EmptyNotice.Align := alClient;
  EmptyNotice.BadgeSymbol := 'CAL';
  EmptyNotice.Title := 'No Events for Filter';
  EmptyNotice.Description := 'Click "Toggle Empty" again to restore the weekly TDrawGrid schedule.';
  EmptyNotice.Visible := False;

  UpdateProgress();
  RootDock.DockCenter(SplitMain);
  Realign();
end;

procedure TSchedulerForm.ClearEvents;
begin
  ClockTimer.Enabled := False;
  ClockTimer.OnTimer := nil;
  BtnAddTask.OnClick := nil;
  BtnEmptyToggle.OnClick := nil;
  TaskChecks.OnClick := nil;
  WeekGrid.OnDrawCell := nil;
end;

procedure TSchedulerForm.UpdateProgress;
var
  I, Total, DoneCnt: Int32;
begin
  Total := TaskChecks.ItemCount;
  if Total <= 0 then
  begin
    ProgDone.Position := 0;
    Exit;
  end;
  DoneCnt := 0;
  for I := 0 to Total - 1 do
    if TaskChecks.GetChecked(I) then Inc(DoneCnt);
  ProgDone.Position := (DoneCnt * 100) div Total;
end;

procedure TSchedulerForm.ToggleEmptyView(AEmpty: Boolean);
begin
  ShowingEmpty := AEmpty;
  WeekGrid.Visible := not AEmpty;
  EmptyNotice.Visible := AEmpty;
  RightCards.Realign();
end;

procedure TSchedulerForm.HandleAddTask(Sender: TObject);
begin
  if EdTask.Text <> '' then
  begin
    TaskChecks.AddItem(DtPicker.GetDateText() + ' - ' + EdTask.Text, False);
    UpdateProgress();
  end;
end;

procedure TSchedulerForm.HandleToggleEmpty(Sender: TObject);
begin
  ToggleEmptyView(not ShowingEmpty);
end;

procedure TSchedulerForm.HandleTaskCheckClick(Sender: TObject);
begin
  UpdateProgress();
end;

procedure TSchedulerForm.HandleWeekDrawCell(Sender: TObject; ACol, ARow: Int32;
  ALeft, ATop, ARight, ABottom: Int32; AState: TGridDrawStates);
const
  DAYS: array[1..5] of string = ('Mon', 'Tue', 'Wed', 'Thu', 'Fri');
var
  SlotActive: Boolean;
begin
  Inc(GridDrawHits);
  if (ARow = 0) and (ACol >= 1) and (ACol <= 5) then
  begin
    WeekGrid.Canvas.Font.Bold := True;
    WeekGrid.Canvas.TextRect(ALeft + 4, ATop + 4, ARight - 4, ABottom - 4, DAYS[ACol], DT_CENTER or DT_VCENTER or DT_SINGLELINE);
  end
  else if (ACol = 0) and (ARow >= 1) then
  begin
    WeekGrid.Canvas.TextRect(ALeft + 4, ATop + 4, ARight - 4, ABottom - 4, IntToStr(8 + ARow) + ':00', DT_CENTER or DT_VCENTER or DT_SINGLELINE);
  end
  else if not (gdFixed in AState) then
  begin
    SlotActive := ((ACol + ARow) mod 3) = 0;
    if SlotActive then
    begin
      WeekGrid.Canvas.Brush.Color := ColorTag.Selected;
      WeekGrid.Canvas.FillRect(ALeft + 4, ATop + 6, ARight - 4, ABottom - 6);
      WeekGrid.Canvas.Font.Color := clWhite;
      WeekGrid.Canvas.TextRect(ALeft + 8, ATop + 6, ARight - 8, ABottom - 6, 'Booked', DT_CENTER or DT_VCENTER or DT_SINGLELINE);
    end;
  end;
end;

procedure TSchedulerForm.HandleTimerTick(Sender: TObject);
begin
  WeekGrid.Invalidate();
end;

procedure RunApp;
var
  F: TSchedulerForm;
  IsTest: Boolean;
begin
  IsTest := CmdLineHasArg('--test');
  F := TSchedulerForm.Create(nil);
  try
    F.BuildUi();
    if IsTest then
    begin
      F.Show();
      Application.ProcessMessages();
      F.WeekGrid.Refresh();
      F.HandleAddTask(nil);
      F.ToggleEmptyView(True);
      F.EmptyNotice.Refresh();
      F.ToggleEmptyView(False);
      if (F.TaskChecks.ItemCount <> 4) or (F.GridDrawHits <= 0) then
      begin
        WriteLn('FAIL: calendar_scheduler self-test');
        Halt(1);
      end;
      F.Hide();
      F.ClearEvents();
      WriteLn('CALENDAR_SCHEDULER_OK tasks=', F.TaskChecks.ItemCount,
        ' pct=', F.ProgDone.Position, ' grid_hits=', F.GridDrawHits);
    end
    else
    begin
      F.ClockTimer.Enabled := True;
      Application.MainForm := F;
      Application.Run();
      F.ClearEvents();
    end;
  finally
    F.Free();
    ReleaseUiThemeManager();
  end;
end;

begin
  Application.Initialize();
  Application.Title := 'Calendar Scheduler';
  RunApp();
end.
