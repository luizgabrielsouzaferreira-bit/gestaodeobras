-- 03_dados.sql | Carga inicial com dados ficticios (estado de referencia)

INSERT INTO gerentes (nome, cpf, telefone, email, senha_hash, registro_profissional, anos_experiencia) VALUES
('Jose Carlos Ferreira',    '111.111.111-01', '(18) 99100-0001', 'jose.ferreira@obrasexemplo.com',    'hash_sha256_demo_01', 'MEI-18001', 22),
('Marcos Antonio Silva',    '111.111.111-02', '(18) 99100-0002', 'marcos.silva@obrasexemplo.com',     'hash_sha256_demo_02', 'MEI-18002', 15),
('Roberto Oliveira Lima',   '111.111.111-03', '(18) 99100-0003', 'roberto.lima@obrasexemplo.com',     'hash_sha256_demo_03', NULL,        11),
('Valdir Souza Santos',     '111.111.111-04', '(18) 99100-0004', 'valdir.santos@obrasexemplo.com',    'hash_sha256_demo_04', 'CFT-44210', 18),
('Claudio Henrique Costa',  '111.111.111-05', '(18) 99100-0005', 'claudio.costa@obrasexemplo.com',    'hash_sha256_demo_05', NULL,         8);

-- Cliente 6 sem obras vinculadas (para demonstracao de LEFT JOIN na Q08)
INSERT INTO clientes (nome, cpf, telefone, endereco, observacoes) VALUES
('Ana Paula Mendes',        '222.222.222-01', '(18) 99200-0001', 'Rua das Flores, 120 - Centro, Birigui/SP',        'Prefere receber orcamento detalhado por WhatsApp'),
('Fernando Augusto Rocha',  '222.222.222-02', '(18) 99200-0002', 'Av. Saudade, 455 - Jd. Europa, Birigui/SP',       'Compra parte dos acabamentos diretamente'),
('Luciana Ribeiro Alves',   '222.222.222-03', '(18) 99200-0003', 'Rua Brasil, 890 - Vila Silvares, Birigui/SP',     'Obra comercial; exige prazo rigoroso'),
('Paulo Sergio Nogueira',   '222.222.222-04', '(18) 99200-0004', 'Rua Sao Paulo, 310 - Jd. Stabile, Birigui/SP',    'Pagamento quinzenal toda sexta-feira'),
('Mariana Teixeira Gomes',  '222.222.222-05', '(18) 99200-0005', 'Av. Euclides Miragaia, 72 - Centro, Birigui/SP',  NULL),
('Eduardo Martins Prado',   '222.222.222-06', '(18) 99200-0006', 'Rua Tupi, 505 - Jd. Planalto, Birigui/SP',        'Cadastro recente; ainda avaliando terreno');

INSERT INTO operarios (gerente_id, nome, cpf, telefone, funcao, especialidade, valor_diaria, chave_pix, disponivel, fixo) VALUES
(1, 'Joao Pedro Almeida',    '333.333.333-01', '(18) 99300-0001', 'Pedreiro',     'Alvenaria e Reboco',  220.00, 'joao.almeida@pixexemplo.com',   TRUE,  TRUE),
(1, 'Lucas Gabriel Barbosa', '333.333.333-02', '(18) 99300-0002', 'Servente',     'Apoio Geral',         130.00, '(18) 99300-0002',               TRUE,  TRUE),
(1, 'Rafael Nunes Pereira',  '333.333.333-03', '(18) 99300-0003', 'Pedreiro',     'Porcelanato e Piso',  250.00, '333.333.333-03',                TRUE,  FALSE),
(1, 'Diego Cardoso Vieira',  '333.333.333-04', '(18) 99300-0004', 'Servente',     'Concretagem',         135.00, '(18) 99300-0004',               FALSE, FALSE),
(2, 'Tiago Moreira Duarte',  '333.333.333-05', '(18) 99300-0005', 'Eletricista',  'Instalacao Predial',  240.00, 'tiago.eletrica@pixexemplo.com', TRUE,  TRUE),
(2, 'Andre Luiz Santana',    '333.333.333-06', '(18) 99300-0006', 'Encanador',    'Hidraulica',          230.00, NULL,                            TRUE,  FALSE),
(3, 'Bruno Cesar Farias',    '333.333.333-07', '(18) 99300-0007', 'Pintor',       'Textura e Grafiato',  200.00, '(18) 99300-0007',               TRUE,  FALSE);

