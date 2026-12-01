SELECT * FROM produto;
SELECT * FROM pedido;
-- 1 Junte os pedidos com seus respectivos produtos
SELECT p.*, pr.* FROM pedido p JOIN produto pr ON p.id_produto = pr.id;
-- 2 Junte os clientes com seus respectivos pedidos
SELECT cliente., pedido. FROM cliente JOIN pedido ON cliente.id = pedido.id_cliente;
-- 3 Mostre somente os pedidos junto com o cliente número 1
SELECT cliente.*, pedido.* FROM cliente JOIN pedido
    ON cliente.id = pedido.id_cliente
    WHERE cliente.id = 1;
-- 4 Mostre somente os ultimos 2 pedidos e seus respectivos produtos
SELECT p., pr. FROM pedido p JOIN produto pr
    ON p.id_produto = pr.id
    ORDER BY p.id DESC
    LIMIT 2;


-- atv 02

-- 1 Listando produtos
SELECT id, nome FROM produto
    ORDER BY nome ASC;

-- 2 Produtos mais recentes
SELECT * FROM produto
    ORDER BY id DESC LIMIT 5;

-- 3 Maiores pedidos
SELECT id, quantidade, valorunitario FROM pedido
    ORDER BY valorunitario DESC;

-- 4 Primeiros pedidos (10 últimos pedidos cadastrados)
SELECT * FROM pedido
    ORDER BY id DESC LIMIT 10;

-- 5 Pedidos com nomes dos clientes
SELECT p.id, c.nome, p.quantidade, p.valor_unitario FROM pedido p JOIN cliente c
    ON p.id_cliente = c.id;

-- 6 Pedidos com nome do produto
SELECT p.id, pr.nome, p.quantidade, p.valor_unitario FROM pedido p JOIN produto pr
    ON p.id_produto = pr.id;

-- 7 Pedidos completos
SELECT p.id, c.nome, pr.nome, p.quantidade, p.valor_unitario, p.subtotal FROM pedido p
    JOIN cliente c ON p.id_cliente = c.id
    JOIN produto pr ON p.id_produto = pr.id;

-- 8 Os 5 pedidos de maior valor
SELECT c.nome, pr.nome, p.subtotal FROM pedido p
    JOIN cliente c ON p.id_cliente = c.id
    JOIN produto pr ON p.id_produto = pr.id
    ORDER BY p.subtotal DESC
    LIMIT 5;

-- 9 Quantidade de clientes
SELECT COUNT() FROM cliente;

-- 10 Quantidade de produtos
SELECT COUNT() FROM produto;

-- 11 Quantidade de pedidos por cliente
SELECT c.nome, COUNT(p.id) FROM cliente c JOIN pedido p 
    ON c.id = p.id_cliente
    GROUP BY c.id, c.nome;

-- 12 Quantidade de pedidos por produto
SELECT pr.nome, COUNT(p.id) FROM produto pr JOIN pedido p 
    ON pr.id = p.id_produto
    GROUP BY pr.id, pr.nome
    ORDER BY pr.nome ASC;

-- 13 Valor total dos pedidos
SELECT SUM(subtotal) FROM pedido;

-- 14 Quantidade média por pedido
SELECT AVG(quantidade) FROM pedido;

-- 15 Total vendido por produto
SELECT pr.nome, SUM(p.subtotal) FROM produto pr JOIN pedido p 
    ON pr.id = p.id_produto
    GROUP BY pr.id, pr.nome
    ORDER BY SUM(p.subtotal) DESC;