set search_path to atividade_join;

select c.nome, p.nome
from categoria c
inner join produto p
    on c.id_categoria = p.id_categoria;

select c.nome, p.nome
from categoria c
left join produto p
    on c.id_categoria = p.id_categoria;
-- INNER retorna 5 linhas; LEFT retorna 6, incluindo Limpeza com produto NULL.
reset search_path;
