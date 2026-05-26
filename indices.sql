create database if not exists escola;
use escola;

create table alunos(
	id int auto_increment primary key,
    nome varchar(255),
    idade int,
    cidade varchar(100)
);

insert into alunos (nome, idade, cidade) values
	('Arquimedes Bernardes', 18, 'São Paulo'),
    ('Evelyn Lopes', 22, 'Rio de Janeiro'),
    ('Lyvia Abreu', 20, 'São Paulo'),
    ('Nayra dos Santos', 21, 'Curitiba'),
    ('Suzana Marcellino Ramos', 19, 'Rio de Janeiro');

insert into alunos (nome, idade, cidade)
select 
	concat('Aluno', floor(rand() * 100000)),
    floor(rand() * 50) + 18,
    case
		when rand() < 0.7 then 'São Paulo'
        else 'Rio de Janeiro'
	end
from
	(select 1 from information_schema.columns limit 100000) as t1;
    
explain select * from alunos where cidade = 'São Paulo';

create index indice_cidade on alunos (cidade);
explain select * from alunos where cidade = 'São Paulo';

/*** INDICES - CLUSTERIZADO x NÃO CLUSTERIZADO ***
Indice Clusterizado: Ele organiza fisicamente os dados da tabela.
Indice Não Clusterizado: Ele cria uma estrutura separada que aponta para os dados.*/