INSERT INTO obras (
    gerente_id, cliente_id, titulo, tipo_obra, endereco_obra, metragem_m2,
    exigencias_cliente, prioridade, fase_atual, pendencias, status,
    tempo_estimado_dias, tempo_real_dias, data_inicio, data_fim_real,
    valor_mao_de_obra_estimado, valor_materiais_estimado, orcamento_aprovado,
    fornecedor_principal, valor_repassado_cliente, custo_total_real
) VALUES
(1, 1, 'Reforma Cozinha e Area Gourmet', 'Reforma',    'Rua das Flores, 120 - Birigui/SP',       45.00,
 'Bancada em granito e piso porcelanato', 'Alta',  'Acabamento', 'Aguardando entrega de rejunte', 'EmAndamento',
 30, NULL, '2026-09-01', NULL, 8500.00, 6200.00, TRUE, 'Deposito Central Birigui', 9000.00, 7450.00),
(1, 2, 'Construcao Muro de Divisa 40m',  'Muro',       'Av. Saudade, 455 - Birigui/SP',          80.00,
 'Alicerce reforçado com brocas de 2m',   'Media', 'Finalizada', NULL, 'Concluida',
 20, 18, '2026-06-10', '2026-06-28', 6000.00, 5400.00, TRUE, 'Casa do Construtor', 11200.00, 10850.00),
(1, 3, 'Ampliacao Salao Comercial',      'Construcao', 'Rua Brasil, 890 - Birigui/SP',          120.00,
 'Pe-direito duplo e banheiro PCD',       'Alta',  'Alvenaria',  'Definir modelo do vitrô', 'EmAndamento',
 60, NULL, '2026-08-15', NULL, 22000.00, 18500.00, TRUE, 'Deposito Central Birigui', 20000.00, 16900.00),
(2, 4, 'Reforma Banheiro Social',        'Reforma',    'Rua Sao Paulo, 310 - Birigui/SP',        18.00,
 'Troca completa de tubulacao antiga',    'Media', 'Finalizada', NULL, 'Concluida',
 12, 14, '2026-05-04', '2026-05-18', 3500.00, 2800.00, TRUE, 'Hidraulica Noroeste', 6500.00, 6120.00),
(2, 5, 'Construcao Edicula Fundos',      'Construcao', 'Av. Euclides Miragaia, 72 - Birigui/SP', 55.00,
 'Churrasqueira e lavabo simples',        'Baixa', 'Orcamento',  'Aguardando aprovacao do cliente', 'Orcamento',
 40, NULL, NULL, NULL, 12000.00, 9500.00, FALSE, NULL, 0.00, 0.00),
(1, 2, 'Troca de Telhado Garagem',       'Reforma',    'Av. Saudade, 455 - Birigui/SP',          32.00,
 'Telha sanduiche branca',                'Baixa', 'Cancelada',  'Cliente adiou para proximo ano', 'Cancelada',
 10, NULL, NULL, NULL, 2800.00, 3100.00, FALSE, 'Madeireira Sao Jose', 0.00, 0.00);

