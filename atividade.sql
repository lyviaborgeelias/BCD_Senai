-- Listar clientes com compras acima da média.
select c.nome, sum(p.preco * i.quantidade) as valor_total
from clientes c 
join pedidos pe on c.id_cliente = pe.id_cliente -- procurando o id do cliente dentro de pedidos
join itens_pedido i on pe.id_pedido = i.id_pedido -- procurando o id do pedido dentro de itens
join produtos p on i.id_produto = p.id_produto -- procurando o id do produto dentro de produtos
group by c.id_cliente, c.nome -- agrupando os nomes encontrados nos id para associar aos preços
having valor_total > (
	select avg(total_vendas) -- faz o calculo da média dos pedidos
    from(
		select sum(p2.preco * i2.quantidade) as total_vendas 
        from pedidos pe2
        join itens_pedido i2 on pe2.id_pedido = i2.id_pedido -- procura id do pedido dentro de itens
        join produtos p2 on i2.id_produto = p2.id_produto -- procura id do pe
        group by pe2.id_pedido
	)as media
);

UPDATE produtos SET categoria = 'Eletrônicos' WHERE id_produto IN (1,4);
UPDATE produtos SET categoria = 'Roupas' WHERE id_produto = 2;
UPDATE produtos SET categoria = 'Beleza' WHERE id_produto = 3;
UPDATE produtos SET categoria = 'Acessórios' WHERE id_produto = 5;

-- Listar produtos mais caros que todos de uma categoria
SELECT nome_produto, preco
FROM produtos
WHERE categoria = 'Eletrônicos'
AND preco = (
    SELECT MAX(preco)
    FROM produtos
    WHERE categoria = 'Eletrônicos'
);

-- Listar clientes sem pedidos utilizando not in e depois refazer a missão com not exists
-- NOT IN
SELECT * FROM clientes 
WHERE id_cliente NOT IN (SELECT id_cliente FROM pedidos);

-- NOT EXISTS
SELECT *
FROM clientes c
WHERE NOT EXISTS (
    SELECT 1 FROM pedidos p WHERE c.id_cliente = p.id_cliente
);