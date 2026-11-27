/* 9i–m */
create schema if not exists norm9;
set search_path to norm9;

create table curso (
    id_curso bigint primary key,
    nome_curso varchar(100) not null,
    coordenador varchar(100) not null
);

create table aluno (
    id_aluno bigint primary key,
    nome_aluno varchar(100) not null,
    id_curso bigint not null references curso (id_curso)
);

insert into curso
values
    (10, 'Sistemas de Informação', 'Carlos'),
    (20, 'Ciência da Computação', 'Fernanda'),
    (30, 'Engenharia de Software', 'Roberto');

insert into aluno
values
    (1, 'Ana', 10),
    (2, 'Bruno', 10),
    (3, 'Maria', 20),
    (4, 'Pedro', 30),
    (5, 'Julia', 20);

update curso
set coordenador = 'Marcos'
where id_curso = 10;

select *
from curso
where id_curso = 10;

reset search_path;
