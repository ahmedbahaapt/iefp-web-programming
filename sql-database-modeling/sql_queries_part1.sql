CREATE DATABASE aula_23_06;
USE aula_23_06;

CREATE TABLE Clientes	(
	CodCli INT AUTO_INCREMENT,
    Cliente VARCHAR(20),
    Morada VARCHAR(30),
    PRIMARY KEY (CodCli)
);
    
CREATE TABLE Produtos	(
	CodProd INT AUTO_INCREMENT,
    Produto VARCHAR(20),
    Preco NUMERIC(10, 2),
    PRIMARY KEY (CodProd)
);

CREATE TABLE Encomendas	(
	NEnc INT AUTO_INCREMENT,
    CodCli INT,
    CodProd INT,
    Quant INT,
    FOREIGN KEY (CodCli) REFERENCES Clientes(CodCli),
    FOREIGN KEY (CodProd) REFERENCES Produtos(CodProd),
    PRIMARY KEY (NEnc)
);

 
INSERT INTO Clientes (Cliente, Morada)
VALUES
('Aníbal', 'Lisboa'),
('Belmiro', 'Braga'),
('Casimiro', 'Coimbra');
 
INSERT INTO Produtos (Produto, Preco)
VALUES
('Portátil', 400),
('Berbequim', 50),
('MS Office', 150);
 
INSERT INTO Encomendas (CodCli, CodProd, Quant)
VALUES
(1, 1, 10),
(2, 1, 2),
(3, 2, 5),
(1, 3, 1);

SELECT * FROM Produtos;
SELECT * FROM Clientes;
SELECT * FROM Encomendas;

SELECT Cliente
FROM Clientes
WHERE Morada = 'Lisboa';

UPDATE Produtos
SET Preco = 350
Where CodProd = 1;

SELECT AVG(preco) AS media_preco
FROM Produtos;


CREATE VIEW MAXIMO AS
SELECT MAX(preco) AS preco_maximo
FROM Produtos
WHERE Produto LIKE 'MS Office';




 




    