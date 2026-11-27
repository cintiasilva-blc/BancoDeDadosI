select *
from categoria;

insert into produto (nome, preco, estoque, id_categoria, descricao)
values ('Notebook', 3500, 5, (
        select id_categoria
        from categoria
        where nome = 'Informática'
    ), 'Notebook para uso profissional');
