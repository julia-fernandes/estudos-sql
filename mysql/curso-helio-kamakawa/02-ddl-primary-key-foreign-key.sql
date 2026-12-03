USE VAREJO;

CREATE TABLE CIDADE(
	ID INT NOT NULL,
    NOME VARCHAR(200) NOT NULL,
    ATIVO CHAR(1) NOT NULL DEFAULT 'A',
    DATA_CADASTRO DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ID_ESTADO INT NOT NULL,
    
    -- primary key: identificador único de cada registro da tabela
    CONSTRAINT PK_CIDADE PRIMARY KEY(ID),
    
    -- foreign key: chave estrangeira, identificador(pk) de outra tabela, presente na atual,  que estabelece o vínculo entre elas
    CONSTRAINT FK_ESTADO FOREIGN KEY(ID_ESTADO) REFERENCES ESTADO(ID),
    
    -- a combinação de ambos os atributos deve ser única para cada registro -> impede cadastrar Belém-PA duas vezes, mas permite Belém-AL
    CONSTRAINT CIDADE_UNICA UNIQUE(NOME, ID_ESTADO),
    
    CHECK(ATIVO IN('A', 'I'))
);

-- para descobrir o nome da constraint check que não foi nomeada em sua criação
SELECT CONSTRAINT_NAME, CHECK_CLAUSE
FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS
WHERE CONSTRAINT_SCHEMA = DATABASE();
