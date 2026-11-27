/* 13o–y */
create schema if not exists norm13;
set search_path to norm13;

create table cliente (
    id_cliente bigint primary key,
    nome_cliente varchar(100) not null,
    telefone_cliente varchar(20) not null
);

create table produto (
    id_produto bigint primary key,
    nome_produto varchar(100) not null,
    preco_atual_produto numeric(10, 2) not null check (preco_atual_produto >= 0)
);

create table pedido (
    id_pedido bigint primary key,
    data_pedido date not null,
    id_cliente bigint not null references cliente (id_cliente)
);

create table item_pedido (
    id_pedido bigint references pedido (id_pedido),
    id_produto bigint references produto (id_produto),
    quantidade integer not null check (quantidade > 0),
    preco_unitario_venda numeric(10, 2) not null check (preco_unitario_venda >= 0),
    primary key (id_pedido, id_produto)
);

insert into cliente
values
    (1, 'Ana', '9999-1111'),
    (2, 'Bruno', '9888-2222'),
    (3, 'Maria', '9777-3333');

insert into produto
values
    (1, 'Notebook', 3500),
    (2, 'Mouse', 80),
    (3, 'Teclado', 150),
    (4, 'Monitor', 1200),
    (5, 'Webcam', 180);

insert into pedido
values
    (1, '2026-11-01', 1),
    (2, '2026-11-02', 2),
    (3, '2026-11-03', 1),
    (4, '2026-11-04', 3);

insert into item_pedido
values
    (1, 1, 1, 3500),
    (1, 2, 2, 80),
    (2, 3, 1, 150),
    (2, 4, 1, 1200),
    (3, 1, 1, 3400),
    (3, 5, 2, 180),
    (4, 2, 1, 80),
    (4, 3, 2, 150);

select *
from pedido;

select *
from item_pedido
where id_pedido = 1;

update cliente
set telefone_cliente = '9666-4444'
where id_cliente = 1;

update produto
set preco_atual_produto = 3600
where id_produto = 1;

select *
from produto
where id_produto = 1;

select *
from item_pedido
where id_produto = 1;

reset search_path;
