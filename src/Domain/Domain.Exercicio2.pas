unit Domain.Exercicio2;

interface

uses
  System.SysUtils,
  Domain.ExercicioBase;

type
  TExercicio2 = class(TExercicioBase)
  private
    function ValidaCSTEmpresa(ACST, AEstadoEmpresa, AEstadoPessoa: string): Boolean;
  public
    procedure Executar(); override;
    function Numero: string; override;
  end;

implementation

{ TExercicio2 }

procedure TExercicio2.Executar;
var
  lInputCST: string;
  lInputEstadoEmpresa: string;
  lInputEstadoPessoa: string;
  lResultado: Boolean;
begin
  try
    Writeln('--> Executando Exercicio 2 ');

    Write('Digite o CST (ex: 020): ');
    Readln(lInputCST);

    Write('Digite o Estado da Empresa (ex: PR): ');
    Readln(lInputEstadoEmpresa);

    Write('Digite o Estado da Pessoa/Cliente (ex: SP): ');
    Readln(lInputEstadoPessoa);

    Writeln('-----------------------------------');
    Writeln('Processando validação...');

    lResultado := ValidaCSTEmpresa(lInputCST.Trim.ToUpper, lInputEstadoEmpresa.Trim.ToUpper,
      lInputEstadoPessoa.Trim.ToUpper);

    if lResultado then
      Writeln('Validação: True')
    else
      Writeln('Validação: False');

    Writeln('-----------------------------------');

  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end;

function TExercicio2.Numero: string;
begin
  Result := '2';
end;

function TExercicio2.ValidaCSTEmpresa(ACST, AEstadoEmpresa, AEstadoPessoa: string): Boolean;
begin
  Result := ((ACST = '010') and ((AEstadoEmpresa = 'PR') or (AEstadoPessoa = 'SP'))) or
     ((ACST = '010') and ((AEstadoEmpresa = 'PR') or (AEstadoPessoa <> 'SC'))) or
     ((ACST = '010') and ((AEstadoEmpresa = 'PR') or (AEstadoPessoa <> 'RJ'))) or
     ((ACST = '020') and ((AEstadoEmpresa <> 'SP') and (AEstadoPessoa = 'SP')));
end;

end.
