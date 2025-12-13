unit MainFrm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TNeuerButtonAktiv = (nbaStart, nbaStop);

  TfrmMain = class(TForm)
    edtOffset: TEdit;
    edtAddStunden: TEdit;
    edtAddMinuten: TEdit;
    edtAddSekunden: TEdit;
    lblDoppelpunkt: TLabel;
    lblPDoppelpunkt2: TLabel;
    btnStartTimer: TButton;
    lblStunde: TLabel;
    lblMinute: TLabel;
    lblSekunde: TLabel;
    lblStundentrenner: TLabel;
    lblMinutentrenner: TLabel;
    edtZWASTunden: TEdit;
    edtZWAMinuten: TEdit;
    edtZWASekunden: TEdit;
    lblDoppelpunkt3: TLabel;
    lblDoppelpunkt4: TLabel;
    lblOffset: TLabel;
    lblOffsesEdit: TLabel;
    lblLaufzeit: TLabel;
    lblZwischenalarm: TLabel;
    cbxAktualisierungsrate: TComboBox;
    lblAktualisierungsrate: TLabel;
    btnStopTimer: TButton;
    cbxZaehlrichtung: TComboBox;
    lblZaehlrichtung: TLabel;
    cbxArt: TComboBox;
    lblArt: TLabel;
    btnErweiterteEinstellungen: TButton;
    cbSignalton: TCheckBox;
    cbSignalnachricht: TCheckBox;
    lblSignalart: TLabel;
    cbSpeichernBeimSchliessen: TCheckBox;
    lblEinstellungenSpeichern: TLabel;
    cbLadenBeiNaechstemStart: TCheckBox;
    lblBeiNaechstemStartNeuLaden: TLabel;
    btnKonfigurationLaden: TButton;
    btnKonfigurationSpeichern: TButton;
    btnSchliessen: TButton;
    edtZwischenWertSek: TEdit;
    lblZwischenWertSek: TLabel;
    btnZwischenzeit: TButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnStopTimerClick(Sender: TObject);
    procedure cbxArtChange(Sender: TObject);
    procedure btnErweiterteEinstellungenClick(Sender: TObject);
    procedure cbSpeichernBeimSchliessenClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnKonfigurationLadenClick(Sender: TObject);
    procedure btnKonfigurationSpeichernClick(Sender: TObject);
    procedure btnSchliessenClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnZwischenzeitClick(Sender: TObject);
    procedure btnStartTimerClick(Sender: TObject);
  private
    { Private-Deklarationen }
    FTimer: TTimer;
    FStartTime: TDateTime;
    FOffsetTime: TDateTime;
    FStopTime: TDateTime;
    FRepTime: TDateTime;
    FRepsActive: Boolean;
    FZaehlrichtungAufsteigend: Boolean;
    FStoppUhr: Boolean;
    FErwEinstGeoeffnet: Boolean;
    FOffset: Cardinal;
    FRepetitions: Cardinal;
    FRepHours: Cardinal;
    FRepMinutes: Cardinal;
    FRepSeconds: Cardinal;
    FTotHours: Cardinal;
    FTotMinutes: Cardinal;
    FTotSeconds: Cardinal;
    FVerzZwischenalarm: Cardinal;
    procedure HandleTimer(Sender: TObject);
    function GetRefreshInterval(): Integer;
    function IstZaehlrichtungAufsteigend(): Boolean;
    function IstStoppuhr(): Boolean;
    function GetStopTime(AStartTime: TDateTime): TDateTime;
    procedure SetRepTime(ACurrTime: TDateTime; ARepSecs: Cardinal);
    procedure EnableOrDisableAdvancedControls(AEnabled: Boolean);
    procedure LoadData(const AFilename: string);
    procedure SaveData(const AFilename: string);
    procedure ChangeStartStopButton(ANeuerButtonAktiv: TNeuerButtonAktiv);
    procedure DoStartTimer();
    procedure Init();
  public
    { Public-Deklarationen }
  end;