INSERT INTO registros_diarias (
    obra_id, operario_id, data_inicio_periodo, data_fim_periodo,
    dias_trabalhados, valor_diaria_aplicado, periodicidade, valor_total,
    pago, data_pagamento, observacoes_pagamento
) VALUES
(1, 1, '2026-09-01', '2026-09-05', 5, 220.00, 'Semanal',   1100.00, TRUE,  '2026-09-05', 'Pago via Pix na sexta'),
(1, 2, '2026-09-01', '2026-09-05', 5, 130.00, 'Semanal',    650.00, TRUE,  '2026-09-05', 'Pago via Pix na sexta'),
(1, 3, '2026-09-08', '2026-09-12', 4, 250.00, 'Semanal',   1000.00, FALSE, NULL,         'Aguardando repasse do cliente'),
(1, 2, '2026-09-08', '2026-09-12', 5, 130.00, 'Semanal',    650.00, FALSE, NULL,         NULL),
(2, 1, '2026-06-10', '2026-06-20', 10, 220.00,'Quinzenal', 2200.00, TRUE,  '2026-06-20', 'Fechamento quinzena 1'),
(2, 4, '2026-06-10', '2026-06-20', 10, 135.00,'Quinzenal', 1350.00, TRUE,  '2026-06-20', 'Fechamento quinzena 1'),
(2, 1, '2026-06-22', '2026-06-28', 6, 220.00, 'Semanal',   1320.00, TRUE,  '2026-06-28', 'Fechamento final do muro'),
(3, 1, '2026-08-17', '2026-08-28', 10, 220.00,'Quinzenal', 2200.00, TRUE,  '2026-08-28', 'Pix confirmado'),
(3, 2, '2026-08-17', '2026-08-28', 10, 130.00,'Quinzenal', 1300.00, TRUE,  '2026-08-28', 'Pix confirmado'),
(3, 3, '2026-09-01', '2026-09-11', 8, 250.00, 'Quinzenal', 2000.00, FALSE, NULL,         'Fechamento previsto dia 15'),
(4, 5, '2026-05-04', '2026-05-08', 4, 240.00, 'Semanal',    960.00, TRUE,  '2026-05-08', 'Parte eletrica concluida'),
(4, 6, '2026-05-11', '2026-05-15', 5, 230.00, 'Semanal',   1150.00, TRUE,  '2026-05-15', 'Pago em dinheiro');

INSERT INTO materiais_obra (
    obra_id, descricao_item, quantidade, unidade_medida, valor_total,
    nome_fornecedor, contato_fornecedor, comprado_por, data_compra, entregue
) VALUES
(1, 'Cimento CP-II 50kg',            25.00, 'saco',    925.00,  'Deposito Central Birigui', '(18) 3642-1001', 'Gerente',  '2026-09-01', TRUE),
(1, 'Porcelanato Acetinado 80x80',   48.00, 'm2',     2880.00,  'Casa dos Pisos',           '(18) 3642-2002', 'Cliente',  '2026-09-03', TRUE),
(1, 'Argamassa AC-III 20kg',         15.00, 'saco',    570.00,  'Deposito Central Birigui', '(18) 3642-1001', 'Gerente',  '2026-09-06', TRUE),
(1, 'Rejunte Acrilico Cinza 1kg',    10.00, 'unidade', 240.00,  'Casa dos Pisos',           '(18) 3642-2002', 'Operario', '2026-09-10', FALSE),
(2, 'Bloco de Concreto 14x19x39',   950.00, 'unidade',3420.00,  'Casa do Construtor',       '(18) 3642-3003', 'Gerente',  '2026-06-10', TRUE),
(2, 'Areia Media Lavada',             6.00, 'm3',      840.00,  'Areial Rio Tiete',         '(18) 3642-4004', 'Gerente',  '2026-06-11', TRUE),
(2, 'Vergalhao CA-50 10mm 12m',      20.00, 'barra',   980.00,  'Casa do Construtor',       '(18) 3642-3003', 'Cliente',  '2026-06-12', TRUE),
(3, 'Tijolo Ceramico 8 Furos',     3500.00, 'unidade',3850.00,  'Deposito Central Birigui', '(18) 3642-1001', 'Gerente',  '2026-08-15', TRUE),
(3, 'Pedra Brita 1',                  8.00, 'm3',     1280.00,  'Areial Rio Tiete',         '(18) 3642-4004', 'Gerente',  '2026-08-16', TRUE),
(3, 'Cimento CP-III 50kg',           60.00, 'saco',   2280.00,  'Deposito Central Birigui', '(18) 3642-1001', 'Cliente',  '2026-08-20', TRUE),
(4, 'Kit Tubos e Conexoes PVC 50mm',  1.00, 'kit',     620.00,  'Hidraulica Noroeste',      '(18) 3642-5005', 'Gerente',  '2026-05-04', TRUE),
(6, 'Telha Sanduiche 6m (cotacao)',   6.00, 'unidade',1560.00,  'Madeireira Sao Jose',      '(18) 3642-6006', 'Cliente',  '2026-09-02', FALSE);
