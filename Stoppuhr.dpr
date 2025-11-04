program Stoppuhr;

uses
  {$IFDEF DEBUG}
  FastMM4,
  {$ENDIF }
  Vcl.Forms,
  MainFrm in 'MainFrm.pas' {frmMain},
  LizenzdialogFrm in 'LizenzdialogFrm.pas' {frmLizenzdialog},
  ZwischenzeitenFrm in 'ZwischenzeitenFrm.pas' {frmZwischenzeitLog};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
