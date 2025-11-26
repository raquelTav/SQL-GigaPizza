-- ARQUIVO: 02_insert_data.sql
-- Objetivo: Povoar as tabelas do GigaPizza com dados de exemplo.

USE gigapizza_db;

-- -----------------------------------------------------
-- 1. Inserção de CLIENTES
-- -----------------------------------------------------
INSERT INTO CLIENTE (nome, telefone, email, data_cadastro) VALUES
('João Silva', '11987654321', 'joao.silva@email.com', '2025-10-01'),
('Maria Oliveira', '11912345678', 'maria.o@email.com', '2025-10-05'),
('Pedro Souza', '11990001111', 'pedro.s@email.com', '2025-11-20'),
('Ana Paula', '11955554444', 'ana.paula@email.com', '2025-11-25');

-- -----------------------------------------------------
-- 2. Inserção de ENTREGADORES
-- -----------------------------------------------------
INSERT INTO ENTREGADOR (nome, cpf, status) VALUES
('Carlos Motos', '11122233344', 'Livre'),
('Fernanda Bike', '55566677788', 'Em Rota'),
('Rafael Carro', '99900011122', 'Livre');

-- -----------------------------------------------------
-- 3. Inserção de SABORES
-- -----------------------------------------------------
INSERT INTO SABOR (nome_sabor, preco_base, lista_ingredientes) VALUES
('Mussarela', 35.00, 'Molho, Mussarela, Orégano'),
('Calabresa', 38.00, 'Molho, Mussarela, Calabresa, Cebola'),
('Portuguesa', 45.00, 'Molho, Mussarela, Presunto, Ovos, Cebola, Azeitona'),
('Frango Catu', 42.00, 'Molho, Mussarela, Frango Desfiado, Catupiry');

-- -----------------------------------------------------
-- 4. Inserção de ENDERECOS
-- -----------------------------------------------------
INSERT INTO ENDERECO (fk_id_cliente, rua, numero, bairro, cep) VALUES
(1, 'Rua das Pizzas', '100', 'Bela Vista', '01000-000'),
(2, 'Av. dos Jardins', '500', 'Jardim Paulista', '02000-000'),
(1, 'Rua Secundária', '50', 'Bela Vista', '01000-001'),
(4, 'Alameda Principal', '12', 'Centro', '03000-000');

-- -----------------------------------------------------
-- 5. Inserção de PEDIDOS
-- -----------------------------------------------------
-- Pedido 1: João Silva (Entregue)
INSERT INTO PEDIDO (fk_id_cliente, fk_id_entregador, fk_id_endereco, data_hora, valor_total, taxa_entrega, status, forma_pagamento) VALUES
(1, 1, 1, '2025-11-20 20:15:00', 85.00, 5.00, 'Entregue', 'PIX');

-- Pedido 2: Maria Oliveira (Em Produção)
INSERT INTO PEDIDO (fk_id_cliente, fk_id_entregador, fk_id_endereco, data_hora, valor_total, taxa_entrega, status, forma_pagamento) VALUES
(2, NULL, 2, '2025-11-26 19:30:00', 42.00, 0.00, 'Produção', 'Cartão Débito');

-- Pedido 3: Ana Paula (Saiu para Entrega)
INSERT INTO PEDIDO (fk_id_cliente, fk_id_entregador, fk_id_endereco, data_hora, valor_total, taxa_entrega, status, forma_pagamento) VALUES
(4, 2, 4, '2025-11-26 20:00:00', 90.00, 7.00, 'Saiu para Entrega', 'Dinheiro');


-- -----------------------------------------------------
-- 6. Inserção de ITEM_PEDIDO e PIZZA_SABOR (Relacionamentos)
-- -----------------------------------------------------
-- Pedido 1: 1 Pizza Grande (Meio Mussarela, Meio Portuguesa)
INSERT INTO ITEM_PEDIDO (fk_id_pedido, tamanho, quantidade_sabores, observacoes) VALUES
(1, 'Grande', 2, 'Sem azeitonas na parte portuguesa.');
-- PIZZA_SABOR para o Item 1
INSERT INTO PIZZA_SABOR (fk_id_item, fk_id_sabor) VALUES
(1, 1), -- Mussarela
(1, 3); -- Portuguesa

-- Pedido 2: 1 Pizza Média (Frango Catupiry)
INSERT INTO ITEM_PEDIDO (fk_id_pedido, tamanho, quantidade_sabores, observacoes) VALUES
(2, 'Média', 1, 'Borda recheada.');
-- PIZZA_SABOR para o Item 2
INSERT INTO PIZZA_SABOR (fk_id_item, fk_id_sabor) VALUES
(2, 4); -- Frango Catu

-- Pedido 3: 2 Pizzas Grandes (Item 3 e Item 4)
INSERT INTO ITEM_PEDIDO (fk_id_pedido, tamanho, quantidade_sabores, observacoes) VALUES
(3, 'Grande', 1, 'Bem assada.'); -- Item 3: Calabresa
INSERT INTO ITEM_PEDIDO (fk_id_pedido, tamanho, quantidade_sabores, observacoes) VALUES
(3, 'Grande', 1, NULL); -- Item 4: Mussarela
-- PIZZA_SABOR para o Item 3
INSERT INTO PIZZA_SABOR (fk_id_item, fk_id_sabor) VALUES
(3, 2); -- Calabresa
-- PIZZA_SABOR para o Item 4
INSERT INTO PIZZA_SABOR (fk_id_item, fk_id_sabor) VALUES
(4, 1); -- Mussarela