create database BoschStoreOnline;
use BoschStoreOnline;

create table clientes(
	id_cliente int auto_increment primary key,
    nome varchar(255),
    email varchar(255),
    cidade varchar(100)
);

create table produtos(
	id_produto int auto_increment primary key,
    nome_produto varchar(255),
    preco decimal(10,2),
    categoria varchar(255)
);

create table pedidos(
	id_pedido int auto_increment primary key,
    id_cliente int,
    foreign key (id_cliente) references clientes(id_cliente),
    data_pedido datetime
);

create table itens_pedido(
	id_item int auto_increment primary key,
    id_pedido int,
    foreign key (id_pedido) references pedidos(id_pedido),
    id_produto int,
    foreign key (id_produto) references produtos(id_produto),
    quantidade int
);

insert into clientes (nome, email, cidade) values
	('Arquimedes Bernardes', 'arq@gmail.com', 'São Paulo'),
    ('Evelyn Lopes', 'eve@gmail.com', 'Rio de Janeiro'),
    ('Lyvia Abreu', 'lyv@gmail.com', 'São Paulo'),
    ('Nayra dos Santos', 'nay@gmail.com', 'Curitiba'),
    ('Suzana Marcellino Ramos', 'suz@gmail.com', 'Rio de Janeiro');
    
insert into produtos (nome_produto, categoria, preco) values
	('Fone de ouvido Bluetooth', 'Celular', 35.00),
    ('Camiseta Básica Masculina/Feminina', 'Pessoal', 25.00),
    ('Body Splash/Hidratante Corporal ', 'Pessoal', 50.00),
    ('Capa para Celular', 'Celular', 15.00),
    ('Óculos de Sol', 'Pessoal', 10.00);

insert into pedidos (id_cliente, data_pedido) values
	(1 , '2026/03/24'),
    (2 , '2026/03/20'),
    (3 , '2026/03/02'),
    (5 , '2026/02/05'),
    (4 , '2026/01/01');

insert into itens_pedido (id_pedido, id_produto, quantidade) values
	(1 , 1, 5),
    (2 , 2, 4),
    (3 , 4, 3),
    (5 , 5, 2),
    (4 , 3, 1);

-- Listar: nome do cliente, numero do pedido e a data do pedido
select a.nome, b.id_pedido, b.data_pedido
from clientes a right join pedidos b
on a.id_cliente = b.id_cliente;

-- Listar: nome do cliente, nome do produto e quantidade
select a.nome, d.nome_produto, c.quantidade
from clientes a 
inner join pedidos b on a.id_cliente = b.id_cliente
inner join itens_pedido c on b.id_pedido = c.id_pedido
inner join produtos d on d.id_produto = c.id_produto;

-- Liste todos os clientes e seus pedidos
select a.nome, b.id_pedido
from clientes a right join pedidos b
on a.id_cliente = b.id_cliente;

-- Liste todos os produtos e os itens de pedido
select a.nome_produto, b.quantidade
from produtos a right join itens_pedido b
on a.id_produto = b.id_produto;

-- Liste todos os clientes e todos os pedidos
select a.nome, b.id_pedido
from clientes a left join pedidos b
on a.id_cliente = b.id_cliente;

-- Liste: cliente, produto, quantidade e valor total
select a.nome, d.nome_produto, c.quantidade, d.preco, (c.quantidade * d.preco) as valor_total
from clientes a 
inner join pedidos b on a.id_cliente = b.id_cliente
inner join itens_pedido c on b.id_pedido = c.id_pedido
inner join produtos d on d.id_produto = c.id_produto;

-- Mostre o total gasto por cliente
select a.nome, (c.quantidade * d.preco) as valor_total
from clientes a 
inner join pedidos b on a.id_cliente = b.id_cliente
inner join itens_pedido c on b.id_pedido = c.id_pedido
inner join produtos d on d.id_produto = c.id_produto;

-- Mostre o mais vendido
select d.nome_produto, max(c.quantidade) as mais_vendido
from produtos d 
inner join itens_pedido c on c.id_produto = d.id_produto
inner join pedidos b on b.id_pedido = c.id_pedido
group by d.nome_produto limit 1;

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