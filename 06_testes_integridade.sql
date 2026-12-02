-- 06_testes_integridade.sql | Executar cada teste SEPARADAMENTE (todos devem falhar)

-- TESTE 1: Violacao de UNIQUE (clientes_cpf_key)
INSERT INTO clientes (nome, cpf, telefone, endereco)
VALUES ('Cliente Duplicado Teste', '222.222.222-01', '(18) 99999-0000', 'Rua Teste, 10');

-- TESTE 2: Violacao de FOREIGN KEY (fk_material_obra — obra_id inexistente)
INSERT INTO materiais_obra (
    obra_id, descricao_item, quantidade, unidade_medida, valor_total,
    nome_fornecedor, comprado_por, data_compra, entregue
)
VALUES (9999, 'Cimento Teste FK', 10.00, 'saco', 380.00, 'Deposito Teste', 'Gerente', DATE '2026-09-15', FALSE);

-- TESTE 3: Violacao de NOT NULL (clientes.nome)
INSERT INTO clientes (nome, cpf, telefone, endereco)
VALUES (NULL, '222.222.222-99', '(18) 99999-9999', 'Rua Sem Nome, 99');

-- TESTE 4: Violacao de CHECK (chk_obra_status)
INSERT INTO obras (
    gerente_id, cliente_id, titulo, tipo_obra, endereco_obra, metragem_m2,
    prioridade, fase_atual, status, tempo_estimado_dias,
    valor_mao_de_obra_estimado, valor_materiais_estimado
)
VALUES (
    1, 1, 'Obra Status Invalido', 'Reforma', 'Rua Teste, 50', 40.00,
    'Alta', 'Alvenaria', 'StatusInvalido', 20, 5000.00, 4000.00
);
