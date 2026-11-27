set search_path to atividade_join;

create table cliente (
    id_cliente bigint primary key,
    nome varchar(100) not null
);

create table pedido (
    id_pedido bigint primary key,
    data_pedido date not null,
    id_cliente bigint not null references cliente (id_cliente)
);

insert into cliente
values
    (1, 'Ana'),
    (2, 'Bruno'),
    (3, 'Maria');

insert into pedido
values
    (1, '2026-11-01', 1),
    (2, '2026-11-02', 2),
    (3, '2026-11-03', 1),
    (4, '2026-11-04', 2);

-- a
select p.*, c.nome
from pedido p
inner join cliente c
    on p.id_cliente = c.id_cliente;

-- b
select c.nome, p.id_pedido, p.data_pedido
from cliente c
left join pedido p
    on c.id_cliente = p.id_cliente;

-- c
select c.*
from cliente c
left join pedido p
    on c.id_cliente = p.id_cliente
where p.id_pedido is null;

-- d
select *
from pedido
order by data_pedido;

-- e
select *
from pedido
where id_cliente = 1;

reset search_path;
