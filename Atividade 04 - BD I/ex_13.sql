insert into produto (nome, preco, estoque, id_categoria)
values
    ('Caderno', 25, 30, (
        select id_categoria
        from categoria
        where nome = 'Escritório'
    )),
    ('Caneta', 5, 50, (
        select id_categoria
        from categoria
        where nome = 'Escritório'
    )),
    ('Cabo USB', 30, 15, (
        select id_categoria
        from categoria
        where nome = 'Acessórios'
    )),
    ('Console', 2500, 4, (
        select id_categoria
        from categoria
        where nome = 'Games'
    )),
    ('Televisor', 1800, 6, (
        select id_categoria
        from categoria
        where nome = 'Eletrônicos'
    ));
