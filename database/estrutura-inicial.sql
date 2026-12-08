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

-- INSERTS para povoar o banco Protecao e Bem-Estar Animal

INSERT INTO organizacao
(id_organizacao, nome, cnpj, email, telefone, endereco, ativa)
VALUES
(1, 'Amigos de Patas', '12.345.678/0001-90', 'contato@amigosdepatas.org', '(88) 99911-2233', 'Rua Central, 100, Quixada - CE', TRUE),
(2, 'Instituto Vida Animal', '23.456.789/0001-01', 'contato@vidaanimal.org', '(88) 99922-3344', 'Av. Plácido Castelo, 250, Quixada - CE', TRUE),
(3, 'Rede de Protecao Animal', '34.567.890/0001-12', 'rede@protecao.org', '(85) 99933-4455', 'Rua das Flores, 50, Fortaleza - CE', TRUE);
INSERT INTO usuario
(id_usuario, nome, cpf, email, senha, tipo_perfil, id_organizacao)
VALUES
(1, 'Ana Paula Lima', '111.111.111-11', 'ana@amigosdepatas.org', 'senha123', 'Administrador', 1),
(2, 'Carlos Eduardo Souza', '222.222.222-22', 'carlos@email.com', 'senha123', 'Protetor Independente', NULL),
(3, 'Mariana Alves Rocha', '333.333.333-33', 'mariana@vidaanimal.org', 'senha123', 'Representante de organizacao', 2),
(4, 'Pedro Henrique Costa', '444.444.444-44', 'pedro@protecao.org', 'senha123', 'Voluntario', 3);
INSERT INTO adotante
(id_adotante, nome, cpf, data_nascimento, email, telefone, espaco_disponivel)
VALUES
(1, 'Fernanda Oliveira', '555.555.555-55', '1995-04-12', 'fernanda@email.com', '(88) 98811-1111', 'Casa com quintal cercado'),
(2, 'Lucas Martins', '666.666.666-66', '1990-09-23', 'lucas@email.com', '(88) 98822-2222', 'Apartamento amplo'),
(3, 'Juliana Ferreira', '777.777.777-77', '1998-01-15', 'juliana@email.com', '(85) 98833-3333', 'Casa com quintal'),
(4, 'Rafael Gomes', '888.888.888-88', '1988-06-30', 'rafael@email.com', '(85) 98844-4444', 'Casa'),
(5, 'Beatriz Nunes', '999.999.999-99', '1993-11-08', 'beatriz@email.com', '(88) 98855-5555', 'Apartamento');
INSERT INTO abrigo
(id_abrigo, nome, endereco, capacidade_maxima, contato, id_organizacao)
VALUES
(1, 'Abrigo Patas Felizes', 'Rua do Campo, 80, Quixada - CE', 30, '(88) 99910-1010', 1),
(2, 'Lar Animal', 'Rua Sao Jose, 120, Quixada - CE', 20, '(88) 99920-2020', 2),
(3, 'Espaco Novo Lar', 'Av. Beira Mar, 300, Fortaleza - CE', 40, '(85) 99930-3030', 3);
INSERT INTO animal
(id_animal, especie, raca, sexo, castrado, idade_aproximada, fotografia,
 situacao, estado_saude, id_abrigo, id_usuario_responsavel, id_organizacao_responsavel)
VALUES
(1, 'Cachorro', 'Vira-lata', 'Macho', TRUE, '2 anos', 'thor.jpg',
 'adotado', 'Saudavel', 1, 1, 1),
(2, 'Gato', 'Siames', 'Femea', TRUE, '1 ano', 'luna.jpg',
 'disponivel para adocao', 'Saudavel e vacinada', 1, 1, 1),
(3, 'Cachorro', 'Poodle', 'Femea', FALSE, '4 anos', 'mel.jpg',
 'em tratamento', 'Em recuperacao de problema de pele', 2, 3, 2),
(4, 'Gato', 'Vira-lata', 'Macho', TRUE, '5 anos', 'simba.jpg',
 'falecido', 'Obito registrado', 2, 3, 2),
(5, 'Cachorro', 'Pastor Alemao', 'Macho', FALSE, '3 anos', 'rex.jpg',
 'resgatado', 'Em observacao inicial', 3, 4, 3),
(6, 'Cachorro', 'Beagle', 'Femea', TRUE, '2 anos', 'nina.jpg',
 'disponivel para adocao', 'Saudavel e vacinada', 1, 1, 1);
