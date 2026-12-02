-- 02_alteracoes.sql | Executar uma unica vez apos 01_estrutura.sql

-- Adiciona observacoes de pagamento em registros_diarias
ALTER TABLE registros_diarias
    ADD COLUMN observacoes_pagamento VARCHAR(200);

-- Garante que data_fim_periodo >= data_inicio_periodo (RN07)
ALTER TABLE registros_diarias
    ADD CONSTRAINT chk_diaria_periodo_valido
    CHECK (data_fim_periodo >= data_inicio_periodo);

-- Amplia tamanho da coluna telefone em clientes
ALTER TABLE clientes
    ALTER COLUMN telefone TYPE VARCHAR(25);
