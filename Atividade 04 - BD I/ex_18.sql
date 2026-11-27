-- 18 A: CHECK do preço; B: NOT NULL do nome; C: CHECK do estoque; D: FK da categoria.
insert into produto (nome, preco, estoque, id_categoria)
values ('Teclado', 150, 10, (
        select id_categoria
        from categoria
        where nome = 'Informática'
    ));

insert into produto (nome, preco, estoque, id_categoria)
values ('SSD', 250, 5, (
        select id_categoria
        from categoria
        where nome = 'Informática'
    ));

insert into produto (nome, preco, estoque, id_categoria)
values ('Webcam', 300, 2, (
        select id_categoria
        from categoria
        where nome = 'Informática'
    ));

insert into produto (nome, preco, estoque, id_categoria)
values ('Headset', 450, 5, (
        select id_categoria
        from categoria
        where nome = 'Games'
    ));
