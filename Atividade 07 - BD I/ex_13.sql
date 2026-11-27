set search_path to atividade_agregacao;

select categoria, count(*)
from produto_agregacao
where preco > 100
group by categoria;

reset search_path;
