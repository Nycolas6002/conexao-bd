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
    ativa BOOLEAN DEFAULT TRUE
);

-- 2. USUARIOS QUE OPERAM O SISTEMA
CREATE TABLE usuario (
    id_usuario SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    email VARCHAR(120) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL,
    tipo_perfil VARCHAR(50) NOT NULL,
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

-- 5. ANIMAIS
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

-- 6. MEDICOS VETERINARIOS
CREATE TABLE veterinario (
    id_veterinario SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    crmv VARCHAR(30) UNIQUE NOT NULL,
    uf_crmv CHAR(2) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(120)
);

-- 7. CATALOGO DE VACINAS E MEDICAMENTOS
CREATE TABLE catalogo_saude (
    id_item SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    tipo VARCHAR(30) NOT NULL,
    fabricante VARCHAR(100),
    restricoes_uso TEXT,
    ativo BOOLEAN DEFAULT TRUE
);

-- 8. SOLICITACOES DE ADOCAO
CREATE TABLE solicitacao_adocao (
    id_solicitacao SERIAL PRIMARY KEY,
    id_adotante INTEGER NOT NULL REFERENCES adotante(id_adotante),
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    data_registro DATE NOT NULL,
    situacao VARCHAR(30) NOT NULL,
    observacoes TEXT
);

-- 9. ADOCOES CONCLUIDAS
CREATE TABLE adocao (
    id_adocao SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    id_adotante INTEGER NOT NULL REFERENCES adotante(id_adotante),
    id_solicitacao INTEGER NOT NULL REFERENCES solicitacao_adocao(id_solicitacao),
    data_adocao DATE NOT NULL
);

-- 10. HISTORICO DE MUDANCAS DE SITUACAO
CREATE TABLE historico_situacao (
    id_historico SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    situacao_anterior VARCHAR(40),
    nova_situacao VARCHAR(40) NOT NULL,
    data_hora TIMESTAMP NOT NULL,
    observacoes TEXT
);

-- 11. RESGATES
CREATE TABLE resgate (
    id_resgate SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    endereco TEXT NOT NULL,
    data_resgate DATE NOT NULL,
    responsaveis_envolvidos TEXT,
    condicoes_iniciais TEXT
);

-- 12. VACINACOES
CREATE TABLE vacinacao (
    id_vacinacao SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    id_item INTEGER NOT NULL REFERENCES catalogo_saude(id_item),
    data_aplicacao DATE NOT NULL,
    data_proxima_dose DATE,
    aplicador VARCHAR(150)
);

-- 13. MEDICAMENTOS ADMINISTRADOS
CREATE TABLE medicamento_administrado (
    id_administracao SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    id_item INTEGER NOT NULL REFERENCES catalogo_saude(id_item),
    dosagem VARCHAR(80),
    frequencia VARCHAR(100),
    data_inicio DATE NOT NULL,
    data_termino DATE
);

-- 14. RESPONSAVEIS TEMPORARIOS
CREATE TABLE responsavel_temporario (
    id_responsabilidade SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    id_adotante INTEGER REFERENCES adotante(id_adotante),
    id_organizacao INTEGER REFERENCES organizacao(id_organizacao),
    data_inicio DATE NOT NULL,
    data_encerramento DATE
);

-- 15. TRANSFERENCIAS ENTRE LOCAIS OU RESPONSAVEIS
CREATE TABLE transferencia (
    id_transferencia SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    id_abrigo_origem INTEGER REFERENCES abrigo(id_abrigo),
    id_abrigo_destino INTEGER REFERENCES abrigo(id_abrigo),
    responsavel_origem VARCHAR(150),
    responsavel_destino VARCHAR(150),
    data_transferencia DATE NOT NULL
);

-- 16. ATENDIMENTOS VETERINARIOS
CREATE TABLE atendimento_veterinario (
    id_atendimento SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    id_veterinario INTEGER NOT NULL REFERENCES veterinario(id_veterinario),
    data_atendimento DATE NOT NULL,
    motivo TEXT,
    avaliacao_clinica TEXT,
    diagnostico TEXT
);

-- Procedimentos podem ser registrados separadamente para permitir
-- mais de um procedimento em um mesmo atendimento.
CREATE TABLE procedimento (
    id_procedimento SERIAL PRIMARY KEY,
    id_atendimento INTEGER NOT NULL REFERENCES atendimento_veterinario(id_atendimento),
    tipo VARCHAR(100) NOT NULL,
    descricao TEXT
);

-- 17. REENCONTROS COM TUTORES ORIGINAIS
CREATE TABLE reencontro (
    id_reencontro SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    nome_tutor_original VARCHAR(150) NOT NULL,
    data_evento DATE NOT NULL,
    documentacao_evidencia TEXT
);

-- 18. OBITOS
CREATE TABLE obito (
    id_obito SERIAL PRIMARY KEY,
    id_animal INTEGER NOT NULL REFERENCES animal(id_animal),
    data_obito DATE NOT NULL,
    causa_mortis TEXT,
    responsavel_registro VARCHAR(150)
);