-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 02/11/2025 às 22:22
-- Versão do servidor: 10.4.28-MariaDB
-- Versão do PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `bd_venda`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `cidade`
--

CREATE TABLE `cidade` (
  `codigo_cid` int(11) NOT NULL,
  `nome_cid` varchar(40) NOT NULL,
  `estado_cid` varchar(2) NOT NULL,
  `cep_cid` varchar(9) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cidade`
--

INSERT INTO `cidade` (`codigo_cid`, `nome_cid`, `estado_cid`, `cep_cid`) VALUES
(1, 'Ubá', 'MG', '36500-00');

-- --------------------------------------------------------

--
-- Estrutura para tabela `cliente`
--

CREATE TABLE `cliente` (
  `codigo_cli` int(11) NOT NULL,
  `nome_cli` varchar(40) NOT NULL,
  `cpf_cli` varchar(14) NOT NULL,
  `logradouro_cli` varchar(40) NOT NULL,
  `bairro_cli` varchar(40) NOT NULL,
  `numero_cli` int(11) NOT NULL,
  `cidade_cli` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cliente`
--

INSERT INTO `cliente` (`codigo_cli`, `nome_cli`, `cpf_cli`, `logradouro_cli`, `bairro_cli`, `numero_cli`, `cidade_cli`) VALUES
(1, 'Felippe Faêda', '123.456.789-89', 'Rua Presidente Antonio Carlos', 'Centro', 222, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `itens_pedido`
--

CREATE TABLE `itens_pedido` (
  `codigo_item` int(11) NOT NULL,
  `pedido_item` int(11) NOT NULL,
  `produto_item` int(11) NOT NULL,
  `quantidade_item` int(11) NOT NULL,
  `valor_total_item` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `itens_pedido`
--

INSERT INTO `itens_pedido` (`codigo_item`, `pedido_item`, `produto_item`, `quantidade_item`, `valor_total_item`) VALUES
(1, 1, 1, 1, 10000),
(2, 1, 1, 1, 10000),
(3, 2, 1, 1, 10000),
(4, 2, 2, 2, 3000);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedido`
--

CREATE TABLE `pedido` (
  `codigo_ped` int(11) NOT NULL,
  `cliente_ped` int(11) NOT NULL,
  `data_ped` date NOT NULL,
  `nota_fiscal_ped` int(11) NOT NULL,
  `valor_total_ped` decimal(10,0) NOT NULL,
  `status_ped` varchar(40) NOT NULL,
  `usuario_ped` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pedido`
--

INSERT INTO `pedido` (`codigo_ped`, `cliente_ped`, `data_ped`, `nota_fiscal_ped`, `valor_total_ped`, `status_ped`, `usuario_ped`) VALUES
(1, 1, '2025-11-02', 1, 20000, 'Processado.', 1),
(2, 1, '2025-11-02', 2, 13000, 'Processado.', 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `produto`
--

CREATE TABLE `produto` (
  `codigo_prod` int(11) NOT NULL,
  `nome_prod` varchar(40) NOT NULL,
  `valor_prod` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produto`
--

INSERT INTO `produto` (`codigo_prod`, `nome_prod`, `valor_prod`) VALUES
(1, 'Iphone 17 Pro Max', 10000),
(2, 'Xaiomi Read Mi 14 Pro', 1500);

-- --------------------------------------------------------

--
-- Estrutura para tabela `usuario`
--

CREATE TABLE `usuario` (
  `codigo_usu` int(11) NOT NULL,
  `nome_usu` varchar(40) NOT NULL,
  `login_usu` varchar(40) NOT NULL,
  `senha_usu` varchar(40) NOT NULL,
  `datacadastro_usu` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `usuario`
--

INSERT INTO `usuario` (`codigo_usu`, `nome_usu`, `login_usu`, `senha_usu`, `datacadastro_usu`) VALUES
(1, 'José da Silva', 'jose.silva', '123456', '2025-10-18');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `cidade`
--
ALTER TABLE `cidade`
  ADD PRIMARY KEY (`codigo_cid`);

--
-- Índices de tabela `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`codigo_cli`),
  ADD KEY `fk_cidade_cliente` (`cidade_cli`);

--
-- Índices de tabela `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD PRIMARY KEY (`codigo_item`),
  ADD KEY `fk_item_pedido` (`pedido_item`),
  ADD KEY `fk_produto_item` (`produto_item`);

--
-- Índices de tabela `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`codigo_ped`),
  ADD KEY `fk_usuario_pedido` (`usuario_ped`),
  ADD KEY `fk_cliente_pedido` (`cliente_ped`);

--
-- Índices de tabela `produto`
--
ALTER TABLE `produto`
  ADD PRIMARY KEY (`codigo_prod`);

--
-- Índices de tabela `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`codigo_usu`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `cliente`
--
ALTER TABLE `cliente`
  ADD CONSTRAINT `fk_cidade_cliente` FOREIGN KEY (`cidade_cli`) REFERENCES `cidade` (`codigo_cid`);

--
-- Restrições para tabelas `itens_pedido`
--
ALTER TABLE `itens_pedido`
  ADD CONSTRAINT `fk_item_pedido` FOREIGN KEY (`pedido_item`) REFERENCES `pedido` (`codigo_ped`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_produto_item` FOREIGN KEY (`produto_item`) REFERENCES `produto` (`codigo_prod`);

--
-- Restrições para tabelas `pedido`
--
ALTER TABLE `pedido`
  ADD CONSTRAINT `fk_cliente_pedido` FOREIGN KEY (`cliente_ped`) REFERENCES `cliente` (`codigo_cli`),
  ADD CONSTRAINT `fk_usuario_pedido` FOREIGN KEY (`usuario_ped`) REFERENCES `usuario` (`codigo_usu`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
