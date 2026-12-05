USE cidades;

-- retorna todos os registros da tabela com todos os campos
SELECT * FROM cidade;
SELECT * FROM estado;

-- todos os registros, mas com campos específicos
SELECT nome, sigla FROM estado;

SELECT cidade.nome -- especifica a tabela do atributo tabela.atributo (cidade.nome)
FROM cidade; 

-- apelidar colunas e tabelas
SELECT 
	e.nome AS 'NOME DO ESTADO', -- para nomes com espaço usar aspas para definir o apelido como um texto
    e.sigla SIGLA_ESTADO, -- funciona sem AS
    e.ativo 'A'
FROM
	estado e;

-- filtrar registro específico pelo id
SELECT * FROM estado
WHERE id =1;

-- filtrar por outro atributo
SELECT cidade.id AS 'CÓDIGO DA CIDADE', cidade.nome
FROM cidade
WHERE cidade.nome = 'PIRASSUNUNGA';

-- filtrar por ano
SELECT cidade.nome FROM cidade
WHERE YEAR(data_cadastro) = 2026;

-- excluir um ano do filtro
SELECT cidade.nome FROM cidade
WHERE YEAR(data_cadastro) != 2026; -- ou <>

-- filtrar com condição OR
SELECT cidade.nome, cidade.id_estado AS 'código do estado'
FROM cidade
WHERE cidade.id_estado = 2
	  OR cidade.id_estado = 6;

-- filtrar com condição IN -> o registro pode estar entre as condições informadas
SELECT cidade.nome FROM cidade
WHERE YEAR(data_cadastro) IN (2026, 2025, 2024);

-- filtrar com condição AND
SELECT nome FROM cidade
WHERE YEAR(data_cadastro) < 2026
	  AND YEAR(data_cadastro) >= 2021; -- os registros obrigatoriamente devem estar entre os dois anos
      
SELECT nome FROM cidade
WHERE YEAR(data_cadastro) BETWEEN 2021 AND 2026; -- equivale ao anterior

SELECT nome FROM cidade
WHERE YEAR(data_cadastro) BETWEEN 2021 AND 2026
	AND ativo = 'a'; 