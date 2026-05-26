create database SomativaDorival;
use SomativaDorival;

create table usuario(
	id_usuario INT PRIMARY KEY AUTO_INCREMENT,
	nome_user VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    cargo VARCHAR(100)
);

create table projetos(
	id_projeto INT PRIMARY KEY AUTO_INCREMENT,
	nome_projeto VARCHAR(255) NOT NULL,
	descricao VARCHAR(255),
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_responsavel INT,
	FOREIGN KEY (id_responsavel) REFERENCES usuario(id_usuario)
);

create table sprints(
	id_sprint INT PRIMARY KEY AUTO_INCREMENT,
	nome_sprints VARCHAR(255) NOT NULL,
    data_inicio DATETIME,
    data_fim DATETIME,
    id_projeto INT,
	FOREIGN KEY (id_projeto) REFERENCES projetos(id_projeto)
);

create table tarefas(
	id_tarefa INT PRIMARY KEY AUTO_INCREMENT,
	titulo VARCHAR(100) NOT NULL,
    descricao VARCHAR(255),
    status ENUM('Backlog', 'Em progresso', 'concluido') DEFAULT 'Backlog',
    prioridade ENUM('Baixa', 'Media', 'Alta', 'Critica') DEFAULT 'Media',
    id_sprint INT,
    id_desenvolvedor INT,
	FOREIGN KEY (id_sprint) REFERENCES sprints(id_sprint),
	FOREIGN KEY (id_desenvolvedor) REFERENCES usuario(id_usuario)
);

create table comentarios(
	id_comentario INT PRIMARY KEY AUTO_INCREMENT,
	texto VARCHAR(255),
    data_comentario DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_tarefa INT,
    id_usuario INT,
	FOREIGN KEY (id_tarefa) REFERENCES tarefas(id_tarefa),
	FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

create table historico_status(
	id_historico INT PRIMARY KEY AUTO_INCREMENT,
    id_tarefa INT,
    status_antigo VARCHAR(50),
    status_novo VARCHAR(50),
    data_modificacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_tarefa) REFERENCES tarefas(id_tarefa)
);

create INDEX idx_desenvolvedor
ON tarefas(id_desenvolvedor);


INSERT INTO usuario (nome_user, email, cargo) VALUES
('Ana Silva', 'ana@email.com', 'Desenvolvedora'),
('Carlos Souza', 'carlos@email.com', 'Tech Lead'),
('Marina Lima', 'marina@email.com', 'Estagiaria');

INSERT INTO projetos (nome_projeto, descricao, id_responsavel) VALUES
('Sistema de Gestão Ágil', 'Projeto para controle de sprints e tarefas', 2);

INSERT INTO sprints (nome_sprints, data_inicio, data_fim, id_projeto) VALUES
('Sprint 1', '2026-05-01', '2026-05-15', 1);

INSERT INTO tarefas (titulo, descricao, status, prioridade, id_sprint, id_desenvolvedor) VALUES
('Criar tela de login', 'Desenvolver autenticação do sistema', 'Em progresso', 'Alta', 1, 1),
('Corrigir bug no cadastro', 'Erro ao salvar usuário', 'Backlog', 'Critica', 1, 1),
('Criar dashboard', 'Tela inicial com indicadores', 'concluido', 'Media', 1, 3);


SELECT 
    t.titulo AS tarefas,
    t.status,
    u.nome_user AS desenvolvedor,
    p.nome_projeto AS projetos
FROM tarefas t
INNER JOIN usuario u ON t.id_desenvolvedor = u.id_usuario
INNER JOIN sprints s ON t.id_sprint = s.id_sprint
INNER JOIN projetos p ON s.id_projeto = p.id_projeto
WHERE p.id_projeto = 1;

SELECT 
    status,
    COUNT(*) AS quantidade
FROM tarefas
GROUP BY status;

SELECT nome_user
FROM usuario
WHERE id_usuario IN (
    SELECT id_desenvolvedor
    FROM tarefas
    WHERE prioridade = 'Critica'
    AND status <> 'concluido'
    GROUP BY id_desenvolvedor
    HAVING COUNT(*) > 5
);


CREATE TABLE log_usuarios (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT,
    nome_usuario VARCHAR(100),
    acao VARCHAR(50),
    data_acao DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER trg_log_delete_usuario
BEFORE DELETE ON usuario
FOR EACH ROW
BEGIN
    INSERT INTO log_usuarios (id_usuario, nome_user, acao)
    VALUES (OLD.id_usuario, OLD.nome, 'DELETE');
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE finalizar_sprint(IN sprint_atual INT)
BEGIN
    UPDATE tarefas
    SET status = 'Backlog',
        id_sprint = NULL
    WHERE id_sprint = sprint_atual
    AND status <> 'Done';
END //
DELIMITER ;

DELIMITER //
CREATE FUNCTION velocidade_sprint(inicio DATETIME, fim DATETIME)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN DATEDIFF(fim, inicio);
END //
DELIMITER ;


CREATE USER 'estagiario'@'localhost' IDENTIFIED BY '123456';
GRANT SELECT 
ON gestao_sprints.* 
TO 'estagiario'@'localhost';

CREATE USER 'tech_lead'@'localhost' IDENTIFIED BY '123456';
GRANT SELECT, UPDATE, DELETE 
ON gestao_sprints.* 
TO 'tech_lead'@'localhost';

START TRANSACTION;
INSERT INTO projetos (nome_projeto, descricao, id_responsavel)
VALUES ('Novo Projeto', 'Projeto criado com transação', 2);
INSERT INTO sprints (nome_sprints, data_inicio, data_fim, id_projeto)
VALUES ('Sprint Inicial', '2026-06-01', '2026-06-15', LAST_INSERT_ID());
COMMIT;

START TRANSACTION;
INSERT INTO projetos (nome_projeto, descricao, id_responsavel)
VALUES ('Projeto Teste', 'Teste de rollback', 2);
ROLLBACK;
