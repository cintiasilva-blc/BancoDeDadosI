## 6 — Grupos repetitivos
### a)

as disciplinas são representadas por colunas repetitivas.

### b)

é preciso consultar várias colunas e lidar com valores nulos; a quantidade de disciplinas fica limitada.

### c)

teria que alterar a estrutura e adicionar outras duas colunas.

### d)

antes: ALUNO(id_aluno PK, nome_aluno, disciplina_1, disciplina_2, disciplina_3). Deporque: ALUNO(id_aluno PK, nome_aluno); DISCIPLINA(id_disciplina PK, nome_disciplina); MATRICULA(id_aluno PK/FK, id_disciplina PK/FK).

### e)

n:M, representado pela tabela MATRICULA.

### f–i)

está no arquivo .sql
