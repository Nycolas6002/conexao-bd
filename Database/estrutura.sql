

CREATE DATABASE protecao_animal;

-- Depois de criar o banco, conecte-se a ele no pgAdmin
-- e execute o restante deste arquivo.



-- 1. ORGANIZACOES DE PROTECAO ANIMAL


CREATE TABLE organizacao (
    id_organizacao SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cnpj VARCHAR(20) UNIQUE,
    email VARCHAR(120),
    telefone VARCHAR(20),
    endereco TEXT,
    ativa BOOLEAN NOT NULL
);



-- 2. USUARIOS QUE OPERAM O SISTEMA



CREATE TABLE usuario (
    id_usuario SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    email VARCHAR(120) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    tipo_perfil VARCHAR(50) NOT NULL,
    data_nascimento DATE,
    id_organizacao INTEGER REFERENCES organizacao(id_organizacao)
);



-- 3. INTERESSADOS E ADOTANTES


CREATE TABLE adotante (
    id_adotante SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    data_nascimento DATE,
    email VARCHAR(120),
    telefone VARCHAR(20),
    espaco_disponivel TEXT
);



-- 4. ABRIGOS E LOCAIS DE ACOLHIMENTO


CREATE TABLE abrigo (
    id_abrigo SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    endereco TEXT,
    capacidade_maxima INTEGER,
    contato VARCHAR(100),
    id_organizacao INTEGER REFERENCES organizacao(id_organizacao)
);


-- =====================================================
-- 5. ANIMAIS
-- RF03 / RN03 / RN04 / RN05 / RN06
-- =====================================================

CREATE TABLE animal (
    id_animal SERIAL PRIMARY KEY,
    especie VARCHAR(60) NOT NULL,
    raca VARCHAR(80),
    sexo VARCHAR(20) NOT NULL,
    castrado BOOLEAN NOT NULL,
    idade_aproximada VARCHAR(40),
    fotografia TEXT,
    situacao VARCHAR(40) NOT NULL,
    estado_saude TEXT NOT NULL,
    id_abrigo INTEGER REFERENCES abrigo(id_abrigo),
    id_usuario_responsavel INTEGER REFERENCES usuario(id_usuario),
    id_organizacao_responsavel INTEGER REFERENCES organizacao(id_organizacao)
);


-- =====================================================
-- 6. MEDICOS VETERINARIOS
-- RF05 / RF16
-- =====================================================

CREATE TABLE veterinario (
    id_veterinario SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    crmv VARCHAR(30) UNIQUE NOT NULL,
    uf_crmv CHAR(2) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(120),
    ativo BOOLEAN NOT NULL
);


-- =====================================================
-- 7. CATALOGO DE VACINAS E MEDICAMENTOS
-- RF20
-- =====================================================

CREATE TABLE catalogo_saude (
    id_item SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    tipo VARCHAR(30) NOT NULL,
    fabricante VARCHAR(100),
    restricoes_uso TEXT,
    ativo BOOLEAN NOT NULL
);


-- =====================================================
-- 8. SOLICITACOES DE ADOCAO
-- RF07 / RN11 / RN12
-- =====================================================

CREATE TABLE solicitacao_adocao (
    id_solicitacao SERIAL PRIMARY KEY,
    id_adotante INTEGER NOT NULL REFERENCES adotante(id_adotante),
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    data_registro DATE NOT NULL,
    situacao VARCHAR(30) NOT NULL,
    observacoes TEXT
);


-- =====================================================
-- 9. HISTORICO DAS SOLICITACOES DE ADOCAO
-- RN12
-- =====================================================

CREATE TABLE historico_solicitacao_adocao (
    id_historico SERIAL PRIMARY KEY,
    id_solicitacao INTEGER NOT NULL
        REFERENCES solicitacao_adocao(id_solicitacao),
    situacao_anterior VARCHAR(30),
    nova_situacao VARCHAR(30) NOT NULL,
    data_hora TIMESTAMP NOT NULL
);


-- =====================================================
-- 10. ADOCOES CONCLUIDAS
-- RF08 / RN13 / RN14 / RN15
-- =====================================================

CREATE TABLE adocao (
    id_adocao SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL UNIQUE REFERENCES animal(id_animal),
    id_adotante INTEGER NOT NULL REFERENCES adotante(id_adotante),
    id_solicitacao INTEGER NOT NULL UNIQUE
        REFERENCES solicitacao_adocao(id_solicitacao),
    data_adocao DATE NOT NULL
);


