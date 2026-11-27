set search_path to atividade_join;

select c.nome
from categoria c
left join produto p
    on c.id_categoria = p.id_categoria
where p.id_produto is null;

reset search_path;
