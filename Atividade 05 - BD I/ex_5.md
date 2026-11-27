## 5 — 1FN
### a)

a coluna telefones contém uma lista de valores que precisam ser manipulados individualmente.

### b)

telefones.

### c)

separar os clientes de seus telefones.

### d)

id_cliente em CLIENTE e (id_cliente, telefone) em TELEFONE.

### e)

TELEFONE.id_cliente referencia CLIENTE.

### f)

1:N, um cliente pode ter vários telefones.

### g)

antes: CLIENTE(id_cliente PK, nome_cliente, telefones). Deporque: CLIENTE(id_cliente PK, nome_cliente); TELEFONE(id_cliente PK/FK, telefone PK).

### h–n)

está no arquivo .sql
