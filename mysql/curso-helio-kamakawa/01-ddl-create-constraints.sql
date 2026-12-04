/* comentário para múltiplas linhas */
-- comentário de uma linha

CREATE DATABASE cidades;
USE cidades;

DROP DATABASE IF EXISTS cidades; -- deleta o banco apenas se ele existir, e executa os outros comandos conforme a execução

CREATE TABLE estado(
	id INT NOT NULL AUTO_INCREMENT,
    nome VARCHAR(200) NOT NULL UNIQUE, -- constraint inline: restrições na mesma linha de definição do atributo
    sigla CHAR(2) NOT NULL UNIQUE,
    ativo CHAR(1) NOT NULL DEFAULT 'A', -- default: valor padrão caso nenhum valor seja informado
    data_cadastro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, -- current_timestamp: data e hora atual do sistema
    
	-- constraint xnomex: nomeia a restrição (facilita a leitura de erro)
    CONSTRAINT pk_estado PRIMARY KEY(id),  -- constraint out of line: restrições em linha diferente do atributo
    
    CONSTRAINT ativo_a_ou_i CHECK(ativo IN ('A', 'I')) -- check: condição lógica para o valor do atributo, no caso, aceita apenas A ou I
);

 DESC estado; -- descrição da estrutura da tabela
 
 -- consulta todas as constraints da tabela, exibe tipo e nomeação
 SELECT CONSTRAINT_NAME, CONSTRAINT_TYPE
 FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
 WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'estado'; 