set search_path to atividade_join;

select c.nome as categoria, p.nome as produto
from produto p
right join categoria c
    on p.id_categoria = c.id_categoria;

reset search_path;
