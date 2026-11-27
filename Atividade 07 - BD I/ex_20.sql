set search_path to atividade_agregacao;

select
    c.nome,
    count(p.id_produto) as quantidade,
    avg(p.preco) as media,
    coalesce(sum(p.preco * p.estoque), 0) as valor_estoque
from categoria c
left join produto p
    on c.id_categoria = p.id_categoria
group by c.id_categoria, c.nome;

reset search_path;