var
  frmMain: TfrmMain;

const
  cFilenameConfigFile = 'sk_Stoppuhr.config';
  cLizenzAKzeptiertDatei = 'sk_Stoppuhr.lizenzakzeptiert';
  cKfgAutoladen = 'AutomatischLaden=';
  cKfgSignaltypDialog = 'SignaltypDialog=';
  cKfgSignaltypNachricht = 'SignaltypNachricht=';
  cKfgZaehlrichtungAufsteigend = 'ZaehlrichtungAufsteigend=';
  cKfgAktualisierungsrate = 'Aktualisierungsrate=';
  cKfgZwischenalarmStunden = 'ZwischenalarmWiederkehrendStunden=';
  cKfgZwischenalarmMinuten = 'ZwischenalarmWiederkehrendMinuten=';
  cKfgZwischenalarmSekunden = 'ZwischenalarmWiederkehrendSekunden=';
  cKfgStartverzoegerungSekunden = 'StartverzoegerungInSekunden=';
  cKfgLaufzeitStunden = 'LaufzeitStunden=';
  cKfgLaufzeitMinuten = 'LaufzeitMinuten=';
  cKfgLaufzeitSekunden = 'LaufzeitSekunden=';
  cKfgStoppuhr = 'Stoppuhr=';
  cKfgWdhVerz = 'WiederholteVerzoegerung=';
  cAktuelleLaufzeitStd = 'AktuelleLaufzeitStd=';
  cAktuelleLaufzeitMin = 'AktuelleLaufzeitMin=';
  cAktuelleLaufzeitSek = 'AktuelleLaufzeitSek=';

implementation

uses
  DateUtils, MidiHelperUnit, System.UITypes, LizenzdialogFrm, Math,
  ZwischenzeitenFrm;

{$R *.dfm}

procedure TfrmMain.btnErweiterteEinstellungenClick(Sender: TObject);
begin
  FErwEinstGeoeffnet := not FErwEinstGeoeffnet;
  EnableOrDisableAdvancedControls(FErwEinstGeoeffnet);
  if FErwEinstGeoeffnet then
  begin
    Width := 829;
  end
  else
  begin
    Width := 410;
  end;
end;

procedure TfrmMain.btnKonfigurationLadenClick(Sender: TObject);
var
  OpenDlg: TOpenDialog;
begin
  OpenDlg := TOpenDialog.Create(nil);
  try
    OpenDlg.Filter := 'Konfigurationsdateien (*.config)|*.config|Alle Dateien (*.*)|*.*';
    OpenDlg.Options := OpenDlg.Options + [ofOldStyleDialog, ofFileMustExist];
    if OpenDlg.Execute(0) then
      LoadData(OpenDlg.FileName);
  finally
    OpenDlg.Free;
  end;
end;

procedure TfrmMain.btnKonfigurationSpeichernClick(Sender: TObject);
var
  SaveDlg: TSaveDialog;
begin
  SaveDlg := TSaveDialog.Create(nil);
  try
    SaveDlg.Filter := 'Konfigurationsdateien (*.config)|*.config|Alle Dateien (*.*)|*.*';
    SaveDlg.Options := SaveDlg.Options + [ofOverwritePrompt, ofOldStyleDialog];
    SaveDlg.DefaultExt := 'config';
    if SaveDlg.Execute(0) then
      SaveData(SaveDlg.FileName);
  finally
    SaveDlg.Free;
  end;
end;

procedure TfrmMain.btnSchliessenClick(Sender: TObject);
begin
  Self.Close;
end;

procedure TfrmMain.DoStartTimer;
var
  LVerzTime: Cardinal;
