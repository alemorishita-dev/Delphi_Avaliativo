unit Domain.ExercicioBase;

interface

uses
  System.SysUtils,
  Utils.Console,
  Domain.IExercicio;

type
  TExercicioBase = class(TInterfacedObject, IExercicio)
  protected
    function LerInteiro(const Prompt: string): Integer;
    function LerDouble(const Prompt: string): Double;
    function LerString(const pMensagem: string): string;
    procedure LimparTela;

    procedure Executar; virtual; abstract;
    function Numero: string; virtual; abstract;
  end;

implementation

{ TExercicioBase }

function TExercicioBase.LerInteiro(const Prompt: string): Integer;
begin
  while True do
  begin
    Write(Prompt);
    try
      Readln(Result);
      Exit;
    except
      on E: Exception do
        Writeln('Entrada invalida! Digite um numero inteiro.');
    end;
  end;
end;

function TExercicioBase.LerString(const pMensagem: string): string;
begin
  Write(pMensagem);
  Readln(Result);
  Result := Result.Trim;
end;

function TExercicioBase.LerDouble(const Prompt: string): Double;
begin
  while True do
  begin
    Write(Prompt);
    try
      Readln(Result);
      Exit;
    except
      on E: Exception do
        Writeln('Entrada inválida! Digite um valor numérico (ex: 10,5).');
    end;
  end;
end;

procedure TExercicioBase.LimparTela;
begin
  Utils.Console.LimparConsole;
end;

end.
