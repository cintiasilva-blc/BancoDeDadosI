set search_path to atividade_agregacao;

create table cliente (
    id_cliente bigint primary key,
    nome varchar(100) not null
);

create table pedido (
    id_pedido bigint primary key,
    id_cliente bigint not null references cliente (id_cliente),
    data_pedido date not null
);

create table item_pedido (
    id_pedido bigint references pedido (id_pedido),
    id_produto bigint references produto (id_produto),
    quantidade integer not null check (quantidade > 0),
    preco_unitario numeric(10, 2) not null check (preco_unitario >= 0),
    primary key (id_pedido, id_produto)
);

insert into cliente
values
    (1, 'Ana'),
    (2, 'Bruno'),
    (3, 'Maria');

insert into pedido
values
    (1, 1, '2026-11-01'),
    (2, 1, '2026-11-02'),
    (3, 2, '2026-11-03');

insert into item_pedido
values
    (1, 1, 1, 3500),
    (1, 2, 2, 80),
    (2, 2, 3, 80),
    (3, 3, 5, 150);

-- a
select c.nome, count(p.id_pedido)
from cliente c
left join pedido p
    on c.id_cliente = p.id_cliente
group by c.id_cliente, c.nome;

-- b
select p.id_pedido, coalesce(sum(i.quantidade * i.preco_unitario), 0) as total
from pedido p
left join item_pedido i
    on p.id_pedido = i.id_pedido
group by p.id_pedido;

-- c
select c.nome, coalesce(sum(i.quantidade * i.preco_unitario), 0) as total
from cliente c
left join pedido p
    on c.id_cliente = p.id_cliente
left join item_pedido i
    on p.id_pedido = i.id_pedido
group by c.id_cliente, c.nome;

-- d: total gasto dividido pelo número de pedidos, não pelo número de itens.
select
    c.nome,
    coalesce(sum(i.quantidade * i.preco_unitario), 0) / nullif(count(distinct p.id_pedido), 0) as ticket_medio
from cliente c
left join pedido p
    on c.id_cliente = p.id_cliente
left join item_pedido i
    on p.id_pedido = i.id_pedido
group by c.id_cliente, c.nome;

-- e
select c.nome, sum(i.quantidade * i.preco_unitario) as total
from cliente c
inner join pedido p
    on c.id_cliente = p.id_cliente
inner join item_pedido i
    on p.id_pedido = i.id_pedido
group by c.id_cliente, c.nome
having sum(i.quantidade * i.preco_unitario) > 1000;

-- f
select p.nome, sum(i.quantidade) as total
from produto p
inner join item_pedido i
    on p.id_produto = i.id_produto
group by p.id_produto, p.nome
having sum(i.quantidade) >= all(
        select sum(quantidade)
        from item_pedido
        group by id_produto
    );

reset search_path;