begin
  Init();
  TfrmZwischenzeitLog.WriteActionZwsIfShown(zwsmaTimerStart);
  btnKonfigurationLaden.Enabled := False;
  FZaehlrichtungAufsteigend := IstZaehlrichtungAufsteigend();
  btnZwischenzeit.Enabled := True;
  FStoppUhr := IstStoppuhr();
  if edtZwischenWertSek.Text <> '' then
    FVerzZwischenalarm := StrToInt(edtZwischenWertSek.Text);
  if edtAddStunden.Text = '' then
    FTotHours := 0
  else
    FTotHours := StrToInt(edtAddStunden.Text);
  if edtAddMinuten.Text = '' then
    FTotMinutes := 0
  else
    FTotMinutes := StrToInt(edtAddMinuten.Text);
  if edtAddSekunden.Text = '' then
    FTotSeconds := 0
  else
    FTotSeconds := StrToInt(edtAddSekunden.Text);
  ChangeStartStopButton(nbaStop);
  FreeAndNil(FTimer);
  FRepsActive := (edtZWASTunden.Text <> '') or (edtZWAMinuten.Text <> '') or
    (edtZWASekunden.Text <> '');
  if FRepsActive then
  begin
    if edtZWASTunden.Text = '' then
      FRepHours := 0
    else
      FRepHours := StrToInt(edtZWASTunden.Text);
    if edtZWAMinuten.Text = '' then
      FRepMinutes := 0
    else
      FRepMinutes := StrToInt(edtZWAMinuten.Text);
    if edtZWASekunden.Text = '' then
      FRepSeconds := 0
    else
      FRepSeconds := StrToInt(edtZWASekunden.Text);
    if FVerzZwischenalarm <> 0 then
    begin
      if MessageDlg('Soll die zusätzliche Zeit für die Verzögerung der Zwischenalarme zur Gesamtlaufzeit hinzuaddiert werden?',
        TMsgDlgType.mtConfirmation, [mbYes, mbNo], 0, mbNo) = mrYes then
      begin
        LVerzTime := FTotHours * 60 * 60 + FTotMinutes * 60 + FTotSeconds +
          (((FTotHours * 60 * 60 + FTotMinutes * 60 + FTotSeconds) div (FRepHours * 60 * 60 + FRepMinutes * 60 + FRepSeconds)) * FVerzZwischenalarm);
        FTotHours := ((LverzTime div 60) div 60);
        LVerzTime := LVerzTime - (FTotHours * 60 * 60);
        FTotMinutes := LverzTime div 60;
        LVerzTime := LVerzTime - (FTotMinutes * 60);
        FTotSeconds := LVerzTime;
      end;
    end;
  end;
  FTimer := TTimer.Create(nil);
  FTimer.Interval := GetRefreshInterval();
  FTimer.OnTimer := HandleTimer;
  if edtOffset.Text = '' then
  begin
    FOffset := 0;
    lblOffset.Visible := False;
  end
  else                                                        //Herunterzählen ist eine Sekunde zu früh dran.
  begin
    FOffset := StrToInt(edtOffset.Text);
    lblOffset.Visible := True;
    FOffsetTime := IncSecond(Now, FOffset);
  end;
  FStartTime:= Now;
  FStopTime := GetStopTime(FStartTime);
  if FRepsActive and (FOffset = 0) then
    SetRepTime(FStartTime, FVerzZwischenalarm);
  FTimer.Enabled := True;
end;

procedure TfrmMain.btnStartTimerClick(Sender: TObject);
begin
  DoStartTimer();
end;

procedure TfrmMain.btnStopTimerClick(Sender: TObject);
begin
  FTimer.Enabled := False;
  ChangeStartStopButton(nbaStart);
  btnZwischenzeit.Enabled := False;
  btnKonfigurationLaden.Enabled := True;
  lblStunde.Caption := '00';
  lblMinute.Caption := '00';
  lblSekunde.Caption := '00';
  lblOffset.Caption := '00';
  lblOffset.Visible := False;
  TfrmZwischenzeitLog.WriteActionZwsIfShown(zwsmaTimerStop);
end;

