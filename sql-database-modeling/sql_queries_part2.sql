CREATE DATABASE aula_25_06;
USE aula_25_06;

CREATE TABLE clientes (
	codcli	INT AUTO_INCREMENT,
	cliente varchar(20),
	morada	 varchar(30),
	PRIMARY KEY(codcli)
);

CREATE TABLE produtos (
	codprod INT AUTO_INCREMENT,
	produto varchar(20),
	preco	 numeric(10,2),
	PRIMARY KEY(codprod)
);

CREATE TABLE encomendas (
	nenc	INT	 AUTO_INCREMENT,
	codcli		 int,
	codprod		 int,
	quant		 int,
	produtos_codprod int NOT NULL,
	clientes_codcli	 int NOT NULL,
	PRIMARY KEY(nenc)
);

ALTER TABLE encomendas ADD UNIQUE (codcli, codprod);
ALTER TABLE encomendas ADD CONSTRAINT encomendas_fk1 FOREIGN KEY (produtos_codprod) REFERENCES produtos(codprod);
ALTER TABLE encomendas ADD CONSTRAINT encomendas_fk2 FOREIGN KEY (clientes_codcli) REFERENCES clientes(codcli);