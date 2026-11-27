set search_path to atividade_agregacao;

select categoria, string_agg(nome, ', ' order by nome)
from produto_agregacao
group by categoria;

reset search_path;
