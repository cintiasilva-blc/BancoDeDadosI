set search_path to atividade_agregacao;

select sum(preco * estoque) as valor_estoque
from produto_agregacao;

reset search_path;