procedure TfrmMain.btnZwischenzeitClick(Sender: TObject);
begin
  TfrmZwischenzeitLog.ShowZwsWindow();
  TfrmZwischenzeitLog.AddTextZwsIfShown(lblStunde.Caption + ' : ' + lblMinute.Caption + ' : ' + lblSekunde.Caption);
end;

procedure TfrmMain.cbSpeichernBeimSchliessenClick(Sender: TObject);
begin
  cbLadenBeiNaechstemStart.Enabled := cbSpeichernBeimSchliessen.Checked;
end;

procedure TfrmMain.cbxArtChange(Sender: TObject);
begin
  if IstStoppuhr() then
  begin
    cbxZaehlrichtung.ItemIndex := 0;
    cbxZaehlrichtung.Enabled := False;
    edtZwischenWertSek.Clear;
    edtZwischenWertSek.Enabled := False;
  end
  else
  begin
    cbxZaehlrichtung.Enabled := FErwEinstGeoeffnet;
    edtZwischenWertSek.Enabled := FErwEinstGeoeffnet;
  end;
end;

procedure TfrmMain.ChangeStartStopButton(ANeuerButtonAktiv: TNeuerButtonAktiv);
begin
  case ANeuerButtonAktiv of
    nbaStart:
      begin
        btnStopTimer.Enabled := False;
        btnStopTimer.Default := False;
        btnStartTimer.Enabled := True;
        btnStartTimer.Default := True;
      end;
    nbaStop:
      begin
        btnStartTimer.Enabled := False;
        btnStartTimer.Default := False;
        btnStopTimer.Enabled := True;
        btnStopTimer.Default := True;
      end;
  end;
end;

procedure TfrmMain.EnableOrDisableAdvancedControls(AEnabled: Boolean);
begin
  edtOffset.Enabled := AEnabled;
  edtZWASTunden.Enabled := AEnabled;
  edtZWAMinuten.Enabled := AEnabled;
  edtZWASekunden.Enabled := AEnabled;
  //Edit6;
  cbxAktualisierungsrate.Enabled := AEnabled;
  cbxZaehlrichtung.Enabled := AEnabled and not IstStoppuhr();
  cbSignalton.Enabled := AEnabled;
  cbSignalnachricht.Enabled := AEnabled;
  cbSpeichernBeimSchliessen.Enabled := AEnabled;
  cbLadenBeiNaechstemStart.Enabled := AEnabled and cbSpeichernBeimSchliessen.Checked;
  edtZwischenWertSek.Enabled := Aenabled and not IstStoppuhr();
end;

procedure TfrmMain.FormClose(Sender: TObject; var Action: TCloseAction);
var
  Einstellungen: TStringList;
begin
  if FTimer <> nil then
    FTimer.Enabled := False;
  FreeAndNil(FTimer);
  TfrmZwischenzeitLog.TerminateZwsWindow();
  if cbSpeichernBeimSchliessen.Checked then
  begin
    SaveData(cFilenameConfigFile);
  end;
end;

procedure TfrmMain.FormCreate(Sender: TObject);
var
  frmLizenzdialog: TfrmLizenzdialog;
  Lizenzdatei: TStringList;
begin
  if FileExists(cLizenzAKzeptiertDatei) then
    Exit;
  frmLizenzdialog := TfrmLizenzdialog.Create(nil);
  try
    if frmLizenzdialog.ShowModal <> mrOk then
      Halt;
    Lizenzdatei := TStringList.Create;
    try
      Lizenzdatei.Add('Version 1');
      Lizenzdatei.SaveToFile(cLizenzAKzeptiertDatei);
    finally
      Lizenzdatei.Free;
    end;
  finally
    frmLizenzdialog.Free;
  end;
  FErwEinstGeoeffnet := False;
end;

procedure TfrmMain.FormShow(Sender: TObject);
var
  Einstellungen: TStringList;
