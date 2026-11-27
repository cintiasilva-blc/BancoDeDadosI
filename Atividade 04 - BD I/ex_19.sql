-- 19: com os anteriores, são 15 produtos e pelo menos 8 categorias (exercício 8).
insert into produto (nome, preco, estoque, id_categoria)
values
    ('Monitor', 1200, 8, (
        select id_categoria
        from categoria
        where nome = 'Informática'
    )),
    ('Impressora', 900, 4, (
        select id_categoria
        from categoria
        where nome = 'Escritório'
    )),
    ('Controle', 200, 10, (
        select id_categoria
        from categoria
        where nome = 'Games'
    )),
    ('Carregador', 70, 20, (
        select id_categoria
        from categoria
        where nome = 'Acessórios'
    ));

select *
from categoria;

select *
from produto;
