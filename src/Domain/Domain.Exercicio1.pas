unit Domain.Exercicio1;

interface

uses
  System.SysUtils, Domain.ExercicioBase,
  FireDAC.Comp.Client, FireDAC.Phys.MSSQL, FireDAC.Stan.Def, FireDAC.Stan.Async,
  FireDAC.DApt;

type
  TCliente = class
  public
    Id: Integer;
    Nome: string;
    Cpf: string;
  end;

  TVeiculo = class
  public
    Id: Integer;
    Modelo: string;
    DataLancamento: string;
  end;

  TVenda = class
  public
    Id: Integer;
    IdCliente: Integer;
    IdCarro: Integer;
    DataVenda: string;
  end;

  TArrayClientes = array of TCliente;

  TExercicio1 = class(TExercicioBase)
  private
    FConnection: TFDConnection;

    procedure ConfigurarConexao;
    procedure InserirDadosBD(pSQL: string);
    function ExecutarSql(pEhModificador: Boolean; pSQL: string): string;

    function ObterGanhadores(const pSQL: string): TArrayClientes;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Executar(); override;
    function Numero: string; override;
  end;

implementation

uses Data.DB;

{ TExercicio1 }

procedure TExercicio1.ConfigurarConexao;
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

constructor TExercicio1.Create;
begin
  inherited;
  FConnection := TFDConnection.Create(nil);
  ConfigurarConexao;
end;

destructor TExercicio1.Destroy;
begin
  FConnection.Free;
  inherited;
end;

procedure TExercicio1.Executar;
var
  lSQL: string;
  I: Integer;
  lGanhadores: TArrayClientes;
