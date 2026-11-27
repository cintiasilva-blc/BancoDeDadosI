set search_path to atividade_agregacao;

select *
from produto_agregacao
where preco = (
        select min(preco)
        from produto_agregacao
    );

reset search_path;