begin
  if FileExists(cFilenameConfigFile) then
  begin
    Einstellungen := TStringList.Create;
    try
      Einstellungen.LoadFromFile(cFilenameConfigFile);
      if Einstellungen.Contains(cKfgAutoladen + '-1') then
        LoadData(cFilenameConfigFile);
    finally
      Einstellungen.Free;
    end;
  end;
end;

function TfrmMain.GetStopTime(AStartTime: TDateTime): TDateTime;
begin
  Result := IncHour(AStartTime, FTotHours);
  Result := IncMinute(Result, FTotMinutes);
  Result := IncSecond(Result, FTotSeconds);
end;

function TfrmMain.GetRefreshInterval: Integer;
begin
  case cbxAktualisierungsrate.ItemIndex of
    0: Result := 20;
    1: Result := 50;
    2: Result := 100;
    3: Result := 200;
    4: Result := 500;
    5: Result := 1000;
    else
      Result := 500;
  end;
end;

procedure TfrmMain.HandleTimer(Sender: TObject);
var
  Stunden, Minuten, Sekunden, Millisekunden: Word;
  Differenz, CurrTime: TDateTime;
begin
  //Beep();
  CurrTime := Now;                       //TODO sk: FVerzZwischenalarm.
  if FOffset <> 0 then
  begin
    Differenz := FOffsetTime - CurrTime;
    if Differenz > 0 then
    begin
      DecodeTime(Differenz, Stunden, Minuten, Sekunden, Millisekunden);
      TThread.Queue(nil,
        procedure
        begin
          lblOffset.Caption := '- ' + IntToStr(Stunden * 60 * 60 + Minuten * 60 + Sekunden + 1).PadLeft(2, '0');
        end);
      Exit;
    end;
    TThread.Queue(nil,
      procedure
      begin
        lblOffset.Caption := '00';
      end);
    FStartTime := IncSecond(FStartTime, FOffset);
    FStopTime := GetStopTime(FStartTime);
    FOffset := 0;
    TThread.Queue(nil,
      procedure
      begin
        lblOffset.Visible := False;
      end);
    if FRepsActive then
      SetRepTime(FStartTime, FVerzZwischenalarm);
  end;
  Differenz := CurrTime - FStartTime;
  DecodeTime(Differenz, Stunden, Minuten, Sekunden, Millisekunden);
  if FZaehlrichtungAufsteigend then
  begin
    Differenz := CurrTime - FStartTime;
    DecodeTime(Differenz, Stunden, Minuten, Sekunden, Millisekunden);
  end
  else
  begin
    Differenz := FStopTime - CurrTime;
    DecodeTime(Differenz, Stunden, Minuten, Sekunden, Millisekunden);
  end;
  TThread.Queue(nil,
    procedure
    begin
      lblStunde.Caption := IntToStr(Stunden).PadLeft(2, '0');
      lblMinute.Caption := IntToStr(Minuten).PadLeft(2, '0');
      lblSekunde.Caption := IntToStr(Sekunden).PadLeft(2, '0');
    end);
  //Zwischenzeit erreicht
  if FRepsActive and (CurrTime >= FRepTime) then
  begin
    SetRepTime(CurrTime, FVerzZwischenalarm);
    Beep;
  end;
  //Zeit zuende.
  if (not FStoppUhr) and (CurrTime >= FStopTime) then
  begin
    FTimer.Enabled := False;
    ChangeStartStopButton(nbaStart);
    btnZwischenzeit.Enabled := False;
    if cbSignalton.Checked then
      Beep;
    if cbSignalnachricht.Checked then
      MessageDlg('Die voreingestellte Zeit ist abgelaufen.', TMsgDlgType.mtInformation, [mbClose], 0);
    btnKonfigurationLaden.Enabled := True;
  end;
end;

