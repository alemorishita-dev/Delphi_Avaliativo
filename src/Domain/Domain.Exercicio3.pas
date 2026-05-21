unit Domain.Exercicio3;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  Domain.ExercicioBase,
  FireDAC.Comp.Client, FireDAC.Phys.MSSQL, FireDAC.Stan.Def, FireDAC.Stan.Async,
  FireDAC.DApt;

type
  TProduto = record
    ID: Integer;
    Nome: string;
    IdProdutoRegra: Integer;
  end;

  TExercicio3 = class(TExercicioBase)
  private
    FConnection: TFDConnection;

    procedure ConfigurarConexao;
    procedure CriarTabelasNoBanco;
    function GravarProduto(const pProduto: TProduto): Boolean;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Executar; override;
    function Numero: string; override;
  end;

implementation

{ TExercicio3 }

procedure TExercicio3.ConfigurarConexao;
begin
  FConnection.Params.Clear;
  FConnection.DriverName := 'MSSQL';

  FConnection.Params.Add('Server=ALEXANDRE-PC\SQLEXPRESS');
  FConnection.Params.Add('OSAuthent=Yes');
  FConnection.Params.Add('Database=db_teste_avaliativo');
  FConnection.Params.Add('LoginPrompt=False');
  FConnection.Params.Add('Encrypt=Optional');

  try
    FConnection.Connected := True;
  except
    on E: Exception do
      Writeln('Erro critical ao conectar no banco: ', E.Message);
  end;
end;

constructor TExercicio3.Create;
begin
  inherited;
  FConnection := TFDConnection.Create(nil);
  ConfigurarConexao;
end;

destructor TExercicio3.Destroy;
begin
  FConnection.Free;
  inherited;
end;

procedure TExercicio3.CriarTabelasNoBanco;
var
  lQuery: TFDQuery;
begin
  lQuery := TFDQuery.Create(nil);
  try
    lQuery.Connection := FConnection;

    lQuery.SQL.Clear;
    lQuery.SQL.Text := 'DROP TABLE IF EXISTS PRODUTOS; ' +
                       'DROP TABLE IF EXISTS PRODUTOREGRA; ' +
                       'CREATE TABLE PRODUTOREGRA ( ' +
                       '             ID INT IDENTITY(1,1), ' +
                       '             DESCRICAO VARCHAR(100) NOT NULL, ' +
                       'CONSTRAINT PK_PRODUTOREGRA PRIMARY KEY (ID) ); ' +
                       'INSERT INTO PRODUTOREGRA (DESCRICAO) VALUES (''REGRA PADRAO EXERCICIO'');';
    lQuery.ExecSQL;

    lQuery.SQL.Clear;
    lQuery.SQL.Text := ' CREATE TABLE PRODUTOS ( ' +
                       '        ID INT IDENTITY(1,1), ' +
                       '        NOME VARCHAR(100) NOT NULL, ' +
                       '        IDPRODUTOREGRA INT NOT NULL, ' +
                       '        CONSTRAINT PK_PRODUTOS PRIMARY KEY (ID), ' +
                       '        CONSTRAINT FK_PRODUTOS_PRODUTOREGRA FOREIGN KEY (IDPRODUTOREGRA) REFERENCES PRODUTOREGRA (ID) ' +
                       ' ); ';
    lQuery.ExecSQL;
  finally
    lQuery.Free;
  end;
end;

procedure TExercicio3.Executar;
var
  lListaProdutos: TList<TProduto>;
  Produto: TProduto;
  I: Integer;
begin
  inherited;

  LimparTela;

  Writeln('--> Executando Exercicio 3 ');
  Writeln('');

  try
    if not FConnection.Connected then
      FConnection.Connected := True;

    CriarTabelasNoBanco;

    Writeln('--- Processando Lista de Produtos ---');
    Writeln('');

    lListaProdutos := TList<TProduto>.Create;
    try
      for I := 1 to 10 do
      begin
        Produto.Nome := 'Produto ' + I.ToString;
        Produto.IdProdutoRegra := 1; // I;

        lListaProdutos.Add(Produto);
      end;

      for Produto in lListaProdutos do
      begin
        if GravarProduto(Produto) then
          Writeln(Format('%s com o Produto Regra FK %d inserido com sucesso.', [Produto.Nome, Produto.IdProdutoRegra]))
        else
          Writeln('Não foi possível registrar produto.');
      end;

    finally
      lListaProdutos.Free;
    end;

    Writeln('');
    Writeln('Processo finalizado. Pressione Enter para voltar.');
    Readln;

  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end;

function TExercicio3.GravarProduto(const pProduto: TProduto): Boolean;
var
  lQuery: TFDQuery;
begin
  if not FConnection.Connected then
    FConnection.Connected := True;

  lQuery := TFDQuery.Create(nil);
  try
    lQuery.Connection := FConnection;

    lQuery.SQL.Text := 'INSERT INTO PRODUTOS (NOME, IDPRODUTOREGRA) VALUES (:NOME, :IDPRODUTOREGRA)';

    lQuery.ParamByName('NOME').AsString := pProduto.Nome;
    lQuery.ParamByName('IDPRODUTOREGRA').AsInteger := pProduto.IdProdutoRegra;

    lQuery.ExecSQL;

    Result := True;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;

  lQuery.Free;
end;

function TExercicio3.Numero: string;
begin
  Result := '3';
end;

end.
