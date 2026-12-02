-- 05_manipulacao.sql | 3 UPDATE e 3 DELETE com WHERE e conferencia antes/depois

-- UPDATE 1: Individual por PK (confirmar entrega de material)
SELECT id_material_obra, descricao_item, entregue FROM materiais_obra WHERE id_material_obra = 4;

UPDATE materiais_obra
SET entregue = TRUE
WHERE id_material_obra = 4;

SELECT id_material_obra, descricao_item, entregue FROM materiais_obra WHERE id_material_obra = 4;

-- UPDATE 2: Em lote por condicao (reajuste de 10% nos serventes do gerente 1)
SELECT id_operario, nome, funcao, valor_diaria FROM operarios WHERE funcao = 'Servente' AND gerente_id = 1;

UPDATE operarios
SET valor_diaria = ROUND(valor_diaria * 1.10, 2)
WHERE funcao = 'Servente' AND gerente_id = 1;

SELECT id_operario, nome, funcao, valor_diaria FROM operarios WHERE funcao = 'Servente' AND gerente_id = 1;

-- UPDATE 3: Com calculo (recalcular valor_total e registrar pagamento da diaria 3)
SELECT id_registro_diaria, dias_trabalhados, valor_diaria_aplicado, valor_total, pago, data_pagamento
FROM registros_diarias WHERE id_registro_diaria = 3;

UPDATE registros_diarias
SET dias_trabalhados      = 5,
    valor_total           = 5 * valor_diaria_aplicado,
    pago                  = TRUE,
    data_pagamento        = DATE '2026-09-12',
    observacoes_pagamento = 'Pago via Pix apos ajuste de 5 dias'
WHERE id_registro_diaria = 3;

SELECT id_registro_diaria, dias_trabalhados, valor_diaria_aplicado, valor_total, pago, data_pagamento, observacoes_pagamento
FROM registros_diarias WHERE id_registro_diaria = 3;

-- DELETE 1: Individual por PK (operario sem diarias vinculadas)
SELECT id_operario, nome, funcao FROM operarios WHERE id_operario = 7;

DELETE FROM operarios WHERE id_operario = 7;

SELECT id_operario, nome, funcao FROM operarios WHERE id_operario = 7;

-- DELETE 2: Por condicao composta
SELECT id_material_obra, obra_id, descricao_item, comprado_por, valor_total
FROM materiais_obra WHERE obra_id = 1 AND comprado_por = 'Operario' AND valor_total < 300.00;

DELETE FROM materiais_obra
WHERE obra_id = 1 AND comprado_por = 'Operario' AND valor_total < 300.00;

SELECT id_material_obra, obra_id, descricao_item, comprado_por, valor_total
FROM materiais_obra WHERE obra_id = 1 AND comprado_por = 'Operario' AND valor_total < 300.00;

-- DELETE 3: Demonstracao de ON DELETE CASCADE (obra cancelada remove materiais vinculados)
SELECT id_obra, titulo, status FROM obras WHERE id_obra = 6;
SELECT id_material_obra, obra_id, descricao_item FROM materiais_obra WHERE obra_id = 6;

DELETE FROM obras WHERE id_obra = 6 AND status = 'Cancelada';

SELECT id_obra, titulo, status FROM obras WHERE id_obra = 6;
SELECT id_material_obra, obra_id, descricao_item FROM materiais_obra WHERE obra_id = 6;
