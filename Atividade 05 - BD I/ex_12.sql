/* 12d–h */
create schema if not exists norm12;
set search_path to norm12;

create table produto_original (
    id_produto bigint primary key,
    nome_produto varchar(100) not null,
    preco numeric(10, 2) not null,
    id_categoria bigint not null,
    nome_categoria varchar(100) not null
);

insert into produto_original
values
    (1, 'Notebook', 3500, 10, 'Informática'),
    (2, 'Mouse', 80, 10, 'Informática'),
    (3, 'Teclado', 150, 10, 'Informática'),
    (4, 'Monitor', 1200, 20, 'Eletrônicos'),
    (5, 'Webcam', 180, 20, 'Eletrônicos'),
    (6, 'Impressora', 900, 30, 'Escritório');

create table categoria_normalizada (
    id_categoria bigint primary key,
    nome_categoria varchar(100) not null
);

create table produto_normalizado (
    id_produto bigint primary key,
    nome_produto varchar(100) not null,
    preco numeric(10, 2) not null,
    id_categoria bigint not null references categoria_normalizada (id_categoria)
);

insert into categoria_normalizada
select distinct id_categoria, nome_categoria
from produto_original;

insert into produto_normalizado
select
    id_produto,
    nome_produto,
    preco,
    id_categoria
from produto_original;

select *
from categoria_normalizada;

select *
from produto_normalizado;
-- Se não retornar linhas, nenhum produto original foi perdido.
select
    id_produto,
    nome_produto,
    preco,
    id_categoria
from produto_original
except
select *
from produto_normalizado;

reset search_path;
