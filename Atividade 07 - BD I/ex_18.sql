set search_path to atividade_agregacao;

select c.nome, count(p.id_produto)
from categoria c
left join produto p
    on c.id_categoria = p.id_categoria
group by c.id_categoria, c.nome;

reset search_path;
