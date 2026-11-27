set search_path to atividade_join;

select p.nome as produto, p.preco, c.nome as categoria
from produto p
inner join categoria c
    on p.id_categoria = c.id_categoria
where p.preco > 500;

reset search_path;
