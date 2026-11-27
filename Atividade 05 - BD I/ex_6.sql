/* 6f–i */
create schema if not exists norm6;
set search_path to norm6;

create table aluno (
    id_aluno bigint primary key,
    nome_aluno varchar(100) not null
);

create table disciplina (
    id_disciplina bigint primary key,
    nome_disciplina varchar(100) not null
);

create table matricula (
    id_aluno bigint references aluno (id_aluno),
    id_disciplina bigint references disciplina (id_disciplina),
    primary key (id_aluno, id_disciplina)
);

insert into aluno
values
    (1, 'Ana'),
    (2, 'Bruno'),
    (3, 'Maria');

insert into disciplina
values
    (1, 'Banco de Dados'),
    (2, 'Algoritmos'),
    (3, 'Engenharia de Software'),
    (4, 'Redes');

insert into matricula
values
    (1, 1),
    (1, 2),
    (1, 3),
    (2, 1),
    (2, 4),
    (3, 2);

select *
from matricula
where id_aluno = 1;

reset search_path;
