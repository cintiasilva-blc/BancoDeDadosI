/* 10h–o */
create schema if not exists norm10;
set search_path to norm10;

create table departamento (
    id_departamento bigint primary key,
    nome_departamento varchar(100) not null,
    gerente_departamento varchar(100) not null
);

create table funcionario (
    id_funcionario bigint primary key,
    nome_funcionario varchar(100) not null,
    salario numeric(10, 2) not null check (salario >= 0),
    id_departamento bigint not null references departamento (id_departamento)
);

insert into departamento
values
    (10, 'TI', 'Carlos'),
    (20, 'Financeiro', 'Fernanda');

insert into funcionario
values
    (1, 'Ana', 3500, 10),
    (2, 'Bruno', 4200, 10),
    (3, 'Maria', 3100, 20),
    (4, 'Pedro', 3900, 10),
    (5, 'Julia', 3700, 20);

update funcionario
set salario = salario * 1.10
where id_departamento = 10;

update departamento
set gerente_departamento = 'Marcos'
where id_departamento = 20;

select *
from departamento;

select *
from funcionario
where id_departamento = 10;


reset search_path;
