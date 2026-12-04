USE cidades;

-- adiciona um novo campo na tabela com nome, tipo e restrições
ALTER TABLE estado
ADD COLUMN regiao INT;

-- modifica um campo da tabela
ALTER TABLE estado
MODIFY COLUMN regiao VARCHAR(255);

-- insert e consulta para testes
INSERT INTO estado (nome, sigla) VALUES ('SÃO PAULO', 'SP'); 
SELECT * FROM estado;

ALTER TABLE estado
MODIFY COLUMN regiao VARCHAR(255) NOT NULL; -- não é possível tornar um campo not null quando a tabela possui registros com esse atributo nulo
-- opção 1: inserir manualmente dados onde está nulo
-- opção 2: deletar campo e refazê-lo com a constraint (apenas se não houver nenhum dado nesse campo)

-- deleta o campo
ALTER TABLE estado
DROP COLUMN regiao;

DESC estado;

-- valor default é aplicado aos registros já existentes na tabela
ALTER TABLE estado
ADD COLUMN regiao VARCHAR(255) NOT NULL DEFAULT 'NÃO INFORMADO';

-- first para colocar o campo na primeira posição da tabela
ALTER TABLE estado
MODIFY COLUMN regiao VARCHAR(255) NOT NULL FIRST;
-- a posição da coluna pode ser alterada mesmo se já houver registros na tabela

-- after posiciona a coluna logo depois da outra informada
ALTER TABLE estado 
MODIFY COLUMN regiao VARCHAR(255) NOT NULL AFTER NOME;

-- change muda o nome da coluna
ALTER TABLE estado
CHANGE regiao regiao_estado VARCHAR(100) NOT NULL;

-- apaga uma restrição
ALTER TABLE estado
DROP CONSTRAINT ativo_a_ou_i;

ALTER TABLE estado
MODIFY COLUMN ativo ENUM('A', 'I') NOT NULL;

ALTER TABLE estado DROP COLUMN regiao_estado;