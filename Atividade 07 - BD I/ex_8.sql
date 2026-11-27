set search_path to atividade_agregacao;

select categoria, count(*)
from produto_agregacao
group by categoria;

reset search_path;
