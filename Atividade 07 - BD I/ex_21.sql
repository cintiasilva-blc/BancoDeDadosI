set search_path to atividade_agregacao;

-- 21: COUNT(*) conta inclusive a linha com NULL produzida pelo LEFT JOIN para uma categoria vazia. COUNT(p.id_produto) ignora NULL e retorna zero.
reset search_path;
