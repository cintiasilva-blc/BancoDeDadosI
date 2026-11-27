set search_path to atividade_join;

select c.nome as categoria, p.nome as produto
from categoria c
left join produto p
    on c.id_categoria = p.id_categoria;

reset search_path;
