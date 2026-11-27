set search_path to atividade_agregacao;

select c.nome
from categoria c
left join produto p
    on c.id_categoria = p.id_categoria
group by c.id_categoria, c.nome
having count(p.id_produto) = 0;

reset search_path;
