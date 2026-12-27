CREATE DATABASE futebol;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;


DROP TABLE IF EXISTS clube;
CREATE TABLE IF NOT EXISTS clube (
  Id_Clube int(11) NOT NULL AUTO_INCREMENT,
  Nome_Clube varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  Pais varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  Idade int(11) NOT NULL,
  Estádio varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (Id_Clube)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;


INSERT INTO clube (Id_Clube, Nome_Clube, Pais, Idade, Estádio) VALUES
(1, 'Real Madrid', 'Espanha', 134, 'Santiago Bernabéu'),
(2, 'Manchester U.', 'Inglaterra', 123, 'Old Trafford'),
(5, 'FC Porto', 'Portugal', 125, 'Dragão'),
(6, 'Sporting', 'Portugal', 100, 'Alvalade XXL');



DROP TABLE IF EXISTS jogador;
CREATE TABLE IF NOT EXISTS jogador (
  Num_Ateleta int(11) NOT NULL AUTO_INCREMENT,
  Nome varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  Idade int(11) NOT NULL,
  Nome_Clube varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  Posicao varchar(20) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (Num_Ateleta)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;


INSERT INTO jogador (Num_Ateleta, Nome, Idade, Nome_Clube, Posicao) VALUES
(1, 'Bruno Alves', 30, 'FC Porto', 'Defesa'),
(2, 'Deco', 31, 'Chesea FC', 'Médio'),
(5, 'Cristiano Ronaldo', 25, 'Real Madrid CF', 'Avançado'),
(6, 'Liedson', 29, 'Sorting CP', 'Avançado');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;


-- 1
SELECT * FROM jogador;

-- 2
SELECT Nome, Idade
FROM jogador
WHERE Idade <= 25;

-- 3
SELECT Nome, Idade
FROM jogador
WHERE Idade > 25 AND Idade < 30;

-- 4
SELECT Nome, Idade
FROM jogador
WHERE Idade > 30 OR Idade < 26;

-- 5
SELECT Nome, Idade
FROM jogador
WHERE Idade IN (30, 31);

-- 6
SELECT Nome
FROM jogador
WHERE Nome LIKE '%no%';


