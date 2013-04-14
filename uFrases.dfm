object FormFrases: TFormFrases
  Left = 192
  Top = 107
  Width = 691
  Height = 367
  Caption = 'BANCO DE FRASES'
  Color = clBtnFace
  Font.Charset = ANSI_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Arial'
  Font.Style = []
  OldCreateOrder = False
  DesignSize = (
    683
    340)
  PixelsPerInch = 96
  TextHeight = 14
  object Label1: TLabel
    Left = 8
    Top = 8
    Width = 30
    Height = 14
    Caption = 'Autor:'
    FocusControl = EditFrase
  end
  object Label2: TLabel
    Left = 8
    Top = 71
    Width = 31
    Height = 14
    Caption = 'Frase:'
  end
  object EditFrase: TDBEdit
    Left = 8
    Top = 24
    Width = 321
    Height = 24
    Anchors = [akLeft, akTop, akRight]
    DataField = 'AUTOR'
    DataSource = dsFrases
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
  end
  object MemoFrase: TDBMemo
    Left = 8
    Top = 87
    Width = 665
    Height = 193
    Anchors = [akLeft, akTop, akRight, akBottom]
    DataField = 'FRASE'
    DataSource = dsFrases
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -37
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    MaxLength = 500
    ParentFont = False
    ScrollBars = ssVertical
    TabOrder = 1
  end
  object Panel1: TPanel
    Left = 0
    Top = 299
    Width = 683
    Height = 41
    Align = alBottom
    BevelOuter = bvLowered
    TabOrder = 2
    object SpeedAdicionar: TSpeedButton
      Left = 240
      Top = 8
      Width = 97
      Height = 25
      Caption = '&Nova'
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        04000000000080000000CE0E0000C40E00001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00900000000000
        0009987777777777770998FFFFFFFFFFF70998FFFFFC4FFFF70998FFFFFC4FFF
        F70998FFFFFC4FFFF70998FF44444444F70998FFCCCC4CCCF70998FFFFFC4FFF
        F70998FFFFFC4FFFF70998FFFFFC4FFFF70998FFFFFFFFFFF70998FFFFFFFFF0
        000998FFFFFFFFF7F89998FFFFFFFFF789999888888888889999}
      OnClick = SpeedAdicionarClick
    end
    object SpeedSalvar: TSpeedButton
      Left = 475
      Top = 8
      Width = 97
      Height = 25
      Caption = '&Grava'
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        04000000000080000000CE0E0000C40E00001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00900000000000
        000988888000000888808F7778888807F7808F7778078807F7808F7778078807
        F7808F777788888877808F777777777777808F77FFFFFFFF77808F7FFFFFFFFF
        F7808F7FFFFFFFFFF7808F7FFFFFFFFFF7808F7FFFFFFFFFF7808F7FFFFFFFFF
        F7808F777777777770808FFFFFFFFFFFF7809888888888888889}
      OnClick = SpeedSalvarClick
    end
    object SpeedCancelar: TSpeedButton
      Left = 576
      Top = 8
      Width = 97
      Height = 25
      Caption = '&Descarta'
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        04000000000080000000CE0E0000D80E00001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777777777777777777777777777777777777777777777777777777777777777
        7777777777777778477777444447777748777744447777777477774447777777
        7477774474777777747777477748777748777777777844448777777777777777
        7777777777777777777777777777777777777777777777777777}
      OnClick = SpeedCancelarClick
    end
    object SpeedExcluir: TSpeedButton
      Left = 342
      Top = 8
      Width = 97
      Height = 25
      Caption = '&Excluir'
      Flat = True
      Glyph.Data = {
        F6000000424DF600000000000000760000002800000010000000100000000100
        04000000000080000000CE0E0000D80E00001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00777777777777
        7777777777777777777777777777777771F77771F7777777777777111F777777
        1F7777111F777771F777777111F77711F7777777111F711F77777777711111F7
        7777777777111F7777777777711111F777777777111F71F77777771111F77711
        F77771111F7777711F77711F7777777711F77777777777777777}
      OnClick = SpeedExcluirClick
    end
    object DBNavigator1: TDBNavigator
      Left = 8
      Top = 8
      Width = 224
      Height = 25
      DataSource = dsFrases
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
      Flat = True
      TabOrder = 0
    end
  end
  object DB: TIBDatabase
    Connected = True
    DatabaseName = 'c:\Servicos\Para o CD RW\Prog\Interbase\Frases.gdb'
    Params.Strings = (
      'user_name=sysdba'
      'password=masterkey')
    LoginPrompt = False
    DefaultTransaction = Trans
    IdleTimer = 0
    SQLDialect = 3
    TraceFlags = []
    Left = 408
    Top = 16
  end
  object Trans: TIBTransaction
    Active = True
    AutoStopAction = saNone
    Left = 376
    Top = 16
  end
  object IBFrases: TIBTable
    Database = DB
    Transaction = Trans
    BeforeDelete = IBFrasesBeforeDelete
    Active = True
    BufferChunks = 1000
    CachedUpdates = False
    FieldDefs = <
      item
        Name = 'AUTOR'
        DataType = ftString
        Size = 50
      end
      item
        Name = 'FRASE'
        DataType = ftString
        Size = 500
      end>
    StoreDefs = True
    TableName = 'FRASES'
    Left = 440
    Top = 16
    object IBFrasesAUTOR: TIBStringField
      FieldName = 'AUTOR'
      Size = 50
    end
    object IBFrasesFRASE: TIBStringField
      FieldName = 'FRASE'
      Size = 500
    end
  end
  object dsFrases: TDataSource
    DataSet = IBFrases
    OnStateChange = dsFrasesStateChange
    Left = 480
    Top = 16
  end
end
