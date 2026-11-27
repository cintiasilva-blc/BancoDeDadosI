set search_path to atividade_agregacao;

select categoria, count(*)
from produto_agregacao
group by categoria
having count(*) >= 3;

reset search_path;
