create schema if not exists atividade_agregacao;
set search_path to atividade_agregacao;

create table produto_agregacao (
    id_produto bigint generated always as identity primary key,
    nome varchar(100) not null,
    categoria varchar(50) not null,
    preco numeric(10, 2) not null check (preco >= 0),
    estoque integer not null default 0 check (estoque >= 0)
);

insert into produto_agregacao (nome, categoria, preco, estoque)
values
    ('Notebook', 'Informática', 3500, 5),
    ('Mouse', 'Informática', 80, 20),
    ('Teclado', 'Informática', 150, 15),
    ('Monitor', 'Informática', 1200, 8),
    ('Cadeira', 'Móveis', 600, 10),
    ('Mesa', 'Móveis', 900, 4),
    ('Armário', 'Móveis', 1500, 3),
    ('Caneta', 'Papelaria', 5, 100),
    ('Caderno', 'Papelaria', 25, 50),
    ('Borracha', 'Papelaria', 3, 80);

reset search_path;
