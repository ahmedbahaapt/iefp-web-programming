CREATE DATABASE hotel;
USE hotel;


CREATE TABLE cliente (
    num_cliente INT PRIMARY KEY,
    nome VARCHAR(50)
);

CREATE TABLE hotel (
    sigla VARCHAR(10) PRIMARY KEY,
    designacao VARCHAR(50)
);

CREATE TABLE quarto (
    numero INT,
    sigla VARCHAR(10),
    num_camas INT,
    preco FLOAT(8,2),

    PRIMARY KEY (numero, sigla)
);

CREATE TABLE reserva (
    num_reserva INT PRIMARY KEY,
    num_cliente INT,
    dia_entrada DATE,
    dia_saida DATE
);

CREATE TABLE reserva_quarto (
    num_reserva INT,
    sigla VARCHAR(10),
    numero INT,
    camaextra INT,
    num_pessoas INT,

    PRIMARY KEY (num_reserva, sigla, numero)
);

CREATE TABLE fatura (
    num_fatura INT PRIMARY KEY,
    num_reserva INT,
    data DATE,
    valor FLOAT(8,2)
);

CREATE TABLE individual (
    num_cliente INT PRIMARY KEY,
    nif INT
);

CREATE TABLE organizacoes (
    num_cliente INT PRIMARY KEY,
    contato VARCHAR(512),
    nipc INT
);

/* =========================
   CHAVES ESTRANGEIRAS
========================= */

/* reserva -> cliente */
ALTER TABLE reserva
ADD CONSTRAINT fk_reserva_cliente
FOREIGN KEY (num_cliente)
REFERENCES cliente(num_cliente)
ON UPDATE CASCADE
ON DELETE CASCADE;

/* fatura -> reserva */
ALTER TABLE fatura
ADD CONSTRAINT fk_fatura_reserva
FOREIGN KEY (num_reserva)
REFERENCES reserva(num_reserva)
ON UPDATE CASCADE
ON DELETE CASCADE;

/* individual -> cliente */
ALTER TABLE individual
ADD CONSTRAINT fk_individual_cliente
FOREIGN KEY (num_cliente)
REFERENCES cliente(num_cliente)
ON UPDATE CASCADE
ON DELETE CASCADE;

/* organizacoes -> cliente */
ALTER TABLE organizacoes
ADD CONSTRAINT fk_organizacao_cliente
FOREIGN KEY (num_cliente)
REFERENCES cliente(num_cliente)
ON UPDATE CASCADE
ON DELETE CASCADE;

/* quarto -> hotel */
ALTER TABLE quarto
ADD CONSTRAINT fk_quarto_hotel
FOREIGN KEY (sigla)
REFERENCES hotel(sigla)
ON UPDATE CASCADE
ON DELETE CASCADE;

/* reserva_quarto -> reserva */
ALTER TABLE reserva_quarto
ADD CONSTRAINT fk_rq_reserva
FOREIGN KEY (num_reserva)
REFERENCES reserva(num_reserva)
ON UPDATE CASCADE
ON DELETE CASCADE;

/* reserva_quarto -> quarto */
ALTER TABLE reserva_quarto
ADD CONSTRAINT fk_rq_quarto
FOREIGN KEY (numero, sigla)
REFERENCES quarto(numero, sigla)
ON UPDATE CASCADE
ON DELETE CASCADE;


-- 1 Listar, para cada cliente Individual e Organização, o nome, NIF e NIPC
SELECT cliente.nome, individual.nif, organizacoes.nipc
FROM cliente
LEFT JOIN individual ON cliente.num_cliente = individual.num_cliente
LEFT JOIN organizacoes ON cliente.num_cliente = organizacoes.num_cliente
WHERE individual.nif IS NOT NULL OR organizacoes.nipc IS NOT NULL;


-- 2 Listar o número de clientes individuais com reservas
SELECT cliente.num_cliente, reserva.num_reservas
FROM cliente




-- 1
SELECT hotel.designacao, COUNT(quarto.numero) AS 'numero_de_quartos'
FROM hotel
LEFT JOIN quarto ON hotel.sigla = quarto.sigla
GROUP BY hotel.designacao;

-- 2
SELECT hotel.designacao, MAX(quarto.numero) AS 'maior_numero_quartos_livres'
FROM hotel