INSERT INTO veterinario
(id_veterinario, nome, crmv, uf_crmv, telefone, email)
VALUES
(1, 'Dra. Camila Ribeiro', '12345', 'CE', '(88) 98800-1111', 'camila.vet@email.com'),
(2, 'Dr. Felipe Andrade', '67890', 'CE', '(85) 98800-2222', 'felipe.vet@email.com');
INSERT INTO catalogo_saude
(id_item, nome, tipo, fabricante, restricoes_uso, ativo)
VALUES
(1, 'Vacina Antirrabica', 'Vacina', 'VetLife', 'Aplicacao conforme orientacao veterinaria', TRUE),
(2, 'Vacina V8', 'Vacina', 'PetCare', 'Uso em caes', TRUE),
(3, 'Vacina V4', 'Vacina', 'FelixVet', 'Uso em gatos', TRUE),
(4, 'Antipulgas', 'Medicamento', 'PetCare', 'Respeitar a dosagem indicada', TRUE),
(5, 'Antibiotico veterinario', 'Medicamento', 'VetLife', 'Utilizar sob orientacao veterinaria', TRUE),
(6, 'Vermifugo', 'Medicamento', 'AnimalMed', 'Dosagem conforme peso do animal', TRUE);
INSERT INTO solicitacao_adocao
(id_solicitacao, id_adotante, id_animal, data_registro, situacao, observacoes)
VALUES
(1, 1, 1, '2025-02-10', 'aprovada', 'Interessada aprovada no processo de adocao'),
(2, 2, 2, '2025-03-05', 'pendente', 'Aguardando avaliacao'),
(3, 3, 6, '2025-03-08', 'recusada', 'Solicitacao recusada apos avaliacao'),
(4, 5, 6, '2025-04-12', 'pendente', 'Nova solicitacao em analise');
INSERT INTO adocao
(id_adocao, id_animal, id_adotante, id_solicitacao, data_adocao)
VALUES
(1, 1, 1, 1, '2025-02-20');
INSERT INTO historico_situacao
(id_historico, id_animal, situacao_anterior, nova_situacao, data_hora, observacoes)
VALUES
(1, 1, NULL, 'resgatado', '2025-01-10 09:00:00', 'Animal encontrado na rua'),
(2, 1, 'resgatado', 'disponivel para adocao', '2025-01-25 14:00:00', 'Animal recuperado e liberado para adocao'),
(3, 1, 'disponivel para adocao', 'adotado', '2025-02-20 10:00:00', 'Adocao concluida'),
(4, 2, NULL, 'resgatado', '2025-02-01 08:30:00', 'Gata encontrada em uma praca'),
(5, 2, 'resgatado', 'disponivel para adocao', '2025-02-25 16:00:00', 'Liberada para adocao'),
(6, 3, NULL, 'resgatado', '2025-02-15 11:00:00', 'Animal resgatado com problema de pele'),
(7, 3, 'resgatado', 'em tratamento', '2025-02-16 09:00:00', 'Inicio do tratamento veterinario'),
(8, 4, NULL, 'resgatado', '2025-01-05 10:00:00', 'Animal encontrado debilitado'),
(9, 4, 'resgatado', 'falecido', '2025-01-12 18:00:00', 'Obito registrado'),
(10, 5, NULL, 'resgatado', '2025-03-01 07:30:00', 'Resgate realizado em via publica'),
(11, 6, NULL, 'resgatado', '2025-03-10 12:00:00', 'Animal encontrado e acolhido'),
(12, 6, 'resgatado', 'disponivel para adocao', '2025-03-20 15:00:00', 'Animal liberado para adocao');
INSERT INTO resgate
(id_resgate, id_animal, endereco, data_resgate, responsaveis_envolvidos, condicoes_iniciais)
VALUES
(1, 1, 'Rua Central, Quixada - CE', '2025-01-10', 'Ana Paula e equipe', 'Com fome, mas sem ferimentos'),
(2, 2, 'Praca da Estacao, Quixada - CE', '2025-02-01', 'Carlos Souza', 'Assustada e com baixo peso'),
(3, 3, 'Bairro Campo Novo, Quixada - CE', '2025-02-15', 'Mariana Rocha e voluntarios', 'Apresentava problema de pele'),
(4, 4, 'Rua do Comercio, Quixada - CE', '2025-01-05', 'Mariana Rocha', 'Debilitado'),
(5, 5, 'Rodovia CE-060, Quixada - CE', '2025-03-01', 'Pedro Costa e equipe', 'Encontrado sozinho'),
(6, 6, 'Bairro Centro, Quixada - CE', '2025-03-10', 'Ana Paula e voluntarios', 'Sem ferimentos aparentes');
INSERT INTO vacinacao
(id_vacinacao, id_animal, id_item, data_aplicacao, data_proxima_dose, aplicador)