-- =====================================================
-- 11. HISTORICO DE MUDANCAS DE SITUACAO
-- RF09 / RF10 / RN08
-- =====================================================

CREATE TABLE historico_situacao (
    id_historico SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    situacao_anterior VARCHAR(40),
    nova_situacao VARCHAR(40) NOT NULL,
    data_hora TIMESTAMP NOT NULL,
    observacoes TEXT
);


-- =====================================================
-- 12. RESGATES
-- RF11
-- =====================================================

CREATE TABLE resgate (
    id_resgate SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    endereco TEXT NOT NULL,
    data_resgate DATE NOT NULL,
    responsaveis_envolvidos TEXT,
    condicoes_iniciais TEXT
);


-- =====================================================
-- 13. VACINACOES
-- RF12 / RN09
-- =====================================================

CREATE TABLE vacinacao (
    id_vacinacao SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    id_item INTEGER NOT NULL REFERENCES catalogo_saude(id_item),
    data_aplicacao DATE NOT NULL,
    data_proxima_dose DATE,
    aplicador VARCHAR(150)
);


-- =====================================================
-- 14. MEDICAMENTOS ADMINISTRADOS
-- RF13 / RN09 / RN16
-- =====================================================

CREATE TABLE medicamento_administrado (
    id_administracao SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    id_item INTEGER NOT NULL REFERENCES catalogo_saude(id_item),
    dosagem VARCHAR(80),
    frequencia VARCHAR(100),
    data_inicio DATE NOT NULL,
    data_termino DATE
);


-- =====================================================
-- 15. RESPONSAVEIS TEMPORARIOS
-- RF14 / RN03
-- =====================================================

CREATE TABLE responsavel_temporario (
    id_responsabilidade SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    id_adotante INTEGER REFERENCES adotante(id_adotante),
    id_organizacao INTEGER REFERENCES organizacao(id_organizacao),
    data_inicio DATE NOT NULL,
    data_encerramento DATE
);


-- =====================================================
-- 16. TRANSFERENCIAS ENTRE LOCAIS OU RESPONSAVEIS
-- RF15
-- =====================================================

CREATE TABLE transferencia (
    id_transferencia SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    id_abrigo_origem INTEGER REFERENCES abrigo(id_abrigo),
    id_abrigo_destino INTEGER REFERENCES abrigo(id_abrigo),
    responsavel_origem VARCHAR(150),
    responsavel_destino VARCHAR(150),
    data_transferencia DATE NOT NULL
);


-- =====================================================
-- 17. ATENDIMENTOS VETERINARIOS
-- RF16 / RN09
-- =====================================================

CREATE TABLE atendimento_veterinario (
    id_atendimento SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    id_veterinario INTEGER NOT NULL
        REFERENCES veterinario(id_veterinario),
    data_atendimento DATE NOT NULL,
    motivo TEXT,
    avaliacao_clinica TEXT,
    diagnostico TEXT
);


-- =====================================================
-- 18. PROCEDIMENTOS VETERINARIOS
-- RF16
-- =====================================================

CREATE TABLE procedimento (
    id_procedimento SERIAL PRIMARY KEY,
    id_atendimento INTEGER NOT NULL
        REFERENCES atendimento_veterinario(id_atendimento),
    tipo VARCHAR(100) NOT NULL,
    descricao TEXT
);


-- =====================================================
-- 19. REENCONTROS COM TUTORES ORIGINAIS
-- RF17
-- =====================================================

CREATE TABLE reencontro (
    id_reencontro SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    nome_tutor_original VARCHAR(150) NOT NULL,
    data_evento DATE NOT NULL,
    documentacao_evidencia TEXT
);


-- =====================================================
-- 20. OBITOS
-- RF18
-- =====================================================

CREATE TABLE obito (
    id_obito SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL UNIQUE REFERENCES animal(id_animal),
    data_obito DATE NOT NULL,
    causa_mortis TEXT,
    responsavel_registro VARCHAR(150)
);


-- =====================================================
-- 21. CONSULTA DE ANIMAIS DISPONIVEIS PARA ADOCAO
-- RF19
-- =====================================================

CREATE VIEW animais_disponiveis AS
SELECT
    a.id_animal,
    a.especie,
    a.raca,
    a.sexo,
    a.idade_aproximada,
    a.castrado,
    a.estado_saude,
    ab.nome AS nome_abrigo,
    ab.endereco AS endereco_abrigo
FROM animal a
LEFT JOIN abrigo ab
    ON a.id_abrigo = ab.id_abrigo
WHERE a.situacao = 'disponível para adoção';


