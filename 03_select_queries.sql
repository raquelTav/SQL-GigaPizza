-- ARQUIVO: 03_select_queries.sql
-- Objetivo: Consultas avançadas para análise de dados.

USE gigapizza_db;

-- 1. Consultar Entregadores Disponíveis e seus contatos (SELECT com WHERE e ORDER BY)
SELECT 
    nome, 
    telefone
FROM ENTREGADOR
WHERE status = 'Livre'
ORDER BY nome ASC;

-- 2. Listar Clientes e o Total Gasto (JOIN e GROUP BY)
SELECT
    C.nome AS Nome_Cliente,
    COUNT(P.id_pedido) AS Total_Pedidos,
    SUM(P.valor_total) AS Valor_Total_Gasto
FROM CLIENTE C
LEFT JOIN PEDIDO P ON C.id_cliente = P.fk_id_cliente
GROUP BY C.nome
ORDER BY Valor_Total_Gasto DESC;

-- 3. Detalhar os Itens de um Pedido Específico (JOINs Múltiplos)
-- Detalha o que foi pedido (sabor e tamanho) para o Pedido ID 1
SELECT
    P.id_pedido,
    I.tamanho AS Tamanho_Pizza,
    S.nome_sabor AS Sabor,
    I.observacoes
FROM PEDIDO P
JOIN ITEM_PEDIDO I ON P.id_pedido = I.fk_id_pedido
JOIN PIZZA_SABOR PS ON I.id_item = PS.fk_id_item
JOIN SABOR S ON PS.fk_id_sabor = S.id_sabor
WHERE P.id_pedido = 1;

-- 4. Encontrar os Sabores Mais Vendidos (Agregação, JOIN e LIMIT)
SELECT
    S.nome_sabor AS Sabor,
    COUNT(PS.fk_id_sabor) AS Quantidade_Vendida
FROM PIZZA_SABOR PS
JOIN SABOR S ON PS.fk_id_sabor = S.id_sabor
GROUP BY S.nome_sabor
ORDER BY Quantidade_Vendida DESC
LIMIT 3;

-- 5. Consultar Endereços para Entregas Pendentes (JOIN e Condição de Status)
SELECT
    P.id_pedido,
    E.rua,
    E.numero,
    E.bairro,
    C.nome AS Cliente
FROM PEDIDO P
JOIN ENDERECO E ON P.fk_id_endereco = E.id_endereco
JOIN CLIENTE C ON P.fk_id_cliente = C.id_cliente
WHERE P.status IN ('Produção', 'Saiu para Entrega')
ORDER BY P.data_hora ASC;