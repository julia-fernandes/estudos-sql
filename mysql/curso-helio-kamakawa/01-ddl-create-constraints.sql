/*
comentário para múltiplas linhas
*/
-- comentário de uma linha

DROP DATABASE IF EXISTS VAREJO; -- deleta o banco apenas se ele existir, e executa os outros comandos conforme a execução

CREATE DATABASE VAREJO;
USE VAREJO;

DROP TABLE IF EXISTS ESTADO;

CREATE TABLE ESTADO(
	ID INT NOT NULL AUTO_INCREMENT,
    NOME VARCHAR(200) NOT NULL UNIQUE, -- constraint inline: restrições na mesma linha de definição do atributo
    SIGLA CHAR(2) NOT NULL UNIQUE,
    ATIVO CHAR(1) NOT NULL DEFAULT 'A', -- default: valor padrão caso nenhum valor seja informado
    DATA_CADASTRO DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, -- current_timestamp: data e hora atual do sistema
    
	-- constraint xnomex: nomeia a restrição (facilita a leitura de erro)
    CONSTRAINT PK_ESTADO PRIMARY KEY(ID),  -- constraint out of line: restrições em linha diferente do atributo
    
    CONSTRAINT ATIVO_A_OU_I CHECK(ATIVO IN ('A', 'I')) -- check: condição lógica para o valor do atributo, no caso, aceita apenas A ou I
);

 DESC ESTADO; -- descrição da estrutura da tabela
 
 -- consulta todas as constraints da tabela, exibe tipo e nomeação
 SELECT CONSTRAINT_NAME, CONSTRAINT_TYPE
 FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
 WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'ESTADO'; 