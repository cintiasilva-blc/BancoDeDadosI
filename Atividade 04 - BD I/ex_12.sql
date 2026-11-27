insert into produto (nome, preco, id_categoria, descricao)
values ('Mouse sem fio', 89.90, (
        select id_categoria
        from categoria
        where nome = 'Informática'
    ), 'Mouse óptico sem fio');

select *
from produto;
-- Estoque recebe 0 por causa do DEFAULT.
