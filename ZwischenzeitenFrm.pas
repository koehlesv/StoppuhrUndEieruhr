unit ZwischenzeitenFrm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TZwsMemoAction = (zwsmaTimerStart, zwsmaTimerStop);

  TfrmZwischenzeitLog = class(TForm)
    memoZwischenzeit: TMemo;
    pnlButtons: TPanel;
    btnSchliessen: TButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnSchliessenClick(Sender: TObject);
  private
    { Private-Deklarationen }
  public
    { Public-Deklarationen }
    procedure AddToMemo(const AText: string);
    procedure WriteActionToMemo(AAction: TZwsMemoAction);
    class procedure ShowZwsWindow();
    class procedure TerminateZwsWindow();
    class procedure AddTextZwsIfShown(const AText: string);
    class procedure WriteActionZwsIfShown(AAction: TZwsMemoAction);
  end;

const
  cSeparator = '=========================================';

var
  frmZwischenzeitLog: TfrmZwischenzeitLog = nil;
  ZwsWindowIsShown: Boolean = False;

implementation

{$R *.dfm}

{ TfrmZwischenzeitLog }

class procedure TfrmZwischenzeitLog.AddTextZwsIfShown(const AText: string);
begin
  if ZwsWindowIsShown then
    frmZwischenzeitLog.AddToMemo(AText);
end;

procedure TfrmZwischenzeitLog.AddToMemo(const AText: string);
begin
  memoZwischenzeit.Lines.Add(AText);
end;

procedure TfrmZwischenzeitLog.btnSchliessenClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmZwischenzeitLog.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  ZwsWindowIsShown := False;
end;

class procedure TfrmZwischenzeitLog.ShowZwsWindow;
begin
  if ZwsWindowIsShown then
    Exit;
  frmZwischenzeitLog.Free;
  frmZwischenzeitLog := TfrmZwischenzeitLog.Create(nil);
  frmZwischenzeitLog.Show();
  ZwsWindowIsShown := True;
end;

class procedure TfrmZwischenzeitLog.TerminateZwsWindow;
begin
  if ZwsWindowIsShown then
    frmZwischenzeitLog.Close;
  FreeAndNil(frmZwischenzeitLog);
  ZwsWindowIsShown := False;
end;

procedure TfrmZwischenzeitLog.WriteActionToMemo(AAction: TZwsMemoAction);
begin
  case AAction of
    zwsmaTimerStart: AddToMemo(cSeparator + sLineBreak + 'Start' + sLineBreak + cSeparator);
    zwsmaTimerStop: AddToMemo(cSeparator + sLineBreak + 'Stopp' + sLineBreak + cSeparator);
  end;
end;

class procedure TfrmZwischenzeitLog.WriteActionZwsIfShown(
  AAction: TZwsMemoAction);
begin
  if ZwsWindowIsShown then
    frmZwischenzeitLog.WriteActionToMemo(AAction);
end;

initialization

end.
