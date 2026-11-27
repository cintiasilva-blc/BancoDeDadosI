select *
from produto
where preco > 500;

select *
from produto
where id_categoria = (
        select id_categoria
        from categoria
        where nome = 'Informática'
    );

select *
from produto
where nome = 'Notebook';
