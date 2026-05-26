CREATE DATABASE giovana_monteiro;
USE giovana_monteiro;
CREATE TABLE funcionarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    salario DECIMAL(10,2),
    data_contratacao DATE
);

CREATE TABLE log_demissoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100),
    salario DECIMAL(10,2),
    data_demissao DATETIME
);

INSERT INTO funcionarios (nome, salario, data_contratacao) VALUES 
('Ana Silva', 3500.00, '2023-01-15'),
('Bruno Costa', 4200.50, '2022-11-20'),
('Carla Souza', 2800.00, '2023-05-10'),
('Diego Lima', 5100.00, '2021-03-05');

-- Trigger de INSERT
DELIMITER //
CREATE TRIGGER valor_1500
before insert on funcionarios
FOR EACH ROW
BEGIN
    if new.salario < 1500 then
		signal sqlstate '45000'
		set message_text = "Salario menor de 1500 não pode ser inserido";
	end if;
END; //
DELIMITER ;

-- Trigger de UPDATE
DELIMITER //
CREATE TRIGGER reducao_salario
before update on funcionarios
FOR EACH ROW
BEGIN
    if new.salario < old.salario then
		signal sqlstate '45000'
		set message_text = "Não pode haver redução de salário";
	end if;
END; //
DELIMITER ;

-- Trigger de DELETE
DELIMITER //
CREATE TRIGGER backup_informacoes
before delete on funcionarios
FOR EACH ROW
BEGIN
    insert into log_demissoes (id, nome, salario, data_demissao)
    values (old.id, old.nome, old.salario, now());
END; //
DELIMITER ;

-- TESTANTO TRIGGER INSERT
-- vai dar erro
insert into funcionarios(nome, salario, data_contratacao)
values ("Lyvia", 1400, "2026-04-28");
-- vai dar certo
insert into funcionarios(nome, salario, data_contratacao)
values ("Lyvia", 1600, "2026-04-28");

-- TESTANDO TRIGGER UPDATE
-- vai dar erro
update funcionarios set salario = 1500 where id = 1;
-- vai dar certo
update funcionarios set salario = 5500 where id = 1;

-- TESTANDO TRIGGER DELETE
-- vai salvar
delete from funcionarios where id = 1;
-- verificar log
select * from log_demissoes;
