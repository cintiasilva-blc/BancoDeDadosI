/* 7i–o */
create schema if not exists norm7;
set search_path to norm7;

create table pedido (
    id_pedido bigint primary key
);

create table produto (
    id_produto bigint primary key,
    nome_produto varchar(100) not null
);

create table item_pedido (
    id_pedido bigint references pedido (id_pedido),
    id_produto bigint references produto (id_produto),
    quantidade integer not null check (quantidade > 0),
    primary key (id_pedido, id_produto)
);

insert into pedido
values
    (1),
    (2),
    (3);

insert into produto
values
    (10, 'Mouse'),
    (20, 'Teclado');

insert into item_pedido
values
    (1, 10, 2),
    (1, 20, 1),
    (2, 10, 3),
    (3, 10, 1);


reset search_path;
