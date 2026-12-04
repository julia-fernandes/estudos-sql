USE cidades;

SELECT * FROM estado;

-- atualizar registro específico
UPDATE estado
SET nome = 'SAO PAULO' 
WHERE id = 1;

-- sem where todos os registros da tabela são alterados (muito cuidade)
UPDATE estado
SET ativo = 'I';

-- alteração de vários atributos do registro
UPDATE estado
SET nome = 'Rio de Janeiro', ativo = 'A', data_cadastro = '2026-12-03'
WHERE id = 3;

-- altera registros filtrando pela fk
UPDATE cidade 
SET ativo = 'A'
WHERE id_estado = 1;

SELECT * FROM cidade;

-- o filtro pode ser qualquer outro atributo além da pk, mas a preferência é por registros únicos para não acabar alterando outros dados
UPDATE estado 
SET ativo = 'A' 
WHERE sigla = 'ES';

select * from cidade join estado on sigla = 'ES'; 

-- deleta registro específico
DELETE FROM cidade
WHERE id = 2;

-- deleta a partir da fk
DELETE FROM cidade
WHERE id_estado = 3;

DELETE FROM estado
WHERE id = 1; -- erro: não é possível deletar um registro que possua outros vinculados (dependentes), nesse caso deve-se excluir os vínculos primeiro


