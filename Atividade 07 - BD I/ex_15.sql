set search_path to atividade_agregacao;

select categoria, avg(preco)
from produto_agregacao
group by categoria
having avg(preco) > 500;

reset search_path;
