-- A quantas tabelas o banco de dados possui?
show tables;
-- B quantos Clientex Cadastrados?
select * from clientes;
select count (*) from clientes;
select count (*) as `total de clientes` from clientes;
-- C Quantas pizzas Cadastradas?
select count(*) as `total de pizzas` from pizzas;
-- D Quantas pizzas o pedido n° 3 possui?
select * from pedidos;
select * from itens_pedidos;
select * from itens_pedidos where pedido_id = 3;
select sum(quantidade) from itens_pedido where pedido_id = 3;
select sum(quantidade) as `total de pizzas` from itens_pedido where pedido_id =3;
-- E Qual nome do \Cliente que fez o pedido n° 3?
select * from pedidos;
select * from clientes;
-- F Quais os nomes das pizzas do pedido n° 3?