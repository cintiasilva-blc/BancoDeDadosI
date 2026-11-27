create schema if not exists atividade_join;
set search_path to atividade_join;

create table categoria (
    id_categoria bigint generated always as identity primary key,
    nome varchar(100) not null
);

create table produto (
    id_produto bigint generated always as identity primary key,
    nome varchar(100) not null,
    preco numeric(10, 2) not null check (preco >= 0),
    id_categoria bigint not null references categoria (id_categoria)
);

insert into categoria (nome)
values
    ('Informática'),
    ('Móveis'),
    ('Papelaria'),
    ('Limpeza');

insert into produto (nome, preco, id_categoria)
values
    ('Notebook', 3500, 1),
    ('Mouse', 80, 1),
    ('Mesa', 900, 2),
    ('Cadeira', 600, 2),
    ('Caneta', 5, 3);

reset search_path;
