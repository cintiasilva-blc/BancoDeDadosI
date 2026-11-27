set search_path to atividade_agregacao;

create table categoria (
    id_categoria bigint generated always as identity primary key,
    nome varchar(50) not null unique
);

create table produto (
    id_produto bigint primary key,
    nome varchar(100) not null,
    preco numeric(10, 2) not null,
    estoque integer not null,
    id_categoria bigint not null references categoria (id_categoria)
);

insert into categoria (nome)
select distinct categoria
from produto_agregacao;

insert into categoria (nome)
values ('Limpeza');

insert into produto
select
    p.id_produto,
    p.nome,
    p.preco,
    p.estoque,
    c.id_categoria
from produto_agregacao p
inner join categoria c
    on p.categoria = c.nome;

reset search_path;
