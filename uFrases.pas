unit uFrases;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, IBDatabase, IBCustomDataSet, IBQuery, StdCtrls, ExtCtrls,
  DBCtrls, Mask, IBTable, Buttons;

type
  TFormFrases = class(TForm)
    DB: TIBDatabase;
    Trans: TIBTransaction;
    IBFrases: TIBTable;
    IBFrasesAUTOR: TIBStringField;
    IBFrasesFRASE: TIBStringField;
    Label1: TLabel;
    EditFrase: TDBEdit;
    dsFrases: TDataSource;
    Label2: TLabel;
    MemoFrase: TDBMemo;
    Panel1: TPanel;
    DBNavigator1: TDBNavigator;
    SpeedAdicionar: TSpeedButton;
    SpeedSalvar: TSpeedButton;
    SpeedCancelar: TSpeedButton;
    SpeedExcluir: TSpeedButton;
    procedure SpeedAdicionarClick(Sender: TObject);
    procedure SpeedExcluirClick(Sender: TObject);
    procedure SpeedSalvarClick(Sender: TObject);
    procedure SpeedCancelarClick(Sender: TObject);
    procedure IBFrasesBeforeDelete(DataSet: TDataSet);
    procedure dsFrasesStateChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormFrases: TFormFrases;

implementation

{$R *.dfm}

procedure TFormFrases.SpeedAdicionarClick(Sender: TObject);
begin
  dsFrases.DataSet.Append;
end;

procedure TFormFrases.SpeedExcluirClick(Sender: TObject);
begin
  dsFrases.DataSet.Delete;
end;

procedure TFormFrases.SpeedSalvarClick(Sender: TObject);
begin
  dsFrases.DataSet.Post;
end;

procedure TFormFrases.SpeedCancelarClick(Sender: TObject);
begin
  dsFrases.DataSet.Cancel;
end;

procedure TFormFrases.IBFrasesBeforeDelete(DataSet: TDataSet);
begin
  if MessageDlg('Deletar a frase de ' + IBFrasesAUTOR.AsString
    + '?',mtConfirmation,mbYesNoCancel,0) <> idYes then
    Abort;
end;

procedure TFormFrases.dsFrasesStateChange(Sender: TObject);
begin
  case dsFrases.State of
  dsBrowse:
    if dsFrases.DataSet.RecordCount > 0 then
    begin
      DBNavigator1.Enabled := true;
      SpeedAdicionar.Enabled := true;
      SpeedExcluir.Enabled := true;
      SpeedSalvar.Enabled := false;
      SpeedCancelar.Enabled := false;
    end
    else
    begin
      DBNavigator1.Enabled := false;
      SpeedAdicionar.Enabled := true;
      SpeedExcluir.Enabled := false;
      SpeedSalvar.Enabled := false;
      SpeedCancelar.Enabled := false;
    end;
  dsEdit,dsInsert:
    begin
      DBNavigator1.Enabled := false;
      SpeedAdicionar.Enabled := false;
      SpeedExcluir.Enabled := false;
      SpeedSalvar.Enabled := true;
      SpeedCancelar.Enabled := true;
    end;
  end;
end;

end.
