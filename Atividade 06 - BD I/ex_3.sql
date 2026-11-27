set search_path to atividade_join;

select p.*
from produto p
inner join categoria c
    on p.id_categoria = c.id_categoria
where c.nome = 'Informática';

reset search_path;
