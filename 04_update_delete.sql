-- ARQUIVO: 04_update_delete.sql
-- Objetivo: Comandos UPDATE e DELETE com condições.

USE gigapizza_db;

-- -----------------------------------------------------
-- COMANDOS UPDATE (3 Comandos com WHERE)
-- -----------------------------------------------------

-- 1. Atualizar o status de um pedido que acaba de ser entregue:
UPDATE PEDIDO
SET status = 'Entregue', valor_total = valor_total + 1.00 -- Adiciona R$ 1.00 de gorjeta
WHERE id_pedido = 3;

-- 2. Corrigir o preço base de um sabor (a Portuguesa estava errada e agora é R$ 48.00):
UPDATE SABOR
SET preco_base = 48.00
WHERE nome_sabor = 'Portuguesa';

-- 3. Atualizar o status do entregador 'Carlos Motos' para 'Indisponível' temporariamente:
UPDATE ENTREGADOR
SET status = 'Indisponível'
WHERE nome = 'Carlos Motos';

-- -----------------------------------------------------
-- COMANDOS DELETE (3 Comandos com WHERE)
-- -----------------------------------------------------

-- 1. Excluir um cliente que não fez pedidos (exemplo didático, use com cautela em produção!):
-- Nota: Para este exemplo, vamos inserir um cliente temporário que será excluído.
INSERT INTO CLIENTE (nome, telefone, data_cadastro) VALUES ('Cliente Teste', '11900000000', '2025-11-01');
DELETE FROM CLIENTE
WHERE nome = 'Cliente Teste';

-- 2. Excluir um item de pedido específico que foi cancelado antes de ser feito:
-- Exclui o item 2 (e automaticamente o registro em PIZZA_SABOR graças ao ON DELETE CASCADE)
DELETE FROM ITEM_PEDIDO
WHERE id_item = 2; 

-- 3. Remover um sabor que será descontinuado (Frango Catu):
DELETE FROM SABOR
WHERE nome_sabor = 'Frango Catu'; 
-- Nota: O sistema NÃO permitirá deletar se o sabor ainda estiver em pedidos, 
-- a menos que os itens de pedidos relacionados a ele sejam excluídos primeiro.