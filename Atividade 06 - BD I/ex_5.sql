set search_path to atividade_join;

select p.nome, c.nome as categoria
from produto p
inner join categoria c
    on p.id_categoria = c.id_categoria
where c.nome in ('Informática', 'Móveis')
order by p.nome;

reset search_path;
