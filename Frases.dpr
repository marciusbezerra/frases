program Frases;

uses
  Forms,
  uFrases in 'uFrases.pas' {FormFrases};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TFormFrases, FormFrases);
  Application.Run;
end.
