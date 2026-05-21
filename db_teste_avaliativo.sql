use teste_avaliativo

DROP TABLE IF EXISTS clientes;
DROP TABLE IF EXISTS veiculos;
DROP TABLE IF EXISTS vendas;

CREATE TABLE clientes(
  id INTEGER PRIMARY KEY IDENTITY(1,1),
  nome VARCHAR(100),
  cpf VARCHAR(11) NOT NULL
);

CREATE TABLE veiculos(
  id INTEGER PRIMARY KEY IDENTITY(1,1),
  modelo VARCHAR(30),
  data_lancamento DATE
);

CREATE TABLE vendas(
  id INTEGER PRIMARY KEY IDENTITY(1,1),
  id_cliente INTEGER,
  id_carro INTEGER,
  data_venda DATE
);

/*
 SELECT * FROM clientes;
 SELECT * FROM veiculos;
 SELECT * FROM vendas;
 */

INSERT INTO clientes(nome, cpf) VALUES('Pedro', '01122233344');
INSERT INTO clientes(nome, cpf) VALUES('João', '02233344455'); 
INSERT INTO clientes(nome, cpf) VALUES('Tiago', '13344455566'); 
INSERT INTO clientes(nome, cpf) VALUES('André', '04455566677');
INSERT INTO clientes(nome, cpf) VALUES('Felipe', '05566677788');
INSERT INTO clientes(nome, cpf) VALUES('Bartolomeu', '06677788899');

INSERT INTO veiculos(modelo, data_lancamento) VALUES('MAREA', '2020-1-1');
INSERT INTO veiculos(modelo, data_lancamento) VALUES('MAREA', '2021-1-1');
INSERT INTO veiculos(modelo, data_lancamento) VALUES('UNO', '2020-06-01');
INSERT INTO veiculos(modelo, data_lancamento) VALUES('UNO', '2021-06-01');
INSERT INTO veiculos(modelo, data_lancamento) VALUES('GOL', '2020-11-20');
INSERT INTO veiculos(modelo, data_lancamento) VALUES('PALIO', '2021-03-10');
INSERT INTO veiculos(modelo, data_lancamento) VALUES('SANTANA', '2022-02-10');


INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(1,  2, '2022-05-10');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(2,  1, '2022-03-20');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(6,  4, '2022-01-15');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(8,  2, '2022-04-10');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(9,  4, '2022-06-20');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(12, 2, '2022-02-20');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(3,  2, '2022-02-01');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(7,  1, '2022-03-01');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(11, 4, '2022-04-01');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(5,  5, '2022-08-01');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(10, 3, '2022-09-15');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(4,  2, '2022-03-10'); 
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(4,  1, '2022-06-01');
INSERT INTO vendas(id_cliente, id_carro, data_venda) VALUES(4,  1, '2022-07-10');
