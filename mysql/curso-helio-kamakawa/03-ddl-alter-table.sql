USE VAREJO;

-- adiciona um novo campo na tabela com nome, tipo e restrições
ALTER TABLE ESTADO
ADD COLUMN REGIAO INT;

-- modifica um campo da tabela
ALTER TABLE ESTADO
MODIFY COLUMN REGIAO VARCHAR(255);

-- insert e consulta para testes
INSERT INTO ESTADO (NOME, SIGLA) VALUES ('SÃO PAULO', 'SP'); 
SELECT * FROM ESTADO;

ALTER TABLE ESTADO
MODIFY COLUMN REGIAO VARCHAR(255) NOT NULL; -- não é possível tornar um campo not null quando a tabela possui registros com esse atributo nulo
-- opção 1: inserir manualmente dados onde está nulo
-- opção 2: deletar campo e refazê-lo com a constraint (apenas se não houver nenhum dado nesse campo)

-- deleta o campo
ALTER TABLE ESTADO
DROP COLUMN REGIAO;

DESC ESTADO;

-- valor default é aplicado aos registros já existentes na tabela
ALTER TABLE ESTADO
ADD COLUMN REGIAO VARCHAR(255) NOT NULL DEFAULT 'NÃO INFORMADO';

-- first para colocar o campo na primeira posição da tabela
ALTER TABLE ESTADO 
MODIFY COLUMN REGIAO VARCHAR(255) NOT NULL FIRST;
-- a posição da coluna pode ser alterada mesmo se já houver registros na tabela
-- after posiciona a coluna logo depois da outra informada
ALTER TABLE ESTADO 
MODIFY COLUMN REGIAO VARCHAR(255) NOT NULL AFTER NOME;

-- change muda o nome da coluna
ALTER TABLE ESTADO
CHANGE REGIAO REGIAO_ESTADO VARCHAR(100) NOT NULL;

-- apaga uma restrição
ALTER TABLE ESTADO
DROP CONSTRAINT ATIVO_A_OU_I;

ALTER TABLE ESTADO
MODIFY COLUMN ATIVO ENUM('A', 'I') NOT NULL;

ALTER TABLE ESTADO DROP COLUMN REGIAO_ESTADO;

ALTER TABLE CIDADE
MODIFY COLUMN ID INT NOT NULL AUTO_INCREMENT; -- define como auto increment