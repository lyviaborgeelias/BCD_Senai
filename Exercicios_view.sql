CREATE DATABASE CAUA_BUZZATO;
USE CAUA_BUZZATO;
-- =========================================
-- TABELA: CLIENTES
-- =========================================
CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    email VARCHAR(100),
    ativo BOOLEAN
);

INSERT INTO clientes (nome, email, ativo) VALUES
('Lorenzo Mangolin', 'lorenzo@gmail.com', 1),
('Evelyn Mota', 'evelyn@gmail.com', 1),
('Pedro Pires', 'pedro@gmail.com', 0),
('Alejandra Baldoni', 'alejandra@gmail.com', 1),
('Giovanna Dourado', 'giovanna@gmail.com', 0);

-- =========================================
-- TABELA: PRODUTOS
-- =========================================
CREATE TABLE produtos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    preco DECIMAL(10,2),
    estoque INT
);

INSERT INTO produtos (nome, preco, estoque) VALUES
('Notebook', 3500.00, 5),
('Mouse', 50.00, 100),
('Teclado', 120.00, 50),
('Monitor', 900.00, 8),
('Cadeira Gamer', 1500.00, 3);

-- =========================================
-- TABELA: PEDIDOS
-- =========================================
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT,
    valor DECIMAL(10,2),
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

INSERT INTO pedidos (cliente_id, valor) VALUES
(1, 200.00),
(1, 500.00),
(2, 150.00),
(2, 700.00),
(2, 300.00),
(3, 100.00),
(4, 900.00),
(4, 1200.00),
(4, 400.00),
(4, 100.00);

-- =========================================
-- TABELA: FUNCIONARIOS
-- =========================================
CREATE TABLE funcionarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    salario DECIMAL(10,2)
);

INSERT INTO funcionarios (nome, salario) VALUES
('Lucas Mendes', 3000.00),
('Fernanda Alves', 7000.00),
('Bruno Martins', 4500.00),
('Juliana Pereira', 8000.00),
('Ricardo Gomes', 5200.00);

-- =========================================
-- TABELA: USUARIOS (para desafio final)
-- =========================================
CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    email VARCHAR(100),
    ativo BOOLEAN
);

INSERT INTO usuarios (nome, email, ativo) VALUES
('Marcos Paulo', 'marcos@gmail.com', 1),
('Camila Fernandes', 'camila@gmail.com', 1),
('Rafael Souza', 'rafael@gmail.com', 0),
('Patricia Lima', 'patricia@gmail.com', 1);

-- =========================================
-- TABELA: COMPRAS
-- =========================================
CREATE TABLE compras (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT,
    valor DECIMAL(10,2),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
);

INSERT INTO compras (usuario_id, valor) VALUES
(1, 200.00),
(1, 300.00),
(1, 700.00),
(2, 150.00),
(2, 200.00),
(3, 50.00),
(4, 900.00),
(4, 200.00),
(4, 300.00),
(4, 150.00);

-- ATIVIDADES 1
CREATE VIEW vw_clientes_ativos 
AS SELECT *
FROM clientes WHERE ativo = 1;

-- ATIVIDADES 2
CREATE VIEW vw_produtos_caros
AS SELECT *
FROM produtos WHERE preco > 100;

-- ATIVIDADES 3
CREATE VIEW vw_salarios_altos
AS SELECT *
FROM funcionarios WHERE salario > 5000;

-- ATIVIDADES 4
CREATE VIEW vw_clientes
AS SELECT nome, email
FROM clientes;

-- ATIVIDADES 5
create view vw_clientes_e_pedidos
as select a.nome, b.id, b.valor
from clientes a 
inner join pedidos b on a.id = b.cliente_id;

-- ATIVIDADES 6
CREATE VIEW vw_produtos
AS SELECT *
FROM produtos WHERE estoque < 10;

-- ATIVIDADES 7
create or replace
view vw_produtos_caros
as select nome, preco, preco *1.1 as preco_com_imposto
from produtos
where preco > 100;

-- ATIVIDADES 8
create view vw_quantidade_pedido_cliente
as select c.nome, count(p.cliente_id) as quantidade_pedidos
from clientes c
left join pedidos p on c.id = p.cliente_id
group by c.nome;

-- ATIVIDADES 9
create view vw_clientes_pedidos_produtos
as select c.nome, p.id as pedido, p.valor, pr.nome as produtos
from clientes c
join pedidos p on c.id = p.cliente_id
join produtos pr on pr.preco = p.valor;

-- ATIVIDADES 10
CREATE VIEW vw_total_media_cliente AS
SELECT c.nome, 
       SUM(p.valor) AS total,
       AVG(p.valor) AS media
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.nome;

-- ATIVIDADES 11
CREATE VIEW vw_email_mascarado AS
SELECT nome,
       CONCAT(LEFT(email, 3), '***@', SUBSTRING_INDEX(email, '@', -1)) AS email_mascarado
FROM clientes;

-- ATIVIDADES 12
CREATE VIEW vw_clientes_fieis AS
SELECT c.nome, COUNT(p.id) AS pedidos
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
WHERE c.ativo = 1
GROUP BY c.nome
HAVING COUNT(p.id) > 3;

/* ATIVIDADES 13
Views permitem:
° Ocultar colunas sensíveis (ex: senha, dados financeiros)
° Restringir acesso (usuário vê apenas a VIEW, não a tabela)
° Controlar permissões sem expor estrutura completa*/

/* ATIVIDADES 14
° Views simples → pouca diferença
° Views com JOIN/AGREGAÇÃO → podem ser mais lentas
° Não armazenam dados (exceto materializadas, que MySQL não usa nativamente)*/

-- ATIVIDADES 15
CREATE VIEW vw_dashboard_usuarios AS
SELECT u.nome,
       COUNT(c.id) AS quantidade_compras,
       SUM(c.valor) AS total_gasto,
       AVG(c.valor) AS media_gasto
FROM usuarios u
LEFT JOIN compras c ON u.id = c.usuario_id
GROUP BY u.nome;

-- ATIVIDADES 16
CREATE VIEW vw_usuarios_top AS
SELECT u.nome, SUM(c.valor) AS total
FROM usuarios u
JOIN compras c ON u.id = c.usuario_id
GROUP BY u.nome
HAVING SUM(c.valor) > 1000;

-- ATIVIDADES 17
CREATE VIEW vw_clientes_simples AS
SELECT id, nome, email, ativo
FROM clientes;
UPDATE vw_clientes_simples
SET nome = 'Evelyn Mosca'
WHERE id = 2;