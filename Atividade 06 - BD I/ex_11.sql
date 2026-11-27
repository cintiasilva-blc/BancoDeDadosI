set search_path to atividade_join;

select c.nome as categoria, p.nome as produto
from categoria c
cross join produto p;
-- São 20 linhas: cada uma das 4 categorias combina com cada um dos 5 produtos.
reset search_path;