begin
  LimparTela;

  Writeln('--> Executando Exercicio 1 ');
  Writeln('');
  try
    try
      if not FConnection.Connected then
        FConnection.Connected := True;

      Writeln('A Taif teve a brilhante ideia de lancar um carro chamado Marea, vendeu muito bem porém o carro');
      Writeln('acabou dando vários problemas para os donos, e a Taif como pensa nos clientes vai realizar um');
      Writeln('sorteio, o clientes que ganharem o sorteio ela vai dar um crédito de R$ 50,00 na compra do próximo');
      Writeln('carro, as regras do sorteio são:');
      Writeln;

      Writeln('Apenas os 15 primeiros clientes ganham, por ordem da data da venda.');
      Writeln('Apenas clientes que o número de cpf comece com o digito 0 podem concorrer.');
      Writeln('Apenas os clientes que compraram carros de data de lancamento de 2021 concorrem.');
      Writeln('Se o cliente comprou dois carros do modelo Marea está desclassificado.');
      Writeln;

      Writeln('1) Gerando o script de criacao das Tabelas...');
      lSQL := 'DROP TABLE IF EXISTS clientes;' +
              'DROP TABLE IF EXISTS veiculos;' +
              'DROP TABLE IF EXISTS vendas;' +
              'CREATE TABLE clientes (id INT PRIMARY KEY IDENTITY(1,1), nome VARCHAR(50), cpf VARCHAR(14)); ' +
              'CREATE TABLE veiculos (id INT PRIMARY KEY IDENTITY(1,1), modelo VARCHAR(50), data_lancamento VARCHAR(10)); ' +
              'CREATE TABLE vendas (id INT IDENTITY(1,1) PRIMARY KEY, id_cliente INT, id_carro INT, data_venda VARCHAR(10));';
      ExecutarSql(True, lSQL);
      Writeln;

      lSQL := 'INSERT INTO clientes(nome, cpf) VALUES(''Pedro'', ''01122233344''); ' +
              'INSERT INTO clientes(nome, cpf) VALUES(''Joao'', ''02233344455''); ' +
              'INSERT INTO clientes(nome, cpf) VALUES(''Tiago'', ''13344455566''); ' +
              'INSERT INTO clientes(nome, cpf) VALUES(''Andre'', ''04455566677''); ' +
              'INSERT INTO clientes(nome, cpf) VALUES(''Felipe'', ''05566677788''); ' +
              'INSERT INTO clientes(nome, cpf) VALUES(''Bartolomeu'', ''06677788899''); ' +
              'INSERT INTO clientes(nome, cpf) VALUES(''Mateus'', ''07788899900'');';
      InserirDadosBD(lSQL);
      Writeln;

      Writeln('-> Populando a tabela de veiculos...');
      lSQL := 'INSERT INTO veiculos(modelo, data_lancamento) VALUES ' +
              '(''MAREA'',   ''2021-01-15''), ' +
              '(''UNO'',     ''2021-06-01''), ' +
              '(''GOL'',     ''2020-11-20''), ' +
              '(''PALIO'',   ''2021-03-10''), ' +
              '(''SANTANA'', ''2022-02-18'');';
      InserirDadosBD(lSQL);
      Writeln;

      Writeln('-> Populando o historico de vendas para os testes...');
      lSQL := 'INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(1, 2, ''2022-05-10''); ' +
              'INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(2, 1, ''2022-03-20''); ' +
              'INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(6, 4, ''2022-01-15''); ' +
              'INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(3, 2, ''2022-02-01''); ' +
              'INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(5, 5, ''2022-08-01''); ' +
              'INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(4, 2, ''2022-03-10''); ' +
              'INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(4, 1, ''2022-06-01''); ' +
              'INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(4, 1, ''2022-07-10''); ';
      InserirDadosBD(lSQL);
      Writeln;

      lSQL := 'SELECT COUNT(v.id) AS qtd_marea_vendidos FROM vendas v ' +
              ' INNER JOIN veiculos ve ON ve.id = v.id_carro '+
              ' WHERE ve.modelo = ''MAREA'';';
      Writeln('2) A quantidade de vendas do carro Marea: ' + ExecutarSql(False, lSQL));

      Writeln;

      lSQL := 'SELECT COUNT(v.id) AS qtd_uno FROM vendas v ' +
              ' INNER JOIN clientes c ON c.id = v.id_cliente ' +
              ' INNER JOIN veiculos ve ON ve.id = v.id_carro ' +
              ' WHERE ve.modelo = ''UNO'' GROUP BY c.nome;';
      Writeln('3) A quantidade de vendas do carro Uno por cliente:' + ExecutarSql(False, lSQL));
      Writeln;

      lSQL := 'SELECT COUNT(c.id) AS clientes_sem_venda FROM clientes c ' +
              'LEFT JOIN vendas v ON v.id_cliente = c.id WHERE v.id IS NULL;';
      Writeln('4) A quantidade de clientes que nao efetuaram venda: ' + ExecutarSql(False, lSQL));
      Writeln;

      lSQL := 'WITH ContagemMarea AS ( ' +
              '     SELECT v_sub.id_cliente, COUNT(v_sub.id) AS total_marea FROM vendas AS v_sub ' +
              '      INNER JOIN veiculos ve_sub ON ve_sub.id = v_sub.id_carro ' +
              '      WHERE ve_sub.modelo = ''MAREA'' ' +
              '      GROUP BY v_sub.id_cliente) ' +

             'SELECT TOP 15 c.nome, c.cpf FROM vendas AS v ' +
             ' INNER JOIN clientes c ON c.id = v.id_cliente ' +
             ' INNER JOIN veiculos ve ON ve.id = v.id_carro ' +
             '  LEFT JOIN ContagemMarea CM ON CM.id_cliente = c.id ' +
             ' WHERE c.cpf LIKE ''0%'' AND LEFT(ve.data_lancamento, 4) = ''2021'' ' +
             '   AND (CM.total_marea < 2 OR CM.total_marea IS NULL) ' +
             ' ORDER BY v.data_venda ASC;';
      Writeln('5 - Os clientes sorteados (Ganhadores oficiais): ');
      Writeln;

      lGanhadores := ObterGanhadores(lSQL);

      if Length(lGanhadores) > 0 then
        for I := 0 to Length(lGanhadores) - 1 do
          Writeln('   - ' + lGanhadores[I].Nome + ' | CPF: ' + lGanhadores[I].Cpf);

      for I := 0 to Length(lGanhadores) - 1 do
        lGanhadores[I].Free;

      Writeln;

      lSQL := 'WITH ClientesSorteados AS ( ' +
             '    SELECT DISTINCT c.id FROM vendas AS v ' +
             '     INNER JOIN clientes c ON c.id = v.id_cliente ' +
             '     INNER JOIN veiculos ve ON ve.id = v.id_carro ' +
             '     WHERE c.cpf LIKE ''0%'' ' +
             '       AND LEFT(ve.data_lancamento, 4) = ''2021'') ' +
             'DELETE v FROM vendas v ' +
             '  LEFT JOIN ClientesSorteados CS ON CS.id = v.id_cliente ' +
             ' WHERE CS.id IS NULL;';
      ExecutarSql(True, lSQL);

      lSQL := 'WITH ClientesSorteados AS ( ' +
              '    SELECT DISTINCT c.id FROM vendas AS v ' +
              '     INNER JOIN clientes c ON c.id = v.id_cliente ' +
              '     INNER JOIN veiculos ve ON ve.id = v.id_carro ' +
              '     WHERE c.cpf LIKE ''0%'' ' +
              '       AND LEFT(ve.data_lancamento, 4) = ''2021'') ' +
              'SELECT DISTINCT c.nome, c.cpf FROM clientes c ' +
              '  LEFT JOIN ClientesSorteados CS ON CS.id = c.id ' +
              ' WHERE CS.id IS NULL;';

      Writeln('2. EXCLUSAO: Excluir vendas de clientes nao sorteados (Sem utilizar IN): ' + ExecutarSql(False, lSQL));
      Writeln;
    except
    on E: EInOutError do
      raise Exception.Create('Erro na entrada de dados. Digite apenas números.');
    end;

  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end;

