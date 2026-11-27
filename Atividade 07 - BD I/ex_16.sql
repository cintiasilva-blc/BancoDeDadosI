set search_path to atividade_agregacao;

select
    count(*) as total,
    count(*) filter (where preco > 1000) as caros,
    count(*) filter (where estoque < 10) as estoque_baixo
from produto_agregacao;

reset search_path;
