-- ARQUIVO: 01_ddl_gigapizza.sql
-- Objetivo: Criação do Schema e de todas as tabelas do Modelo Lógico GigaPizza (3FN).

-- Cria o banco de dados
CREATE DATABASE IF NOT EXISTS gigapizza_db;

-- Seleciona o banco de dados para uso
USE gigapizza_db;

-- -----------------------------------------------------
-- 1. CLIENTE (Tabela Pai)
-- -----------------------------------------------------
CREATE TABLE CLIENTE (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15) UNIQUE,
    email VARCHAR(100),
    data_cadastro DATE,
    observacoes TEXT
);

-- -----------------------------------------------------
-- 2. ENTREGADOR (Tabela Pai)
-- -----------------------------------------------------
CREATE TABLE ENTREGADOR (
    id_entregador INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    telefone VARCHAR(15),
    status VARCHAR(20) -- Ex: 'Livre', 'Em Rota', 'Indisponível'
);

-- -----------------------------------------------------
-- 3. SABOR (Cardápio / Tabela Pai)
-- -----------------------------------------------------
CREATE TABLE SABOR (
    id_sabor INT PRIMARY KEY AUTO_INCREMENT,
    nome_sabor VARCHAR(50) UNIQUE NOT NULL,
    preco_base DECIMAL(10, 2) NOT NULL,
    lista_ingredientes TEXT
);

-- -----------------------------------------------------
-- 4. ENDERECO (Depende de CLIENTE)
-- -----------------------------------------------------
CREATE TABLE ENDERECO (
    id_endereco INT PRIMARY KEY AUTO_INCREMENT,
    fk_id_cliente INT NOT NULL,
    rua VARCHAR(100) NOT NULL,
    numero VARCHAR(10),
    bairro VARCHAR(50),
    cidade VARCHAR(50) DEFAULT 'São Paulo',
    cep VARCHAR(10),
    ponto_referencia VARCHAR(150),
    FOREIGN KEY (fk_id_cliente) REFERENCES CLIENTE(id_cliente)
);

-- -----------------------------------------------------
-- 5. PEDIDO (Tabela Central / Depende de CLIENTE, ENTREGADOR, ENDERECO)
-- -----------------------------------------------------
CREATE TABLE PEDIDO (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    fk_id_cliente INT NOT NULL,
    fk_id_entregador INT, -- Pode ser NULL se for retirada no local
    fk_id_endereco INT NOT NULL,
    data_hora DATETIME NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    taxa_entrega DECIMAL(10, 2) DEFAULT 0.00,
    status VARCHAR(20) NOT NULL, -- Ex: 'Aberto', 'Produção', 'Entregue'
    forma_pagamento VARCHAR(50),
    FOREIGN KEY (fk_id_cliente) REFERENCES CLIENTE(id_cliente),
    FOREIGN KEY (fk_id_entregador) REFERENCES ENTREGADOR(id_entregador),
    FOREIGN KEY (fk_id_endereco) REFERENCES ENDERECO(id_endereco)
);

-- -----------------------------------------------------
-- 6. ITEM_PEDIDO (Detalhe do Pedido / Depende de PEDIDO)
-- -----------------------------------------------------
CREATE TABLE ITEM_PEDIDO (
    id_item INT PRIMARY KEY AUTO_INCREMENT,
    fk_id_pedido INT NOT NULL,
    tamanho VARCHAR(20) NOT NULL, -- Ex: 'Grande', 'Média'
    quantidade_sabores INT NOT NULL,
    observacoes TEXT,
    FOREIGN KEY (fk_id_pedido) REFERENCES PEDIDO(id_pedido) ON DELETE CASCADE
);

-- -----------------------------------------------------
-- 7. PIZZA_SABOR (Tabela Associativa N:M / Depende de ITEM_PEDIDO e SABOR)
-- -----------------------------------------------------
CREATE TABLE PIZZA_SABOR (
    fk_id_item INT NOT NULL,
    fk_id_sabor INT NOT NULL,
    PRIMARY KEY (fk_id_item, fk_id_sabor),
    FOREIGN KEY (fk_id_item) REFERENCES ITEM_PEDIDO(id_item) ON DELETE CASCADE,
    FOREIGN KEY (fk_id_sabor) REFERENCES SABOR(id_sabor)
);