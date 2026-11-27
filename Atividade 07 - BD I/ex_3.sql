set search_path to atividade_agregacao;

select sum(estoque) as unidades
from produto_agregacao;

reset search_path;
