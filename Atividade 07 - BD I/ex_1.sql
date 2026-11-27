set search_path to atividade_agregacao;

select count(*) as quantidade_produtos
from produto_agregacao;

reset search_path;
