-- 01_estrutura.sql | Criacao das tabelas na ordem de dependencias (3FN)

CREATE TABLE gerentes (
    id_gerente            SERIAL PRIMARY KEY,
    nome                  VARCHAR(120) NOT NULL,
    cpf                   VARCHAR(14)  NOT NULL UNIQUE,
    telefone              VARCHAR(20)  NOT NULL,
    email                 VARCHAR(120) NOT NULL UNIQUE,
    senha_hash            VARCHAR(255) NOT NULL,
    registro_profissional VARCHAR(50),
    anos_experiencia      INTEGER      NOT NULL DEFAULT 0
                          CONSTRAINT chk_gerente_exp CHECK (anos_experiencia >= 0)
);

CREATE TABLE clientes (
    id_cliente  SERIAL PRIMARY KEY,
    nome        VARCHAR(120) NOT NULL,
    cpf         VARCHAR(14)  NOT NULL UNIQUE,
    telefone    VARCHAR(20)  NOT NULL,
    endereco    VARCHAR(200) NOT NULL,
    observacoes TEXT
);

CREATE TABLE operarios (
    id_operario   SERIAL PRIMARY KEY,
    gerente_id    INTEGER       NOT NULL,
    nome          VARCHAR(120)  NOT NULL,
    cpf           VARCHAR(14)   NOT NULL UNIQUE,
    telefone      VARCHAR(20)   NOT NULL,
    funcao        VARCHAR(60)   NOT NULL,
    especialidade VARCHAR(80),
    valor_diaria  NUMERIC(10,2) NOT NULL
                  CONSTRAINT chk_operario_diaria CHECK (valor_diaria > 0),
    chave_pix     VARCHAR(120),
    disponivel    BOOLEAN       NOT NULL DEFAULT TRUE,
    fixo          BOOLEAN       NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_operario_gerente
        FOREIGN KEY (gerente_id) REFERENCES gerentes (id_gerente)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE obras (
    id_obra                    SERIAL PRIMARY KEY,
    gerente_id                 INTEGER       NOT NULL,
    cliente_id                 INTEGER       NOT NULL,
    titulo                     VARCHAR(150)  NOT NULL,
    tipo_obra                  VARCHAR(60)   NOT NULL,
    endereco_obra              VARCHAR(200)  NOT NULL,
    metragem_m2                NUMERIC(10,2) NOT NULL
                               CONSTRAINT chk_obra_metragem CHECK (metragem_m2 > 0),
    exigencias_cliente         TEXT,
    prioridade                 VARCHAR(10)   NOT NULL
                               CONSTRAINT chk_obra_prioridade
                               CHECK (prioridade IN ('Baixa', 'Media', 'Alta')),
    fase_atual                 VARCHAR(80)   NOT NULL,
    pendencias                 TEXT,
    status                     VARCHAR(20)   NOT NULL
                               CONSTRAINT chk_obra_status
                               CHECK (status IN ('Orcamento', 'EmAndamento', 'Pausada', 'Concluida', 'Cancelada')),
    tempo_estimado_dias        INTEGER       NOT NULL
                               CONSTRAINT chk_obra_tempo_est CHECK (tempo_estimado_dias > 0),
    tempo_real_dias            INTEGER
                               CONSTRAINT chk_obra_tempo_real CHECK (tempo_real_dias IS NULL OR tempo_real_dias >= 0),
    data_inicio                DATE,
    data_fim_real              DATE,
    valor_mao_de_obra_estimado NUMERIC(12,2) NOT NULL
                               CONSTRAINT chk_obra_mo_est CHECK (valor_mao_de_obra_estimado >= 0),
    valor_materiais_estimado   NUMERIC(12,2) NOT NULL
                               CONSTRAINT chk_obra_mat_est CHECK (valor_materiais_estimado >= 0),
    orcamento_aprovado         BOOLEAN       NOT NULL DEFAULT FALSE,
    fornecedor_principal       VARCHAR(120),
    valor_repassado_cliente    NUMERIC(12,2) NOT NULL DEFAULT 0
                               CONSTRAINT chk_obra_repasse CHECK (valor_repassado_cliente >= 0),
    custo_total_real           NUMERIC(12,2) NOT NULL DEFAULT 0
                               CONSTRAINT chk_obra_custo_real CHECK (custo_total_real >= 0),
    CONSTRAINT fk_obra_gerente
        FOREIGN KEY (gerente_id) REFERENCES gerentes (id_gerente)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_obra_cliente
        FOREIGN KEY (cliente_id) REFERENCES clientes (id_cliente)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Tabela associativa N:N entre obras e operarios
CREATE TABLE registros_diarias (
    id_registro_diaria    SERIAL PRIMARY KEY,
    obra_id               INTEGER       NOT NULL,
    operario_id           INTEGER       NOT NULL,
    data_inicio_periodo   DATE          NOT NULL,
    data_fim_periodo      DATE          NOT NULL,
    dias_trabalhados      INTEGER       NOT NULL
                          CONSTRAINT chk_diaria_dias CHECK (dias_trabalhados > 0),
    valor_diaria_aplicado NUMERIC(10,2) NOT NULL
                          CONSTRAINT chk_diaria_valor CHECK (valor_diaria_aplicado > 0),
    periodicidade         VARCHAR(15)   NOT NULL
                          CONSTRAINT chk_diaria_periodicidade
                          CHECK (periodicidade IN ('Semanal', 'Quinzenal')),
    valor_total           NUMERIC(12,2) NOT NULL
                          CONSTRAINT chk_diaria_total CHECK (valor_total >= 0),
    pago                  BOOLEAN       NOT NULL DEFAULT FALSE,
    data_pagamento        DATE,
    CONSTRAINT fk_diaria_obra
        FOREIGN KEY (obra_id) REFERENCES obras (id_obra)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_diaria_operario
        FOREIGN KEY (operario_id) REFERENCES operarios (id_operario)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE materiais_obra (
    id_material_obra   SERIAL PRIMARY KEY,
    obra_id            INTEGER       NOT NULL,
    descricao_item     VARCHAR(150)  NOT NULL,
    quantidade         NUMERIC(10,2) NOT NULL
                       CONSTRAINT chk_material_qtd CHECK (quantidade > 0),
    unidade_medida     VARCHAR(20)   NOT NULL,
    valor_total        NUMERIC(12,2) NOT NULL
                       CONSTRAINT chk_material_valor CHECK (valor_total >= 0),
    nome_fornecedor    VARCHAR(120)  NOT NULL,
    contato_fornecedor VARCHAR(60),
    comprado_por       VARCHAR(20)   NOT NULL
                       CONSTRAINT chk_material_comprado_por
                       CHECK (comprado_por IN ('Gerente', 'Cliente', 'Operario')),
    data_compra        DATE          NOT NULL,
    entregue           BOOLEAN       NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_material_obra
        FOREIGN KEY (obra_id) REFERENCES obras (id_obra)
        ON DELETE CASCADE ON UPDATE CASCADE
);
