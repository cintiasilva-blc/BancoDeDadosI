set search_path to atividade_agregacao;

select count(distinct categoria) as quantidade_categorias
from produto_agregacao;

reset search_path;
