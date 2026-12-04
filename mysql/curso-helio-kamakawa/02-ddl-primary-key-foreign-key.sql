USE cidades;

CREATE TABLE cidade(
	id INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(200) NOT NULL,
    ativo CHAR(1) NOT NULL DEFAULT 'A',
    data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_estado INT NOT NULL,
    
    -- primary key: identificador único de cada registro da tabela
    CONSTRAINT pk_cidade PRIMARY KEY(id),
    
    -- foreign key: chave estrangeira, identificador(pk) de outra tabela, presente na atual,  que estabelece o vínculo entre elas
    CONSTRAINT fk_estado FOREIGN KEY(id_estado) REFERENCES estado(id),
    
    -- a combinação de ambos os atributos deve ser única para cada registro -> impede cadastrar Belém-PA duas vezes, mas permite Belém-AL
    CONSTRAINT cidade_unica UNIQUE(nome, id_estado),
    
    CHECK(ativo IN('A', 'I'))
);

-- para descobrir o nome da constraint check que não foi nomeada em sua criação
SELECT CONSTRAINT_NAME, CHECK_CLAUSE
FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = DATABASE();
