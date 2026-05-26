CREATE DATABASE SUZANA_ESTURRARI;
USE SUZANA_ESTURRARI;
-- Criação das tabelas
CREATE TABLE Livros (
    id_livro INT PRIMARY KEY,
    titulo VARCHAR(100),
    preco DECIMAL(10, 2),
    estoque INT
);

CREATE TABLE Vendas (
    id_venda INT PRIMARY KEY,
    id_livro INT,
    quantidade INT,
    data_venda DATE,
    FOREIGN KEY (id_livro) REFERENCES Livros(id_livro)
);

-- Inserindo os dados iniciais
INSERT INTO Livros (id_livro, titulo, preco, estoque) VALUES
(1, 'O Senhor dos Anéis', 120.00, 10),
(2, '1984', 45.00, 5),
(3, 'O Guia do Mochileiro das Galáxias', 55.00, 20),
(4, 'Duna', 80.00, 2);

-- ATIVIDADE 1
-- Insira o livro Fahrenheit
BEGIN;
INSERT INTO Livros (id_livro, titulo, preco, estoque)
VALUES (5, 'Fahrenheit 451', 50.00, 8);
COMMIT;

-- ATIVIDADE 2
-- Cancelar a alteração indevida
BEGIN;
UPDATE Livros
SET preco = 0.00;
ROLLBACK;

-- ATIVIDADE 3
-- Desfazer tudo por violação de estoque
BEGIN;
INSERT INTO Vendas (id_venda, id_livro, quantidade, data_venda)
VALUES (100, 4, 3, '2026-04-07');

UPDATE Livros
SET estoque = estoque - 3
WHERE id_livro = 4;
ROLLBACK;

-- ATIVIDADE 4
-- Uso do SAVEPOINT
BEGIN;

INSERT INTO Vendas (id_venda, id_livro, quantidade)
VALUES (101, 2, 1);
UPDATE Livros
SET estoque = estoque - 1
WHERE id_livro = 2;
SAVEPOINT primeira_venda;

INSERT INTO Vendas (id_venda, id_livro, quantidade)
VALUES (102, 4, 5);
UPDATE Livros
SET estoque = estoque - 5
WHERE id_livro = 4;
ROLLBACK TO primeira_venda;
COMMIT;

-- ATIVIDADE 5
-- Rollback parcial
BEGIN;
UPDATE Livros
SET estoque = estoque * 2
WHERE id_livro > 0;

SAVEPOINT estoque_dobrado;

DELETE FROM vendas
WHERE id_livro = 1;

DELETE FROM Livros
WHERE id_livro = 1;

ROLLBACK TO SAVEPOINT estoque_dobrado;

COMMIT;