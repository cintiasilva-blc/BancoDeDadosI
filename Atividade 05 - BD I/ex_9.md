## 9 — 3FN
### a)

id_aluno.

### b)

id_aluno → nome_aluno, id_curso; id_curso → nome_curso, coordenador.

### c)

id_aluno → id_curso → nome_curso, coordenador.

### d)

a chave é simples e não há dependências parciais.

### e)

nome e coordenador dependem de um atributo que não é chave candidata.

### f–h)

antes: ALUNO_CURSO(id_aluno PK, nome_aluno, id_curso, nome_curso, coordenador). Deporque: CURSO(id_curso PK, nome_curso, coordenador); ALUNO(id_aluno PK, nome_aluno, id_curso FK).

### i–m)

está no arquivo .sql

### n)

o coordenador está armazenado apenas na tabela CURSO; os alunos continuam associados pelo identificador.
