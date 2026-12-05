CREATE DATABASE protecao_bem_estar_animal;
-- =========================================
-- 1. ORGANIZACAO E USUARIOS
-- =========================================

CREATE TABLE organizacao (
    id_organizacao SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cnpj VARCHAR(18) UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(150),
    endereco TEXT
);

CREATE TABLE usuario (
    id_usuario SERIAL PRIMARY KEY,
    id_organizacao INTEGER REFERENCES organizacao(id_organizacao),
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    perfil VARCHAR(30) NOT NULL
);

-- =========================================
-- 2. ADOTANTES E ABRIGOS
-- =========================================

CREATE TABLE adotante (
    id_adotante SERIAL PRIMARY KEY,
    nome_completo VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    email VARCHAR(150),
    telefone VARCHAR(20),
    espaco_disponivel TEXT
);

CREATE TABLE abrigo (
    id_abrigo SERIAL PRIMARY KEY,
    id_organizacao INTEGER NOT NULL
        REFERENCES organizacao(id_organizacao),
    nome VARCHAR(150) NOT NULL,
    endereco TEXT NOT NULL,
    capacidade_maxima INTEGER NOT NULL
        CHECK (capacidade_maxima > 0),
    telefone VARCHAR(20),
    email VARCHAR(150)
);

-- =========================================
-- 3. ANIMAIS
-- =========================================

CREATE TABLE animal (
    id_animal SERIAL PRIMARY KEY,
    id_abrigo INTEGER REFERENCES abrigo(id_abrigo),
    especie VARCHAR(50) NOT NULL,
    raca VARCHAR(100),
    sexo CHAR(1) NOT NULL
        CHECK (sexo IN ('M', 'F')),
    castrado BOOLEAN NOT NULL DEFAULT FALSE,
    idade_aproximada INTEGER
        CHECK (idade_aproximada >= 0),
    foto TEXT,
    status_atual VARCHAR(30) NOT NULL
        DEFAULT 'em_acolhimento'
        CHECK (status_atual IN (
            'em_acolhimento',
            'disponivel',
            'em_tratamento',
            'em_processo_adocao',
            'adotado',
            'reunido_com_tutor',
            'falecido'
        ))
);

-- =========================================
-- 4. SOLICITACOES E ADOCOES
-- =========================================

CREATE TABLE solicitacao_adocao (
    id_solicitacao SERIAL PRIMARY KEY,
    id_adotante INTEGER NOT NULL
        REFERENCES adotante(id_adotante),
    id_animal INTEGER NOT NULL
        REFERENCES animal(id_animal),
    data_solicitacao DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'pendente'
        CHECK (status IN (
            'pendente',
            'aprovada',
            'rejeitada',
            'cancelada'
        )),
    observacoes TEXT
);

CREATE TABLE adocao (
    id_adocao SERIAL PRIMARY KEY,
    id_solicitacao INTEGER NOT NULL UNIQUE
        REFERENCES solicitacao_adocao(id_solicitacao),
    id_animal INTEGER NOT NULL UNIQUE
        REFERENCES animal(id_animal),
    data_adocao DATE NOT NULL DEFAULT CURRENT_DATE,
    observacoes TEXT
);

-- =========================================
-- 5. RESGATES
-- =========================================

CREATE TABLE resgate (
    id_resgate SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL
        REFERENCES animal(id_animal),
    localizacao TEXT NOT NULL,
    data_resgate DATE NOT NULL,
    condicoes_iniciais TEXT NOT NULL,
    CHECK (data_resgate <= CURRENT_DATE)
);

CREATE TABLE resgate_responsavel (
    id_responsavel_resgate SERIAL PRIMARY KEY,
    id_resgate INTEGER NOT NULL
        REFERENCES resgate(id_resgate),
    nome VARCHAR(150) NOT NULL,
    papel VARCHAR(100),
    telefone VARCHAR(20)
);

-- =========================================
-- 6. REENCONTROS
-- =========================================

CREATE TABLE reencontro (
    id_reencontro SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL
        REFERENCES animal(id_animal),
    nome_tutor_original VARCHAR(150) NOT NULL,
    data_reencontro DATE NOT NULL,
    documentacao TEXT NOT NULL
);

-- =========================================
-- 7. VETERINARIOS E VACINAS
-- =========================================

CREATE TABLE veterinario (
    id_veterinario SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    crmv VARCHAR(30) NOT NULL,
    estado_crmv CHAR(2) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(150),
    UNIQUE (crmv, estado_crmv)
);

CREATE TABLE vacina (
    id_vacina SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE aplicacao_vacina (
    id_aplicacao SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL
        REFERENCES animal(id_animal),
    id_vacina INTEGER NOT NULL
        REFERENCES vacina(id_vacina),
    id_veterinario INTEGER
        REFERENCES veterinario(id_veterinario),
    data_aplicacao DATE NOT NULL,
    proxima_dose DATE
);

-- =========================================
-- 8. MEDICAMENTOS
-- =========================================

CREATE TABLE medicamento (
    id_medicamento SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL UNIQUE,
    descricao TEXT
);

CREATE TABLE administracao_medicamento (
    id_administracao SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL
        REFERENCES animal(id_animal),
    id_medicamento INTEGER NOT NULL
        REFERENCES medicamento(id_medicamento),
    id_veterinario INTEGER
        REFERENCES veterinario(id_veterinario),
    data_administracao DATE NOT NULL,
    dosagem VARCHAR(100) NOT NULL,
    observacoes TEXT
);

-- =========================================
-- 9. RESPONSAVEIS TEMPORARIOS
-- =========================================

CREATE TABLE responsavel_temporario (
    id_responsavel SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(150)
);

CREATE TABLE periodo_responsabilidade (
    id_periodo SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL
        REFERENCES animal(id_animal),
    id_responsavel INTEGER NOT NULL
        REFERENCES responsavel_temporario(id_responsavel),
    data_inicio DATE NOT NULL,
    data_fim DATE,
    CHECK (data_fim IS NULL OR data_fim >= data_inicio)
);

-- =========================================
-- 10. TRANSFERENCIAS
-- =========================================

CREATE TABLE transferencia (
    id_transferencia SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL
        REFERENCES animal(id_animal),
    id_abrigo_origem INTEGER NOT NULL
        REFERENCES abrigo(id_abrigo),
    id_abrigo_destino INTEGER NOT NULL
        REFERENCES abrigo(id_abrigo),
    data_transferencia DATE NOT NULL,
    motivo TEXT,
    CHECK (id_abrigo_origem <> id_abrigo_destino)
);

-- =========================================
-- 11. CONSULTAS VETERINARIAS
-- =========================================

CREATE TABLE consulta_veterinaria (
    id_consulta SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL
        REFERENCES animal(id_animal),
    id_veterinario INTEGER NOT NULL
        REFERENCES veterinario(id_veterinario),
    data_consulta DATE NOT NULL,
    descricao TEXT NOT NULL,
    procedimento TEXT,
    observacoes TEXT
);

-- =========================================
-- 12. OBITOS
-- =========================================

CREATE TABLE obito (
    id_obito SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL UNIQUE
        REFERENCES animal(id_animal),
    data_obito DATE NOT NULL,
    causa TEXT,
    observacoes TEXT
);

-- =========================================
-- 13. HISTORICO DE STATUS
-- =========================================

CREATE TABLE historico_status (
    id_historico SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL
        REFERENCES animal(id_animal),
    status_anterior VARCHAR(30),
    status_novo VARCHAR(30) NOT NULL,
    data_alteracao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    motivo TEXT
);
