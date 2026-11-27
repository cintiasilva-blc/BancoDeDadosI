## 7 — 2FN
### a)

(id_pedido, id_produto).

### b)

(id_pedido, id_produto) → quantidade.

### c)

id_produto → nome_produto.

### d)

o nome é uma característica do produto, independentemente do pedido.

### e)

sim, os valores são atômicos.

### f)

não, existe dependência parcial de nome_produto.

### g–h)

antes: ITEM_PEDIDO(id_pedido PK, id_produto PK, nome_produto, quantidade). Deporque: PEDIDO(id_pedido PK); PRODUTO(id_produto PK, nome_produto); ITEM_PEDIDO(id_pedido PK/FK, id_produto PK/FK, quantidade).

### i–o)

está no arquivo .sql

### p)

a chave primária composta impede repetir a mesma combinação de pedido e produto.