function TExercicio1.ExecutarSql(pEhModificador: Boolean; pSQL: string): string;
var
  lQuery: TFDQuery;
  lListaFormatada: string;
begin
  lQuery := TFDQuery.Create(nil);
  try
    lQuery.Connection := FConnection;
    lQuery.SQL.Text := pSQL;

    if pEhModificador then
    begin
      lQuery.ExecSQL;
      Result := 'Comando executado com sucesso (Registros afetados: ' + IntToStr(lQuery.RowsAffected) + ').';
    end
    else
    begin
      lQuery.Open;

      if not lQuery.IsEmpty then
      begin
        if lQuery.FieldCount > 1 then
        begin
          lListaFormatada := sLineBreak;

          while not lQuery.Eof do
          begin
            lListaFormatada := lListaFormatada + '   - ' +
                               lQuery.Fields[0].AsString + ' | CPF: ' +
                               lQuery.Fields[1].AsString + sLineBreak;
            LQuery.Next;
          end;

          Result := lListaFormatada;
        end
        else
        begin
          Result := lQuery.Fields[0].AsString;
        end;
      end
      else
        Result := 'Nenhum registro encontrado.';
    end;

  except
    on E: Exception do
      Result := 'Erro: ' + E.Message;
  end;

  lQuery.Free;
end;

procedure TExercicio1.InserirDadosBD(pSQL: string);
begin
  try
    FConnection.ExecSQL(pSQL);

    Writeln('Carga de dados realizada com sucesso.');
  except
    on E: Exception do
    begin
      Writeln('Falha ao inserir registros: ', E.Message);
    end;
  end;
end;

function TExercicio1.Numero: string;
begin
  Result:= '1';
end;

function TExercicio1.ObterGanhadores(const pSQL: string): TArrayClientes;
var
  lQuery: TFDQuery;
  lCliente: TCliente;
  lContador: Integer;
begin
  SetLength(Result, 0);
  lContador := 0;

  lQuery := TFDQuery.Create(nil);
  try
    lQuery.Connection := FConnection;
    lQuery.SQL.Text := pSQL;
    lQuery.Open;

    while not lQuery.Eof do
    begin
      inc(lContador);
      SetLength(Result, lContador);

      lCliente := TCliente.Create;
      lCliente.Nome := lQuery.Fields[0].AsString;
      lCliente.Cpf  := lQuery.Fields[1].AsString;

      Result[lContador - 1] := lCliente;

      lQuery.Next;
    end;

  except
    on E: Exception do
      Writeln('Erro ao montar array de ganhadores: ', E.Message);
  end;
  lQuery.Free;
end;

end.
