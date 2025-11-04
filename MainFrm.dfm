object frmMain: TfrmMain
  Left = 0
  Top = 0
  Hint = 'Sekunden'
  Caption = 'Stopp- und Eieruhr'
  ClientHeight = 303
  ClientWidth = 394
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnShow = FormShow
  TextHeight = 15
  object lblDoppelpunkt: TLabel
    Left = 128
    Top = 216
    Width = 3
    Height = 15
    Caption = ':'
  end
  object lblPDoppelpunkt2: TLabel
    Left = 192
    Top = 216
    Width = 3
    Height = 15
    Caption = ':'
  end
  object lblStunde: TLabel
    Left = 80
    Top = 101
    Width = 24
    Height = 31
    Alignment = taRightJustify
    AutoSize = False
    Caption = '00'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -23
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lblMinute: TLabel
    Left = 121
    Top = 101
    Width = 24
    Height = 31
    Caption = '00'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -23
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lblSekunde: TLabel
    Left = 162
    Top = 101
    Width = 24
    Height = 31
    Caption = '00'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -23
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lblStundentrenner: TLabel
    Left = 110
    Top = 101
    Width = 5
    Height = 31
    Caption = ':'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -23
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lblMinutentrenner: TLabel
    Left = 151
    Top = 101
    Width = 5
    Height = 31
    Caption = ':'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -23
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object lblDoppelpunkt3: TLabel
    Left = 683
    Top = 67
    Width = 3
    Height = 15
    Caption = ':'
    Enabled = False
  end
  object lblDoppelpunkt4: TLabel
    Left = 747
    Top = 67
    Width = 3
    Height = 15
    Caption = ':'
    Enabled = False
  end
  object lblOffset: TLabel
    Left = 162
    Top = 64
    Width = 24
    Height = 31
    Alignment = taRightJustify
    Caption = '00'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -23
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
    Visible = False
  end
  object lblOffsesEdit: TLabel
    Left = 403
    Top = 30
    Width = 211
    Height = 15
    Caption = 'Verz'#246'gerung in Sekunden vor dem Start:'
  end
  object lblLaufzeit: TLabel
    Left = 15
    Top = 216
    Width = 44
    Height = 15
    Caption = 'Laufzeit:'
  end
  object lblZwischenalarm: TLabel
    Left = 450
    Top = 67
    Width = 164
    Height = 15
    Caption = 'Zwischenalarm wiederkehrend:'
  end
  object lblAktualisierungsrate: TLabel
    Left = 420
    Top = 101
    Width = 194
    Height = 15
    Caption = 'Aktualisierungsrate in Millisekunden:'
  end
  object lblZaehlrichtung: TLabel
    Left = 543
    Top = 169
    Width = 71
    Height = 15
    Caption = 'Z'#228'hlrichtung:'
  end
  object lblArt: TLabel
    Left = 40
    Top = 176
    Width = 19
    Height = 15
    Caption = 'Art:'
  end
  object lblSignalart: TLabel
    Left = 562
    Top = 202
    Width = 52
    Height = 15
    Caption = 'Signaltyp:'
  end
  object lblEinstellungenSpeichern: TLabel
    Left = 530
    Top = 231
    Width = 84
    Height = 15
    Caption = 'Beim Schlie'#223'en:'
  end
  object lblBeiNaechstemStartNeuLaden: TLabel
    Left = 506
    Top = 260
    Width = 108
    Height = 15
    Caption = 'Beim n'#228'chsten Start:'
  end
  object lblZwischenWertSek: TLabel
    Left = 429
    Top = 135
    Width = 185
    Height = 15
    Caption = 'Verz'#246'gerung zw. Zwischenalarmen:'
  end
  object edtOffset: TEdit
    Left = 628
    Top = 27
    Width = 177
    Height = 23
    Enabled = False
    NumbersOnly = True
    TabOrder = 11
  end
  object edtAddStunden: TEdit
    Left = 73
    Top = 213
    Width = 49
    Height = 23
    Hint = 'Stunden'
    NumbersOnly = True
    ParentShowHint = False
    ShowHint = True
    TabOrder = 1
  end
  object edtAddMinuten: TEdit
    Left = 137
    Top = 213
    Width = 49
    Height = 23
    Hint = 'Minuten'
    NumbersOnly = True
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
  end
  object edtAddSekunden: TEdit
    Left = 201
    Top = 213
    Width = 49
    Height = 23
    Hint = 'Sekunden'
    NumbersOnly = True
    ParentShowHint = False
    ShowHint = True
    TabOrder = 3
  end
  object btnStartTimer: TButton
    Left = 15
    Top = 261
    Width = 75
    Height = 25
    Caption = '&Start'
    Default = True
    TabOrder = 4
    OnClick = btnStartTimerClick
  end
  object edtZWASTunden: TEdit
    Left = 628
    Top = 64
    Width = 49
    Height = 23
    Hint = 'Stunden'
    Enabled = False
    NumbersOnly = True
    ParentShowHint = False
    ShowHint = True
    TabOrder = 12
  end
  object edtZWAMinuten: TEdit
    Left = 692
    Top = 64
    Width = 49
    Height = 23
    Hint = 'Minuten'
    Enabled = False
    NumbersOnly = True
    ParentShowHint = False
    ShowHint = True
    TabOrder = 13
  end
  object edtZWASekunden: TEdit
    Left = 756
    Top = 64
    Width = 49
    Height = 23
    Hint = 'Sekunden'
    Enabled = False
    NumbersOnly = True
    ParentShowHint = False
    ShowHint = True
    TabOrder = 14
  end
  object cbxAktualisierungsrate: TComboBox
    Left = 628
    Top = 98
    Width = 177
    Height = 23
    Enabled = False
    ItemIndex = 4
    TabOrder = 15
    Text = '500 (Standardeinstellung)'
    Items.Strings = (
      '20 (nicht empfohlen)'
      '50 (nicht empfohlen)'
      '100'
      '200'
      '500 (Standardeinstellung)'
      '1000 (ggf. springende Anzeige)')
  end
  object btnStopTimer: TButton
    Left = 175
    Top = 261
    Width = 75
    Height = 25
    Caption = 'S&topp'
    Enabled = False
    TabOrder = 5
    OnClick = btnStopTimerClick
  end
  object cbxZaehlrichtung: TComboBox
    Left = 628
    Top = 166
    Width = 177
    Height = 23
    Enabled = False
    ItemIndex = 0
    TabOrder = 17
    Text = 'Aufsteigend'
    Items.Strings = (
      'Aufsteigend'
      'Absteigend')
  end
  object cbxArt: TComboBox
    Left = 73
    Top = 173
    Width = 177
    Height = 23
    ItemIndex = 1
    TabOrder = 0
    Text = 'Eieruhr'
    OnChange = cbxArtChange
    Items.Strings = (
      'Stoppuhr'
      'Eieruhr')
  end
  object btnErweiterteEinstellungen: TButton
    Left = 288
    Top = 24
    Width = 89
    Height = 49
    Caption = '&Erweiterte'#13#10'Einstellungen'
    TabOrder = 9
    WordWrap = True
    OnClick = btnErweiterteEinstellungenClick
  end
  object cbSignalton: TCheckBox
    Left = 628
    Top = 202
    Width = 77
    Height = 17
    Caption = 'Signalton'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 18
  end
  object cbSignalnachricht: TCheckBox
    Left = 728
    Top = 202
    Width = 77
    Height = 17
    Caption = 'Dialog'
    Checked = True
    Enabled = False
    State = cbChecked
    TabOrder = 19
  end
  object cbSpeichernBeimSchliessen: TCheckBox
    Left = 628
    Top = 231
    Width = 177
    Height = 17
    Caption = 'Einstellungen speichern'
    Enabled = False
    TabOrder = 20
    OnClick = cbSpeichernBeimSchliessenClick
  end
  object cbLadenBeiNaechstemStart: TCheckBox
    Left = 665
    Top = 260
    Width = 140
    Height = 17
    Caption = 'Erneut laden'
    Enabled = False
    TabOrder = 21
  end
  object btnKonfigurationLaden: TButton
    Left = 15
    Top = 15
    Width = 75
    Height = 25
    Caption = '&Laden...'
    TabOrder = 7
    OnClick = btnKonfigurationLadenClick
  end
  object btnKonfigurationSpeichern: TButton
    Left = 175
    Top = 15
    Width = 75
    Height = 25
    Caption = 'S&peichern...'
    TabOrder = 8
    OnClick = btnKonfigurationSpeichernClick
  end
  object btnSchliessen: TButton
    Left = 288
    Top = 261
    Width = 89
    Height = 25
    Cancel = True
    Caption = 'Prog. &beenden'
    ModalResult = 8
    TabOrder = 6
    OnClick = btnSchliessenClick
  end
  object edtZwischenWertSek: TEdit
    Left = 628
    Top = 132
    Width = 177
    Height = 23
    Enabled = False
    NumbersOnly = True
    TabOrder = 16
  end
  object btnZwischenzeit: TButton
    Left = 288
    Top = 165
    Width = 89
    Height = 25
    Caption = '&Zwischenzeit'
    Enabled = False
    TabOrder = 10
    OnClick = btnZwischenzeitClick
  end
end
