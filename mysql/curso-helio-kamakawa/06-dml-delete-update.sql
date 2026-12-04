USE VAREJO;

SELECT * FROM ESTADO;

-- atualizar registro específico
UPDATE ESTADO
SET NOME = 'SAO PAULO' 
WHERE ID = 1;

-- sem where todos os registros da tabela são alterados
UPDATE ESTADO
SET ATIVO = 'I';

-- alteração de vários atributos do registro
UPDATE ESTADO
SET NOME = 'Rio de Janeiro', ATIVO = 'A', DATA_CADASTRO = DEFAULT
WHERE ID = 6;

-- altera registros filtrando pela fk
UPDATE CIDADE 
SET ATIVO = 'A'
WHERE ID_ESTADO = 1;

-- o filtro pode ser qualquer outro atributo além da pk, mas a preferência é por registros únicos para não acabar alterando outros dados
UPDATE ESTADO 
SET ATIVO = 'A' 
WHERE SIGLA = 'ES';

-- deleta registro específico
DELETE FROM CIDADE
WHERE ID = 6;

-- deleta a partir da fk
DELETE FROM CIDADE
WHERE ID_ESTADO = 5;

DELETE FROM ESTADO
WHERE ID = 1; -- erro: não é possível deletar um registro que possua outros vinculados (dependentes), nesse caso deve-se excluir os vínculos primeiro


