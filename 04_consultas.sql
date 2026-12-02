-- 04_consultas.sql | 12 consultas DQL executadas sobre a carga inicial (03_dados.sql)

-- Q01: Operarios com diaria >= R$ 220,00
SELECT id_operario, nome, funcao, especialidade, valor_diaria
FROM operarios
WHERE valor_diaria >= 220.00
ORDER BY valor_diaria DESC;

-- Q02: Obras de prioridade Alta em andamento ou em fase de orcamento
SELECT id_obra, titulo, tipo_obra, prioridade, status, metragem_m2
FROM obras
WHERE (prioridade = 'Alta' AND status = 'EmAndamento')
   OR status = 'Orcamento';

-- Q03: Materiais contendo "cimento" ou "areia" (ILIKE)
SELECT id_material_obra, obra_id, descricao_item, quantidade, unidade_medida, valor_total, nome_fornecedor
FROM materiais_obra
WHERE descricao_item ILIKE '%cimento%'
   OR descricao_item ILIKE '%areia%';

-- Q04: Diarias pendentes entre R$ 600,00 e R$ 2.500,00 (IN, BETWEEN, IS NULL)
SELECT id_registro_diaria, obra_id, operario_id, periodicidade, dias_trabalhados, valor_total, pago
FROM registros_diarias
WHERE periodicidade IN ('Semanal', 'Quinzenal')
  AND valor_total BETWEEN 600.00 AND 2500.00
  AND data_pagamento IS NULL;

-- Q05: Top 3 obras com maior metragem (ORDER BY + LIMIT)
SELECT id_obra, titulo, tipo_obra, metragem_m2, status, custo_total_real
FROM obras
ORDER BY metragem_m2 DESC
LIMIT 3;

-- Q06: Obras e respectivos clientes contratantes (INNER JOIN 2 tabelas)
SELECT o.id_obra, o.titulo, o.status, o.fase_atual,
       c.nome AS nome_cliente, c.telefone AS telefone_cliente
FROM obras o
INNER JOIN clientes c ON c.id_cliente = o.cliente_id
ORDER BY o.id_obra;

-- Q07: Diarias pendentes com obra, cliente e operario (INNER JOIN 4 tabelas)
SELECT rd.id_registro_diaria, o.titulo AS obra, c.nome AS cliente,
       op.nome AS operario, op.funcao, op.chave_pix,
       rd.periodicidade, rd.dias_trabalhados, rd.valor_total
FROM registros_diarias rd
INNER JOIN obras     o  ON o.id_obra      = rd.obra_id
INNER JOIN clientes  c  ON c.id_cliente   = o.cliente_id
INNER JOIN operarios op ON op.id_operario = rd.operario_id
WHERE rd.pago = FALSE
ORDER BY rd.valor_total DESC;

-- Q08: Todos os clientes, destacando os que nao possuem obras (LEFT JOIN)
SELECT c.id_cliente, c.nome AS cliente, c.telefone,
       o.id_obra, o.titulo AS obra, o.status
FROM clientes c
LEFT JOIN obras o ON o.cliente_id = c.id_cliente
ORDER BY o.id_obra NULLS FIRST, c.nome;

-- Q09: Total de diarias pagas e pendentes por obra (GROUP BY + COUNT/SUM)
SELECT o.id_obra, o.titulo,
       COUNT(rd.id_registro_diaria) AS qtd_lancamentos,
       SUM(rd.dias_trabalhados)     AS total_dias,
       SUM(CASE WHEN rd.pago = TRUE  THEN rd.valor_total ELSE 0 END) AS total_pago,
       SUM(CASE WHEN rd.pago = FALSE THEN rd.valor_total ELSE 0 END) AS total_pendente
FROM obras o
INNER JOIN registros_diarias rd ON rd.obra_id = o.id_obra
GROUP BY o.id_obra, o.titulo
ORDER BY total_pendente DESC;

-- Q10: Historico de obras concluidas por tipo para estimativa de orcamento (AVG/MIN/MAX)
SELECT tipo_obra,
       COUNT(*)                                      AS qtd_obras_concluidas,
       ROUND(AVG(tempo_real_dias), 1)                AS media_dias_reais,
       ROUND(AVG(custo_total_real), 2)               AS custo_medio_real,
       ROUND(AVG(custo_total_real / metragem_m2), 2) AS custo_medio_por_m2,
       MIN(custo_total_real)                         AS menor_custo,
       MAX(custo_total_real)                         AS maior_custo
FROM obras
WHERE status = 'Concluida'
GROUP BY tipo_obra
ORDER BY custo_medio_por_m2 DESC;

-- Q11: Fornecedores com mais de R$ 1.000,00 em compras (GROUP BY + HAVING)
SELECT nome_fornecedor, COUNT(*) AS qtd_compras, SUM(valor_total) AS total_comprado
FROM materiais_obra
GROUP BY nome_fornecedor
HAVING SUM(valor_total) > 1000.00
ORDER BY total_comprado DESC;

-- Q12: Obras com custo real acima da media geral (Subconsulta)
SELECT id_obra, titulo, tipo_obra, status, custo_total_real,
       (SELECT ROUND(AVG(custo_total_real), 2) FROM obras WHERE custo_total_real > 0) AS media_geral_custo
FROM obras
WHERE custo_total_real > (SELECT AVG(custo_total_real) FROM obras WHERE custo_total_real > 0)
ORDER BY custo_total_real DESC;
