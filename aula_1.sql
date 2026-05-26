-- Criar base de dados
CREATE DATABASE ds20;
-- Para utilizar o database que precisa, fazendo assim ele ficar em negrito, mostrando que está sendo usado
use ds20;
-- Excluir base de dados - CUIDADO
-- DROP DATABASE ds20;

-- Criar tabela com chave estrangeira
CREATE TABLE Pedido(
	ID INT PRIMARY KEY auto_increment,
    NumeroPedido VARCHAR(20) NOT NULL,
    DataPedido DATE NOT NULL,
    ClienteID INT,
    foreign key (ClienteID) references Cliente(ID)
);
CREATE TABLE Cliente(
	ID INT PRIMARY KEY auto_increment,
	Nome varchar(50) not null,
    Email varchar(100),
    Telefone varchar(15)
);


/*
• O único campo obrigatório ao criar uma tabela é o PK
• blob é mais para textos binários (arquivos, geralmente)
• text é para campos de texto maiores
• varchar para texto comum, campo pequeno 
• timestamp é mais aprofundado em relação a data/horário - geralmente salva como UTC (padrão de londres)
* current_timestamp pega o atual da máquina
• char é para obrigar um tamanho definido (então num código de barras, 
• se coloco só 333, ele preenche o restante com 000000000
• unsigned = não pode ter valor negativo
• boolean é mais descritivo
• bit = espaço/recurso muito limitado (mais eficiente para desempenho), 0/1
*/
 

/* ***** TABELAS - COMO ALTERAR E EXCLUIR *****
--> Alterar tipo de coluna para auto incremento na tabela
	ALTER TABLE <nome_tabela>
	MODIFY COLUMN <coluna> INT AUTO_INCREMENT;
    
--> Alterar coluna modificando seu tipo
	ALTER TABLE <nome_tabela>
	MODIFY COLUMN <coluna> VARCHAR;
    
--> Adicionar coluna na tabela
	ALTER TABLE <nome_tabela>
	ADD <coluna> VARCHAR(15);
    
--> Excluir coluna na tabela
	ALTER TABLE <nome_tabela>
	DROP COLUMN <coluna>;
    
--> Excluir a tabela - CUIDADO
	DROP TABLE <nome_tabela>*/
    
    
/* ***** TABELA - DADOS? *****
--> Selecionar dados da tabela
	SELECT * FROM <nome_tabela>;
    
--> Selecionar dados especificos
	SELECT dado1, dado2, FROM <nome_tabela>;
    
--> Inserir dados na tabela
	INSERT INTO <nome_tabela> (<campo3>, <campo2>, <campo1>)
    VALUES
		('valor3', 'valor2', 'valor1'),
        ('valor4', 'valor5', 'valor6');
    *OU*
	INSERT INTO <nome_tabela> 
    VALUES
		('valor3', 'valor2', 'valor1'),
        ('valor4', 'valor5', 'valor6');


/* ***** TIMESTAMP vs DATETIME
--> Timestamp
	1970-01-01 até 2037-01-19
    Ele utiliza o fuso horário que você estiver
--> Datetime
	1000-01-01 até 9999-12-31*/
    
/* Pedidos maiores que a media de todos os estados do sul */
select id_pedido, valor_total from pedidos
where valor_total > all (
	select avg(valor_total) from pedidos p
    join clientes c on p.id_cliente = c.id_cliente
    where c.estado in ('PR', 'SC', 'RS')
    group by c.estado
);

/* Diferente de subconsultas normais, a correlacionada executa 
para cada linha da consulta externa. */
select nome from clientes c 
where exists (
	select 1 from pedidos p where p.id_cliente = c.id_cliente
);


    
