## 2 — Anomalias
### a)

não é possível cadastrar um departamento vazio sem inventar um funcionário.

### b)

alterar o gerente exige atualizar todos os funcionários do departamento.

### c)

excluir o último funcionário pode eliminar as informações do departamento.

### d)

id_funcionario, nome_funcionario, salario e id_departamento (referência).

### e)

id_departamento, nome_departamento e gerente_departamento.

### f)

antes: FUNCIONARIO_DEPARTAMENTO(id_funcionario PK, nome_funcionario, salario, id_departamento, nome_departamento, gerente_departamento). Deporque: DEPARTAMENTO(id_departamento PK, nome_departamento, gerente_departamento); FUNCIONARIO(id_funcionario PK, nome_funcionario, salario, id_departamento FK).
