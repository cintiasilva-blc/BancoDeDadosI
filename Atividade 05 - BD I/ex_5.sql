/* 5h–n */
create schema if not exists norm5;
set search_path to norm5;

create table cliente (
    id_cliente bigint primary key,
    nome_cliente varchar(100) not null
);

create table telefone (
    id_cliente bigint references cliente (id_cliente),
    telefone varchar(20),
    primary key (id_cliente, telefone)
);

insert into cliente
values
    (1, 'Ana'),
    (2, 'Bruno'),
    (3, 'Carlos');

insert into telefone
values
    (1, '9999-1111'),
    (1, '9888-2222'),
    (2, '9777-3333'),
    (3, '9666-4444'),
    (3, '9555-5555'),
    (3, '9444-6666');

select *
from cliente;

select *
from telefone
where id_cliente = 1;

insert into telefone
values (2, '9111-2222');

delete from telefone where id_cliente = 3 and telefone = '9444-6666';

reset search_path;
