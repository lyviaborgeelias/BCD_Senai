CREATE DATABASE Escola_Bosch;
use Escola_Bosch;

CREATE TABLE professor(
	ID INT PRIMARY KEY auto_increment,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) unique,
    senha VARCHAR(50)
);

CREATE TABLE turma(
	ID INT PRIMARY KEY auto_increment,
    identificacao INT(5),
    professor INT NOT NULL,
    foreign key (professor) references professor(id)
);

CREATE TABLE atividade(
	ID INT PRIMARY KEY auto_increment,
    descricao VARCHAR(200),
    ID_turma INT NOT NULL,
	foreign key (ID_turma) references turma(id)
);

INSERT INTO professor (nome, email, senha)
VALUES
	('Wilson Ferrreira', 'bosch_escola1@bosch.com', '1234Bosch@'),
    ('Vanessa Silva', 'bosch_escola2@bosch.com', '123456789'),
    ('Francis', 'bosch_escola3@bosch.com', 'Industriaconectada!2'),
    ('Cleber', 'bosch_escola4@bosch.com', 'ETS_BoschCarreiras@23'),
    ('Agatha', 'bosch_escola5@bosch.com', 'ETS_BoschCarreiras@'),
    ('Agathinha', 'bosch_escola6@bosch.com', 'ETS_BoschCarreiras@');

INSERT INTO turma (identificacao, professor)
VALUES
	(20, 1),
    (21, 2),
    (19, 3),
    (16, 4),
    (15, 5);

INSERT INTO atividade (descricao, ID_turma)
VALUES
	('Python', 1),
    ('FastAPI', 1),
    ('UX/UI', 2),
    ('Figma', 2),
    ('Excel', 3),
    ('Banco de dados', 3),
    ('Inteligencia Artificial', 4),
    ('Calculo', 4),
    ('Projetos', 5),
    ('Java', 5);


/* Ler informações de uma turma*/
SELECT * FROM turma
WHERE identificacao = 20;

/* Atualizar a descrição de uma atividade*/
UPDATE atividade SET descricao = 'c#' WHERE id=1;

/* Deletar um professor*/
DELETE FROM professor
WHERE ID = 6
AND ID NOT IN (SELECT professor FROM turma);

/* Associar uma atividade a uma turma*/
INSERT INTO atividade (descricao, ID_turma)
VALUES
	('Python', 1);
 
 /* Listar todas as atividades de uma turma*/
SELECT * FROM atividade
WHERE id_turma = 1;

/* Alterar o professor responsável por uma turma*/
UPDATE turma SET professor = 4 WHERE id=5;