procedure TfrmMain.Init;
begin
  FStartTime := 0;
  FOffsetTime := 0;
  FStopTime := 0;
  FRepTime := 0;
  FRepsActive := False;
  FZaehlrichtungAufsteigend := True;
  FStoppUhr := True;
  FOffset := 0;
  FRepetitions := 0;
  FTotHours := 0;
  FTotMinutes := 0;
  FTotSeconds := 0;
  FRepHours := 0;
  FRepMinutes := 0;
  FRepSeconds := 0;
  FVerzZwischenalarm := 0;
end;

function TfrmMain.IstStoppuhr: Boolean;
begin
  Result := cbxArt.ItemIndex = 0;
end;

function TfrmMain.IstZaehlrichtungAufsteigend: Boolean;
begin
  Result := cbxZaehlrichtung.ItemIndex = 0;
end;

procedure TfrmMain.LoadData(const AFilename: string);
var
  Einstellungen: TStringList;
  I: Integer;
  LSignaltypDialog, LSignaltypNachricht, LZaehlrichtungAufsteigend, LIstStoppuhr: Boolean;
  LAktualisierungsrate, LZwischenalarmStunden, LZwischenalarmMinuten, LZwischenalarmSekunden: Integer;
  LStartverzoegerungSekunden, LLaufzeitStunden, LLaufzeitMinuten, LLaufzeitSekunden: Integer;
  LWdhVerz, LAktStd, LAktMin, LAktSek: Integer;
