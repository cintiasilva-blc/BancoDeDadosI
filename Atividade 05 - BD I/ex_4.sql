create schema if not exists norm4;
set search_path to norm4;
-- 4f
create table aluno (
    id_aluno bigint primary key,
    cpf varchar(11) unique not null,
    nome varchar(100),
    email varchar(150)
);

reset search_path;
