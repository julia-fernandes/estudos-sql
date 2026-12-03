USE VAREJO;

SELECT * FROM ESTADO; -- traz todos os registros da tabela

-- inserir os dados na ordem dos atributos
INSERT INTO ESTADO(ID, NOME, SIGLA, ATIVO, DATA_CADASTRO)
VALUES(DEFAULT, 'MINAS GERAIS', 'MG', DEFAULT, DEFAULT); -- atributos com valor default não precisam ser informados, mas podem

-- formato date é yy/mm/dd
INSERT INTO ESTADO(ID, NOME, SIGLA, ATIVO, DATA_CADASTRO)
VALUES(DEFAULT, 'RIO DE JANEIRO', 'RJ', 'A' , '2026-12-03');  -- inserir em datetime sem informar a hora deixa o registro com o horário 00:00:00

-- insert com atributos default omitidos
INSERT INTO ESTADO(NOME, SIGLA)
VALUES('ESPIRITO SANTO', 'ES');

-- chave estrangeira precisa ser informada
INSERT INTO CIDADE(NOME, ID_ESTADO)
VALUES('PIRASSUNUNGA', 1);

-- multiplos inserts (mysql)
INSERT INTO CIDADE(NOME, ID_ESTADO)
VALUES  ('ARARAS', 1),
		('TEOFILO OTONI', 5),
        ('RIO DE JANEIRO', 6);
        
SELECT * FROM CIDADE;