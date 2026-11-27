set search_path to atividade_agregacao;

select avg(preco) as media_preco
from produto_agregacao;

reset search_path;
