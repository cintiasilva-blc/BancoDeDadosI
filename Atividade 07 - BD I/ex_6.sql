set search_path to atividade_agregacao;

select min(preco) as menor_preco, max(preco) as maior_preco
from produto_agregacao;

reset search_path;
