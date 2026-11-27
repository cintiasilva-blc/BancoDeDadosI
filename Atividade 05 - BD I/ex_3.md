## 3 — Dependências funcionais
### a)

id_produto.

### b)

id_produto → nome_produto, preco, id_categoria; id_categoria → nome_categoria.

### c)

sim, indiretamente, porque id_produto determina id_categoria, que determina nome_categoria.

### d)

não, uma categoria pode temr vários produtos com nomes diferentes.

### e)

id_produto → id_categoria → nome_categoria.

### f)

sim, a dependência transitiva viola a 3FN. A categoria deve ficar em uma tabela própria.
