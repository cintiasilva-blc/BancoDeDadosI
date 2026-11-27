set search_path to atividade_agregacao;

select categoria, sum(preco * estoque)
from produto_agregacao
group by categoria
having sum(preco * estoque) > 10000;

reset search_path;
