-- ATIVIDADE EVENTS 2DS

/* Pesquise e responda com suas próprias palavras:
1 - O que é um evento no MySQL?
R: Um evento no MySQL é uma tarefa agendada que é executada 
	automaticamente em intervalos ou em horários específicos.

2 - Para que serve o event scheduler?
R: O event scheduler serve para automatizar as tarefas (eventos)
	repetitivos ou agendados dentro do banco de dados.

3 - Qual a diferença entre: (eventos e triggers)
R: A diferença entre eventos e triggers é que os triggers são
	acionados por alterações de dados em tabelas e valores, enquanto
    eventos são acionados pelo tempo.

4 - Como ativar o event scheduler?
R: ativar temporariamente --> set global event_scheduler = ON;
	ativar permanentemente --> event_scheduler=ON

5 - Quais são as principais cláusulas usadas na criação de um evento?
R: 1. CREATE EVENT: create event nome_do_evento
	2. ON SCHEDULE: ON SCHEDULE AT '2026-05-10 10:00:00'
    3. EVERY: EVERY 1 MONTH
    4. DO: DO
			DELETE FROM tabela WHERE data < NOW();
	5. ENABLE / DISABLE: enable ou disable
    6. ON COMPLETION: on completion preserve
    7. DEFINER: definer = 'root'@'localhost'
    8. COMMENT: comment 'evento para limpeza'

6 - Um evento pode ser executado apenas uma vez? explique.
R: Pode se você configurar para ele ser executado apenas uma vez.

7 - O que acontece se o event scheculer estiver desativado?
R: Acontece a interrupção das tarefas automáticas e os eventos ficam paralisados.*/

CREATE DATABASE automacao_empresa;
USE automacao_empresa;

CREATE TABLE registros (
  id INT PRIMARY KEY AUTO_INCREMENT,
  descricao VARCHAR(255) NOT NULL,
  data_criacao DATETIME,
  status VARCHAR(20)
);

INSERT INTO registros (descricao, data_criacao, status) VALUES
('Sensor ligado', NOW(), 'ativo'),
('Sensor desligado', NOW(), 'inativo'),
('Temperatura alta', NOW(), 'ativo'),
('Umidade baixa', NOW(), 'ativo'),
('Erro no sistema', NOW(), 'inativo'),

('Registro antigo 1', NOW() - INTERVAL 10 DAY, 'inativo'),
('Registro antigo 2', NOW() - INTERVAL 15 DAY, 'ativo'),
('Registro antigo 3', NOW() - INTERVAL 20 DAY, 'inativo'),
('Registro antigo 4', NOW() - INTERVAL 8 DAY, 'ativo'),
('Registro antigo 5', NOW() - INTERVAL 30 DAY, 'inativo');

-- Ativando o event scheduler
SET GLOBAL event_scheduler = ON;
-- Verificando se está ativo
SHOW VARIABLES LIKE 'event_scheduler';

-- Criando evento de limpeza
CREATE EVENT limpeza_sete_dias
ON SCHEDULE EVERY 1 MINUTE
DO
  DELETE FROM registros
  WHERE data_criacao < NOW() - INTERVAL 7 DAY;
  
-- Criando evento para atualização de status
CREATE EVENT atualizao_status
ON SCHEDULE EVERY 1 MINUTE 
DO
	UPDATE registros
	SET status = 'inativo' 
    WHERE data_criacao < NOW() - INTERVAL 3 DAY;

-- Criando evento de execução única
CREATE EVENT inserir_registro_unico
ON SCHEDULE AT NOW() + INTERVAL 1 MINUTE  
DO
	INSERT INTO registros (descricao, data_criacao, status)
    VALUES ('Registro automático', NOW(), 'ativo');

-- Ver eventos criados
SHOW EVENTS;

-- Ver antes/depois dos dados:
SELECT * FROM registros;

-- Listar eventos com detalhes
SELECT 
    EVENT_NAME,
    STATUS,
    EVENT_DEFINITION,
    INTERVAL_VALUE,
    INTERVAL_FIELD
FROM information_schema.EVENTS
WHERE EVENT_SCHEMA = 'automacao_empresa';

/* RESPOSTAS
1 - Quais as vantagens de usar eventos no banco?
R:Automatizam tarefas repetitivas
	Funcionam de forma independente da aplicação
	Reduzem carga no backend
	Garantem execução mesmo sem usuário acessando o sistema
	Melhoram organização e manutenção de rotinas

2 - Quais os riscos ou problemas que podem ocorrer?
R: Podem apagar ou alterar dados incorretamente se mal configurados
	Podem impactar o desempenho do banco se rodarem com muita frequência
	Dependem do event_scheduler estar ativado
	Debug (identificar erros) pode ser mais difícil

3 - Em quais situações reais você utilizaria eventos?
R: Limpeza automática de registros antigos
	Atualização de status
	Geração de relatórios periódicos
	Backup ou arquivamento automático

4 - Você acha melhor usar eventos ou lógica na aplicação (backend)?
R: EVENTOS no banco são melhores para tarefas simples, automáticas e baseadas em tempo, pois são mais rápidos.
	Backend é melhor para regras mais complexas, que envolvem validações ou integrações.