-- 1. TIPOS E EXTENSÕES
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE TYPE tipo_batida AS ENUM ('entrada', 'saida');
CREATE TYPE status_registro AS ENUM ('aberto', 'finalizado');

-- 2. TABELA DE JORNADAS (Define os horários padrão e automação)
CREATE TABLE jornadas_padrao (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    nome VARCHAR(100), -- Ex: "Comercial com 2 Cafés"
    hora_entrada TIME NOT NULL,
    hora_saida TIME NOT NULL,
    intervalo_almoco_inicio TIME,
    intervalo_almoco_fim TIME,
    cafe_manha_inicio TIME,
    cafe_manha_fim TIME,
    cafe_tarde_inicio TIME,
    cafe_tarde_fim TIME,
    gera_automatico BOOLEAN DEFAULT TRUE -- Define se os cafés/almoço são auto-gerados
);

-- 3. TABELA DE REGISTROS DIÁRIOS (Cabeçalho do dia)
CREATE TABLE registros_diarios (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    funcionario_id UUID REFERENCES funcionarios(id),
    data_referencia DATE DEFAULT CURRENT_DATE,
    status status_registro DEFAULT 'aberto',
    UNIQUE(funcionario_id, data_referencia)
);

-- 4. TABELA DE BATIDAS (Onde as 8+ batidas ficam)
CREATE TABLE batidas (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    registro_diario_id UUID REFERENCES registros_diarios(id) ON DELETE CASCADE,
    horario TIMESTAMP WITH TIME ZONE NOT NULL,
    tipo tipo_batida NOT NULL,
    obrigatoria BOOLEAN DEFAULT TRUE, -- TRUE para entrada/saída real, FALSE para auto-gerada
    descricao VARCHAR(50), -- Ex: "Café da Manhã", "Almoço", "Entrada Real"
    geolocalizacao JSONB,
    foto_url_hash TEXT
);


CREATE TABLE registros_ponto (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    funcionario_id UUID REFERENCES funcionarios(id) ON DELETE CASCADE,
    data_referencia DATE DEFAULT CURRENT_DATE,
    
    -- Auditoria e Assinatura (Skill: RH)
    assinatura_digital TEXT, 
    status status_registro DEFAULT 'aberto',
    
    -- Configuração de Automação usada no dia
    jornada_planejada_id UUID REFERENCES jornadas_padrao(id), 
    
    UNIQUE(funcionario_id, data_referencia)
);


CREATE TABLE batidas_detalhadas (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    registro_ponto_id UUID REFERENCES registros_ponto(id) ON DELETE CASCADE,
    horario TIMESTAMP WITH TIME ZONE NOT NULL,
    tipo tipo_batida NOT NULL, -- 'entrada' ou 'saida'
    origem_batida VARCHAR(20) DEFAULT 'manual', -- 'manual', 'automatica' ou 'ajuste'
    descricao VARCHAR(50), -- Ex: 'Café Manhã', 'Almoço', 'Ponto Real'
    
    -- Auditoria Individual (Skill: RH)
    geolocalizacao JSONB,
    foto_url_hash TEXT,
    
    -- Para garantir a ordem das batidas
    ordem INTEGER
);


CREATE OR REPLACE VIEW view_espelho_ponto AS
WITH batidas_pareadas AS (
    -- Esta lógica pega cada entrada e encontra a próxima saída do mesmo registro
    SELECT 
        registro_ponto_id,
        horario as entrada,
        LEAD(horario) OVER (PARTITION BY registro_ponto_id ORDER BY horario) as saida,
        tipo,
        origem_batida
    FROM batidas_detalhadas
)
SELECT 
    f.nome_completo,
    f.email,
    p.data_referencia,
    -- Soma apenas os intervalos onde o tipo era 'entrada' (períodos trabalhados)
    SUM(COALESCE(saida - entrada, '0'::interval)) FILTER (WHERE tipo = 'entrada') AS total_trabalhado_dia,
    -- Conta quantas batidas reais foram feitas
    COUNT(bd.id) FILTER (WHERE bd.origem_batida = 'manual') as batidas_manuais,
    p.status
FROM funcionarios f
JOIN registros_ponto p ON f.id = p.funcionario_id
LEFT JOIN batidas_detalhadas bd ON p.id = bd.registro_ponto_id
LEFT JOIN batidas_pareadas bp ON p.id = bp.registro_ponto_id AND bp.tipo = 'entrada'
GROUP BY f.id, p.id;

-- View mensal de horas por colaborador (Skill: Analista de Dados)
CREATE OR REPLACE VIEW view_horas_mensais_colaborador AS
WITH batidas_pareadas AS (
    SELECT
        bd.registro_ponto_id,
        bd.horario AS entrada,
        LEAD(bd.horario) OVER (PARTITION BY bd.registro_ponto_id ORDER BY bd.horario) AS saida,
        bd.tipo
    FROM batidas_detalhadas bd
)
SELECT
    p.funcionario_id,
    DATE_TRUNC('month', p.data_referencia)::date AS mes_referencia,
    SUM(COALESCE(bp.saida - bp.entrada, '0'::interval)) FILTER (WHERE bp.tipo = 'entrada') AS total_trabalhado_mes
FROM registros_ponto p
LEFT JOIN batidas_pareadas bp ON bp.registro_ponto_id = p.id
GROUP BY p.funcionario_id, DATE_TRUNC('month', p.data_referencia)::date;

-- View agregada por status para dashboards (Skill: Analista de Dados)
CREATE OR REPLACE VIEW view_resumo_registros_status AS
SELECT
    status,
    COUNT(*) AS total_registros
FROM registros_ponto
GROUP BY status;

-- Índices para consultas por colaborador/mês e status
CREATE INDEX IF NOT EXISTS idx_registros_ponto_funcionario_data
ON registros_ponto (funcionario_id, data_referencia);

CREATE INDEX IF NOT EXISTS idx_registros_ponto_status
ON registros_ponto (status);

CREATE INDEX IF NOT EXISTS idx_batidas_detalhadas_registro_horario
ON batidas_detalhadas (registro_ponto_id, horario);

-- Regras de integridade e ordem de batidas
ALTER TABLE batidas_detalhadas
ADD CONSTRAINT uq_batidas_detalhadas_registro_ordem UNIQUE (registro_ponto_id, ordem);

ALTER TABLE batidas_detalhadas
ADD CONSTRAINT ck_batidas_detalhadas_origem
CHECK (origem_batida IN ('manual', 'automatica', 'ajuste'));




ALTER TABLE jornadas_padrao 
ADD COLUMN auto_cafe_manha BOOLEAN DEFAULT FALSE,
ADD COLUMN auto_almoco BOOLEAN DEFAULT FALSE,
ADD COLUMN auto_cafe_tarde BOOLEAN DEFAULT FALSE;
