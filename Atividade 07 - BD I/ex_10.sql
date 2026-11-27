set search_path to atividade_agregacao;

select
    categoria,
    avg(preco),
    min(preco),
    max(preco)
from produto_agregacao
group by categoria;

reset search_path;
