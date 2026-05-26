CREATE DATABASE livraria;
use livraria;
CREATE TABLE usuario(
	ID INT PRIMARY KEY auto_increment,
    nome VARCHAR(100) NOT NULL,
    identificacao VARCHAR(20),
    data_registro DATE,
    nivel_associacao VARCHAR(50)
);
ALTER TABLE usuario
ADD email VARCHAR(100);

CREATE TABLE categoria(
	ID INT PRIMARY KEY auto_increment,
	nome VARCHAR(100) NOT NULL
);

CREATE TABLE livro(
	ID INT PRIMARY KEY auto_increment,
	titulo VARCHAR(50) NOT NULL,
    isbn VARCHAR(13) NOT NULL,
    descricao TEXT,
    id_categoria INT,
    foreign key (id_categoria) references categoria(ID)
);

CREATE TABLE emprestimo(
	ID INT PRIMARY KEY auto_increment,
    usuario_id INT,
    foreign key (usuario_id) references usuario(ID),
    livro_id INT,
    foreign key (livro_id) references livro(ID),
	data_inicio DATE NOT NULL,
    data_retorno_prevista DATE NOT NULL
);

CREATE TABLE autor(
	ID INT PRIMARY KEY auto_increment,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE,
	biografia TEXT
);

CREATE TABLE livroautor(
	livro_ID INT NOT NULL,
	foreign key (livro_ID) references livro(ID),
    autor_ID INT NOT NULL,
    foreign key (autor_ID) references autor(ID)
);


/* Inserindo valores nas tabelas */
INSERT INTO categoria (nome)
VALUES
	('Romance'),
    ('Ficção'),
    ('Fantasia'),
    ('Mistério'),
    ('Drama'),
    ('Poesia');

INSERT INTO usuario (nome, identificacao, email, data_registro, nivel_associacao)
VALUES
	('Arquimedes Buzzatto', '11223', 'arquimedes.buzzatto@bosch.com', '2024-03-01', 'premium'),
    ('Alejandra Bernandes', '12345', 'alejandra.araujo@bosch.com', '2024-02-01', 'premium'),
    ('Evelyn Lopes', '25143', 'evelyn.silva@bosch.com', '2024-03-03', 'regular'),
    ('Lucas Borge', '98765', 'lucas.elias@bosch.com', '2025-03-01', 'regular');
    
INSERT INTO livro (titulo, isbn, descricao, id_categoria)
VALUES
	('A guerra dos tronos', '9780553103540', 'Livro 1 da série As Crônicas de Gelo e Fogo.', 2),
    ('Harry Potter e a Pedra Filosofal', '9788532530847', 'Primeiro livro da série Harry Potter.', 3),
    ('A Fantastica historia dos Victors', '9788580572184', ' Livro que conta uma historia de amor e amizade.', 6),
    ('Moby Dick', '9788535932336', 'Clássico da literatura sobre a caça a uma baleia branca.', 5);
    
INSERT INTO autor (nome, data_nascimento, biografia)
VALUES
	('Matheus Dourado', '2001-09-21', 'Autor norte-americano famoso por livros de terror, suspense e ficção.'),
    ('Suzana Marcellino', '1950-02-28', 'Autora do livro A Fantastica historia dos Victors.'),
    ('Caua Ramos', '2020-01-01', 'Jovem autor milionário devido suas obras .'),
    ('Camille Lujan', '1870-04-22', 'Autora responsavel por realizar anotação da expedição de Pedro Alvares Cabral em 1500.');

INSERT INTO livroautor (livro_id, autor_id)
VALUES
	(1, 1),
    (2, 1),
    (3, 2),
    (4, 4);

INSERT INTO emprestimo (usuario_id, livro_id, data_inicio, data_retorno_prevista)
VALUES
	(1, 1, '2026/03/10', '2026/04/10'),
    (2, 3, '2025/12/25', '2026/10/04'),
    (4, 2, '2005/07/01', '2010/10/10');
    
/* Exercicio */
SELECT * FROM livro;
SELECT titulo, isbn FROM livro;
SELECT nome, email FROM usuario;
SELECT nome, data_nascimento FROM autor;
SELECT data_inicio, data_retorno_prevista FROM emprestimo;
SELECT nome FROM categoria;