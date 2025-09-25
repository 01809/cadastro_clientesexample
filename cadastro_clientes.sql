-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 05/09/2025 às 16:34
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

CREATE DATABASE cadastro_clientes;

USE cadastro_clientes;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;


CREATE TABLE `cliente` (
  `id` int(11) NOT NULL,
  `nome` int(30) NOT NULL,
  `idade` int(11) NOT NULL,
  `email` int(11) NOT NULL,
  `data_cadastro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

ALTER TABLE cliente MODIFY COLUMN idade TINYINT UNSIGNED NOT NULL DEFAULT= 0;
ALTER TABLE cliente MODIFY COLUMN nome VARCHAR(30) NOT NULL;
ALTER TABLE cliente MODIFY COLUMN email VARCHAR(11) NOT NULL;

ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id`);

ALTER TABLE cliente MODIFY COLUMN id BINARY(16) NOT NULL 
DEFAULT (UNHEX(REPLACE(UUID(), '-', ''))),

--REMOVE PRIMARY KEY
DROP PRIMARY KEY 
ADD PRIMARY KEY(id)



INSERT INTO cliente ('id','nome','email','data_cadastro') VALUES --id,nome,idade,email,data ;
(1,'Andrey',)

CREATE TABLE `produtos` (
  `id` int(15) NOT NULL,
  `nome` varchar(11) NOT NULL,
  `preco` decimal(10,0) NOT NULL,
  `estoque` int(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

alter table produtos MODIFY COLUMN id BINARY(16) NOT NULL 
DEFAULT (UNHEX(REPLACE(UUID(), '-', ''))),
DROP PRIMARY KEY 
ADD PRIMARY KEY(id);



INSERT INTO `produtos` (`id`, `nome`, `preco`, `estoque`) VALUES
(16, '12', 12, 0),
(18, '0', 12, 12),
(19, 'PRODUTO3', 12, 12),
(23, 'produto 4 teste', 12, 12),
(24, 'produto 5', 9.99, 7);


ALTER TABLE `produtos`
  ADD PRIMARY KEY (`id`);



ALTER TABLE `produtos`
  MODIFY `id` int(15) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;