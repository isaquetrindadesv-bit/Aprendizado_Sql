CREATE TABLE CHAT.CliENTES(
idCliente INT IDENTITY,
nomeCliente VARCHAR(80),
cidadeCliente VARCHAR(80)
);

-------------------------------------------------------------------Criação da tabela clientes ^

INSERT CHAT.Clientes(nomeCliente, cidadeCliente)
VALUES('jose','Salvador'),
	  ('Maria','Salvador'), 
	  ('joao','Pernabuco');

------------------------------------------------------------------- Inserindo valores na tabela clientes ^

SELECT COUNT(DISTINCT cidadeCliente)
FROM CHAT.Clientes

------------------------------------------------------------------- Buscando informações de quantas cidades a "empresa" esta atuando ^

ALTER TABLE CHAT.Clientes
ADD idadeClientes INT 

------------------------------------------------------------------- Criando uma coluna de idade para a tabela de clientes ^

UPDATE CHAT.Clientes
SET idadeClientes = 55
WHERE nomeCliente = 'jose';

UPDATE CHAT.Clientes
SET idadeClientes = 48
WHERE nomeCliente = 'Maria';

UPDATE CHAT.Clientes
SET idadeClientes = 32
WHERE nomeCliente = 'joao';

------------------------------------------------------------------- Inserindo valores na nova coluna "idadeCliente" ^

SELECT *
FROM CHAT.Clientes
ORDER BY idadeClientes DESC;

------------------------------------------------------------------- Ordenando os clientes do maior para o menor	 ^

SELECT nomeCliente , cidadeCliente
FROM CHAT.Clientes
WHERE idadeClientes BETWEEN 32 AND 50
		
------------------------------------------------------------------- Buscando clientes na faixa faixa de 32 a 50 anos ^

SELECT nomeCliente , cidadeCliente
FROM CHAT.Clientes
WHERE idadeClientes IN (32 , 50) 

------------------------------------------------------------------- Buscando clientes com idade de 32 e 50 anos ^

SELECT nomeCliente , cidadeCliente
FROM CHAT.Clientes
WHERE idadeClientes IN (32 , 50) OR nomeCliente = 'jose'

------------------------------------------------------------------- Buscando clientes com idade de 32 e 50 anos ou que tenha o nome de "jose" ^

SELECT nomeCliente , cidadeCliente
FROM CHAT.Clientes
WHERE nomeCliente LIKE 'j%'

------------------------------------------------------------------- Buscando clientescujo oo nome comece com a letra "j" ^