/* 11a–k */
create schema if not exists norm11;
set search_path to norm11;

create table produto_categoria (
    id_produto bigint primary key,
    nome_produto varchar(100) not null,
    preco numeric(10, 2) not null,
    id_categoria bigint not null,
    nome_categoria varchar(100) not null
);

insert into produto_categoria
values
    (1, 'Notebook', 3500, 10, 'Informática'),
    (2, 'Mouse', 80, 10, 'Informática'),
    (3, 'Teclado', 150, 10, 'Informática'),
    (4, 'Monitor', 1200, 20, 'Eletrônicos'),
    (5, 'Webcam', 180, 20, 'Eletrônicos');

select *
from produto_categoria;

update produto_categoria
set nome_categoria = 'Computação'
where id_produto = 1;

select *
from produto_categoria;

create table categoria (
    id_categoria bigint primary key,
    nome_categoria varchar(100) not null
);

create table produto (
    id_produto bigint primary key,
    nome_produto varchar(100) not null,
    preco numeric(10, 2) not null,
    id_categoria bigint not null references categoria (id_categoria)
);

insert into categoria
values
    (10, 'Informática'),
    (20, 'Eletrônicos');

insert into produto
values
    (1, 'Notebook', 3500, 10),
    (2, 'Mouse', 80, 10),
    (3, 'Teclado', 150, 10),
    (4, 'Monitor', 1200, 20),
    (5, 'Webcam', 180, 20);

update categoria
set nome_categoria = 'Computação'
where id_categoria = 10;

select *
from categoria;

reset search_path;
