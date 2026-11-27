## 1 — Redundâncias
### a)

o identificador, nome e coordenador do curso são repetidos entre alunos do mesmo curso.

### b)

isso aumenta a redundância e pode gerar dados inconsistentes.

### c)

teria que alterar todos os registros daquele curso; se algum ficar de fora, haverá coordenadores diferentes para o mesmo curso.

### d)

as informações do curso também seriam perdidas.

### e)

não, porque seria necessário criar um registro de aluno para cadastrar o curso.

### f)

ALUNO e CURSO. Antes: ALUNO_CURSO(id_aluno PK, nome_aluno, id_curso, nome_curso, coordenador). Deporque: CURSO(id_curso PK, nome_curso, coordenador); ALUNO(id_aluno PK, nome_aluno, id_curso FK).
