CREATE DATABASE loja_games;
USE loja_games;
CREATE TABLE jogos(
	id_jogo INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100),
    genero VARCHAR(50),
    preco DECIMAL(6,2),
    ano_lancamento INT
);

INSERT INTO jogos (nome, genero, preco, ano_lancamento)
VALUES
	('Alejandra Mota no Pais das Maravilha', 'Sandbox', '49.90', '2026'),
    ('Arquimedes Buzzatto explorando o mundo do GTA VII', 'Ação', '524.90', '2035'),
    ('Caua Adorno na Copa do Mundo', 'Esporte', '299.90', '2027'),
    ('Lorenzo Henrique VR', 'Simulação', '24.90', '2016');

/*Mostrar todos os jogos cadastrados*/
SELECT * FROM jogos;

/*Mostrar apenas nome e preco*/
SELECT nome, preco FROM jogos;

/*Mostrar jogos com preco menor que 100*/
SELECT * FROM jogos
WHERE preco < 100;

/*Mostrar jogos lançados após 2026*/
SELECT * FROM jogos
WHERE ano_lancamento > 2026;

/*Alterar o preço de Alejandra e o genero de Cauã*/
UPDATE jogos SET preco = '89.90' WHERE id_jogo = 1 ;
UPDATE jogos SET genero = 'Esporte/Futebol' WHERE id_jogo = 3;

/*Remover o jogo Lorenzo Henrique VR*/
DELETE FROM jogos
WHERE id_jogo = 4;

/*Um relatório contendo nome, genero dos jogos que custam mais de 100*/
SELECT nome, genero FROM jogos
WHERE preco > 100;