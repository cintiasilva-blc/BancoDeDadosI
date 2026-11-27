set search_path to atividade_join;

select p.nome as produto, c.nome as categoria
from produto p
inner join categoria c
    on p.id_categoria = c.id_categoria;

reset search_path;