begin
  LSignaltypDialog := cbSignalton.Checked;
  LSignaltypNachricht := cbSignalnachricht.Checked;
  LZaehlrichtungAufsteigend := IstZaehlrichtungAufsteigend();
  LIstStoppuhr := IstStoppuhr();
  LAktualisierungsrate := cbxAktualisierungsrate.ItemIndex;
  LZwischenalarmStunden := StrToIntDef(edtZWASTunden.Text, 0);
  LZwischenalarmMinuten := StrToIntDef(edtZWAMinuten.Text, 0);
  LZwischenalarmSekunden := StrToIntDef(edtZWASekunden.Text, 0);
  LStartverzoegerungSekunden := StrToIntDef(edtOffset.Text, 0);
  LLaufzeitStunden := StrToIntDef(edtAddStunden.Text, 0);
  LLaufzeitMinuten := StrToIntDef(edtAddMinuten.Text, 0);
  LLaufzeitSekunden := StrToIntDef(edtAddSekunden.Text, 0);
  LWdhVerz := 0;
  LaktStd := 0;
  LAktMin := 0;
  LAktSek := 0;
  Einstellungen := TStringList.Create;
  try
    Einstellungen.LoadFromFile(AFilename);
    for I := 0 to Einstellungen.Count - 1 do
    begin
      if Einstellungen[I].StartsWith(cKfgSignaltypDialog) then
        LSignaltypDialog := StrToBool(Einstellungen[I].Substring(Length(cKfgSignaltypDialog), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgSignaltypNachricht) then
        LSignaltypNachricht := StrToBool(Einstellungen[I].Substring(Length(cKfgSignaltypNachricht), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgZaehlrichtungAufsteigend) then
        LZaehlrichtungAufsteigend := StrToBool(Einstellungen[I].Substring(Length(cKfgZaehlrichtungAufsteigend), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgAktualisierungsrate) then
        LAktualisierungsrate := StrToInt(Einstellungen[I].Substring(Length(cKfgAktualisierungsrate), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgZwischenalarmStunden) then
        LZwischenalarmStunden := StrToInt(Einstellungen[I].Substring(Length(cKfgZwischenalarmStunden), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgZwischenalarmMinuten) then
        LZwischenalarmMinuten := StrToInt(Einstellungen[I].Substring(Length(cKfgZwischenalarmMinuten), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgZwischenalarmSekunden) then
        LZwischenalarmSekunden := StrToInt(Einstellungen[I].Substring(Length(cKfgZwischenalarmSekunden), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgStartverzoegerungSekunden) then
        LStartverzoegerungSekunden := StrToInt(Einstellungen[I].Substring(Length(cKfgStartverzoegerungSekunden), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgStoppuhr) then
        LIstStoppuhr := StrToBool(Einstellungen[I].Substring(Length(cKfgStoppuhr), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgLaufzeitStunden) then
        LLaufzeitStunden := StrToInt(Einstellungen[I].Substring(Length(cKfgLaufzeitStunden), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgLaufzeitMinuten) then
        LLaufzeitMinuten := StrToInt(Einstellungen[I].Substring(Length(cKfgLaufzeitMinuten), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgLaufzeitSekunden) then
        LLaufzeitSekunden := StrToInt(Einstellungen[I].Substring(Length(cKfgLaufzeitSekunden), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cKfgWdhVerz) then
        LWdhVerz := StrToInt(Einstellungen[I].Substring(Length(cKfgWdhVerz), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cAktuelleLaufzeitStd) then
        LAktStd := StrToInt(Einstellungen[I].Substring(Length(cAktuelleLaufzeitStd), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cAktuelleLaufzeitMin) then
        LAktMin := StrToInt(Einstellungen[I].Substring(Length(cAktuelleLaufzeitMin), Integer.MaxValue))
      else if Einstellungen[I].StartsWith(cAktuelleLaufzeitSek) then
        LAktSek := StrToInt(Einstellungen[I].Substring(Length(cAktuelleLaufzeitSek), Integer.MaxValue));
    end;
    if LIstStoppuhr then
    begin
      LZaehlrichtungAufsteigend := True;
      cbxZaehlrichtung.Enabled := False;
      edtZwischenWertSek.Clear;
      edtZwischenWertSek.Enabled := False;
      LWdhVerz := 0;
    end
    else
    begin
      cbxZaehlrichtung.Enabled := FErwEinstGeoeffnet;
      edtZwischenWertSek.Enabled := FErwEinstGeoeffnet;
    end;
    cbSignalnachricht.Checked := LSignaltypDialog;
    cbSignalnachricht.Checked := LSignaltypNachricht;
    if LZaehlrichtungAufsteigend then
      cbxZaehlrichtung.ItemIndex := 0
    else
      cbxZaehlrichtung.ItemIndex := 1;
    if LIstStoppuhr then
      cbxArt.ItemIndex := 0
    else
      cbxArt.ItemIndex := 1;
    if LAktualisierungsrate > cbxAktualisierungsrate.Items.Count - 1 then
      cbxAktualisierungsrate.ItemIndex := 4
    else
      cbxAktualisierungsrate.ItemIndex := LAktualisierungsrate;
    if LZwischenalarmStunden <> 0 then
      edtZWASTunden.Text := IntToStr(LZwischenalarmStunden);
    if LZwischenalarmMinuten <> 0 then
      edtZWAMinuten.Text := IntToStr(LZwischenalarmMinuten);
    if LZwischenalarmSekunden <> 0 then
      edtZWASekunden.Text := IntToStr(LZwischenalarmSekunden);
    if LStartverzoegerungSekunden <> 0 then
      edtOffset.Text := IntToStr(LStartverzoegerungSekunden);
    if LLaufzeitStunden <> 0 then
      edtAddStunden.Text := IntToStr(LLaufzeitStunden);
    if LLaufzeitMinuten <> 0 then
      edtAddMinuten.Text := IntToStr(LLaufzeitMinuten);
    if LLaufzeitSekunden <> 0 then
      edtAddSekunden.Text := IntToStr(LLaufzeitSekunden);
    if LWdhVerz > 0 then
      edtZwischenWertSek.Text := IntToStr(LWdhVerz);
    if (LAktStd + LAktMin + LAktSek > 1) and (MessageDlg('Soll die bisher nicht verbrauchte Zeit erneut geladen werden?', TMsgDlgType.mtConfirmation,  [mbYes, mbNo], 0) = mrYes) then
    begin
      edtAddStunden.Text := IntToStr(LAktStd);
      edtAddMinuten.Text := IntToStr(LAktMin);
      edtAddSekunden.Text := IntToStr(LAktSek);
      if MessageDlg('Soll direkt fortgesetzt werden?', TMsgDlgType.mtConfirmation, mbYesNo, 0) = mrYes then
        DoStartTimer();
    end
    else
    begin
      if (LLaufzeitStunden + LLaufzeitMinuten + LLaufzeitSekunden > 1) and (MessageDlg('Soll die Uhr direkt gestartet werden?', TMsgDlgType.mtConfirmation, mbYesNo, 0) = mrYes) then
        DoStartTimer();
    end;
  finally
    Einstellungen.Free;
  end;
end;

procedure TfrmMain.SaveData(const AFilename: string);
var
  LStunden, LMinuten, LSekunden, Ignore: Word;
  Einstellungen: TStringList;
begin
  Einstellungen := TStringList.Create;
  try
    Einstellungen.Add(cKfgAutoladen + BoolToStr(cbLadenBeiNaechstemStart.Checked));
    Einstellungen.Add(cKfgSignaltypDialog + BoolToStr(cbSignalton.Checked));
    Einstellungen.Add(cKfgSignaltypNachricht + BoolToStr(cbSignalnachricht.Checked));
    Einstellungen.Add(cKfgZaehlrichtungAufsteigend + BoolToStr(IstZaehlrichtungAufsteigend()));
    Einstellungen.Add(cKfgAktualisierungsrate + IntToStr(cbxAktualisierungsrate.ItemIndex));
    if edtZWASTunden.Text <> '' then
      Einstellungen.Add(cKfgZwischenalarmStunden + edtZWASTunden.Text);
    if edtZWAMinuten.Text <> '' then
      Einstellungen.Add(cKfgZwischenalarmMinuten + edtZWAMinuten.Text);
    if edtZWASekunden.Text <> '' then
      Einstellungen.Add(cKfgZwischenalarmSekunden + edtZWASekunden.Text);
    if edtOffset.Text <> '' then
      Einstellungen.Add(cKfgStartverzoegerungSekunden + edtOffset.Text);
    if edtAddStunden.Text <> '' then
      Einstellungen.Add(cKfgLaufzeitStunden + edtAddStunden.Text);
    if edtAddMinuten.Text <> '' then
      Einstellungen.Add(cKfgLaufzeitMinuten + edtAddMinuten.Text);
    if edtAddSekunden.Text <> '' then
      Einstellungen.Add(cKfgLaufzeitSekunden + edtAddSekunden.Text);
    if edtZwischenWertSek.Text <> '' then
      Einstellungen.Add(cKfgWdhVerz + edtZwischenWertSek.Text);
    if (FTimer <> nil) and FTimer.Enabled and (FStopTime - Now < 1) then
    begin
      DecodeDateTime(FStopTime - Now, Ignore, Ignore, Ignore, LStunden, LMinuten, LSekunden, Ignore);
      if LStunden > 0 then
        Einstellungen.Add(cAktuelleLaufzeitStd + IntToStr(LStunden));
      if LMinuten > 0 then
        Einstellungen.Add(cAktuelleLaufzeitMin + IntToStr(LMinuten));
      if LSekunden > 0 then
        Einstellungen.Add(cAktuelleLaufzeitSek + IntToStr(LSekunden));
    end;
    Einstellungen.Add(cKfgStoppuhr + BoolToStr(IstStoppuhr));
    Einstellungen.SaveToFile(AFilename);
  finally
    Einstellungen.Free;
  end;
end;

procedure TfrmMain.SetRepTime(ACurrTime: TDateTime; ARepSecs: Cardinal);
begin
  FRepTime := IncHour(ACurrTime, FRepHours);
  FRepTime := IncMinute(FRepTime, FRepMinutes);
  FRepTime := IncSecond(FRepTime, FRepSeconds);
  FRepTime := IncSecond(FRepTime, ARepSecs);
end;

end.
