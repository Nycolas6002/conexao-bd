BEGIN;

-- =========================================
-- 1. ORGANIZACAO E USUARIOS
-- =========================================

INSERT INTO organizacao (
    id_organizacao,
    nome,
    cnpj,
    telefone,
    email,
    endereco
) VALUES
(1, 'Instituto Bem-Estar Animal de Quixada', '12.345.678/0001-90', '(88) 99900-1001', 'contato@ibeaquixada.example.com', 'Rua Basilio Pinto, 120 - Centro, Quixada/CE')
ON CONFLICT DO NOTHING;

-- ATENCAO: Os valores na coluna "senha" abaixo sao placeholders ficticios para testes
-- e nao representam hashes bcrypt validos para autenticacao real.
INSERT INTO usuario (
    id_usuario,
    id_organizacao,
    nome,
    cpf,
    email,
    senha,
    perfil
) VALUES
(1, 1, 'Ana Paula Lima', '111.111.111-01', 'ana.admin@example.com', '$2b$12$exemplo_hash_senha_01', 'administrador'),
(2, 1, 'Carlos Eduardo Souza', '111.111.111-02', 'carlos.voluntario@example.com', '$2b$12$exemplo_hash_senha_02', 'voluntario')
ON CONFLICT DO NOTHING;

-- =========================================
-- 2. ADOTANTES E ABRIGOS
-- =========================================

INSERT INTO adotante (
    id_adotante,
    nome_completo,
    cpf,
    data_nascimento,
    email,
    telefone,
    espaco_disponivel
) VALUES
(1, 'Mariana Alves', '333.333.333-01', '1994-05-12', 'mariana.alves@example.com', '(88) 99900-5001', 'Quintal murado com sombra e area coberta.'),
(2, 'Lucas Ferreira', '333.333.333-02', '1989-11-28', 'lucas.ferreira@example.com', '(88) 99900-5002', 'Apartamento telado com passeios diarios.'),
(3, 'Camila Rocha', '333.333.333-03', '1997-08-19', 'camila.rocha@example.com', '(88) 99900-5003', 'Casa ampla com quintal fechado.')
ON CONFLICT DO NOTHING;

INSERT INTO abrigo (
    id_abrigo,
    id_organizacao,
    nome,
    endereco,
    capacidade_maxima,
    telefone,
    email
) VALUES
(1, 1, 'Abrigo Central Quixada', 'Av. Placio Oliveira, 450 - Centro, Quixada/CE', 30, '(88) 99900-1101', 'abrigo.central@example.com'),
(2, 1, 'Abrigo Campo Novo', 'Rua Jose de Alencar, 88 - Campo Novo, Quixada/CE', 20, '(88) 99900-1102', 'abrigo.camponovo@example.com')
ON CONFLICT DO NOTHING;

-- =========================================
-- 3. ANIMAIS
-- =========================================

INSERT INTO animal (
    id_animal,
    id_abrigo,
    especie,
    raca,
    sexo,
    castrado,
    idade_aproximada,
    foto,
    status_atual
) VALUES
(1, NULL, 'Cachorro', 'Vira-lata', 'M', TRUE, 3, 'https://example.com/fotos/animal_1.jpg', 'adotado'),
(2, 1, 'Cachorro', 'Poodle', 'F', FALSE, 5, 'https://example.com/fotos/animal_2.jpg', 'em_tratamento'),
(3, 1, 'Cachorro', 'Vira-lata', 'M', TRUE, 2, 'https://example.com/fotos/animal_3.jpg', 'disponivel'),
(4, NULL, 'Gato', 'SRD', 'F', TRUE, 4, 'https://example.com/fotos/animal_4.jpg', 'reunido_com_tutor'),
(5, NULL, 'Cachorro', 'Vira-lata', 'M', FALSE, 8, NULL, 'falecido'),
(6, 2, 'Cachorro', 'Vira-lata', 'F', TRUE, 2, NULL, 'em_acolhimento')
ON CONFLICT DO NOTHING;

-- =========================================
-- 4. SOLICITACOES E ADOCOES
-- =========================================

INSERT INTO solicitacao_adocao (
    id_solicitacao,
    id_adotante,
    id_animal,
    data_solicitacao,
    status,
    observacoes
) VALUES
(1, 3, 1, CURRENT_DATE - 20, 'aprovada', 'Solicitacao aprovada apos entrevista.'),
(2, 1, 2, CURRENT_DATE - 2, 'pendente', 'Aguardando avaliacao da equipe.')
ON CONFLICT DO NOTHING;

INSERT INTO adocao (
    id_adocao,
    id_solicitacao,
    id_animal,
    data_adocao,
    observacoes
) VALUES
(1, 1, 1, CURRENT_DATE - 15, 'Adocao concluida; termo assinado.')
ON CONFLICT DO NOTHING;

-- =========================================
-- 5. RESGATES
-- =========================================

INSERT INTO resgate (
    id_resgate,
    id_animal,
    localizacao,
    data_resgate,
    condicoes_iniciais
) VALUES
(1, 1, 'Praca central - Quixada/CE', CURRENT_DATE - 60, 'Encontrado sozinho, sem ferimentos aparentes.'),
(2, 2, 'Bairro Campo Novo - Quixada/CE', CURRENT_DATE - 12, 'Animal debilitado; encaminhado ao veterinario.'),
(3, 4, 'Mercado municipal - Quixada/CE', CURRENT_DATE - 30, 'Animal encontrado perdido.')
ON CONFLICT DO NOTHING;

INSERT INTO resgate_responsavel (
    id_responsavel_resgate,
    id_resgate,
    nome,
    papel,
    telefone
) VALUES
(1, 1, 'Rafael Lima', 'Voluntario responsavel', '(88) 99900-2001'),
(2, 2, 'Marina Costa', 'Coordenadora do resgate', '(88) 99900-2002'),
(3, 3, 'Joana Mendes', 'Pessoa que comunicou o resgate', '(88) 99900-2003')
ON CONFLICT DO NOTHING;

-- =========================================
-- 6. REENCONTROS
-- =========================================

INSERT INTO reencontro (
    id_reencontro,
    id_animal,
    nome_tutor_original,
    data_reencontro,
    documentacao
) VALUES
(1, 4, 'Pedro Nascimento', CURRENT_DATE - 25, 'Tutor identificado; termo de entrega registrado.')
ON CONFLICT DO NOTHING;

-- =========================================
-- 7. VETERINARIOS E VACINAS
-- =========================================

INSERT INTO veterinario (
    id_veterinario,
    nome,
    crmv,
    estado_crmv,
    telefone,
    email
) VALUES
(1, 'Dra. Ana Ribeiro', 'DEMO-001', 'CE', '(88) 99900-3001', 'ana.vet@example.com'),
(2, 'Dr. Paulo Mendes', 'DEMO-002', 'CE', '(88) 99900-3002', 'paulo.vet@example.com')
ON CONFLICT DO NOTHING;

INSERT INTO vacina (
    id_vacina,
    nome,
    descricao
) VALUES
(1, 'Antirrabica', 'Vacina contra a raiva.'),
(2, 'V8', 'Vacina polivalente para caes.'),
(3, 'V4', 'Vacina polivalente para gatos.')
ON CONFLICT DO NOTHING;

INSERT INTO aplicacao_vacina (
    id_aplicacao,
    id_animal,
    id_vacina,
    id_veterinario,
    data_aplicacao,
    proxima_dose
) VALUES
(1, 1, 2, 1, CURRENT_DATE - 10, CURRENT_DATE + 20),
(2, 1, 1, 1, CURRENT_DATE - 8, CURRENT_DATE + 357),
(3, 3, 2, 2, CURRENT_DATE - 40, NULL)
ON CONFLICT DO NOTHING;

-- =========================================
-- 8. MEDICAMENTOS
-- =========================================

INSERT INTO medicamento (
    id_medicamento,
    nome,
    descricao
) VALUES
(1, 'Antibiotico veterinario demonstrativo', 'Item ficticio para testes.'),
(2, 'Suplemento vitaminico demonstrativo', 'Item ficticio para testes.')
ON CONFLICT DO NOTHING;

INSERT INTO administracao_medicamento (
    id_administracao,
    id_animal,
    id_medicamento,
    id_veterinario,
    data_administracao,
    dosagem,
    observacoes
) VALUES
(1, 2, 1, 1, CURRENT_DATE - 3, 'Conforme prescricao', 'Registro demonstrativo.'),
(2, 2, 2, 1, CURRENT_DATE - 2, 'Conforme prescricao', 'Acompanhar evolucao.')
ON CONFLICT DO NOTHING;

-- =========================================
-- 9. RESPONSAVEIS TEMPORARIOS
-- =========================================

INSERT INTO responsavel_temporario (
    id_responsavel,
    nome,
    cpf,
    telefone,
    email
) VALUES
(1, 'Joana Mendes', '222.222.222-01', '(88) 99900-4001', 'joana.demo@example.com'),
(2, 'Felipe Santos', '222.222.222-02', '(88) 99900-4002', 'felipe.demo@example.com')
ON CONFLICT DO NOTHING;

INSERT INTO periodo_responsabilidade (
    id_periodo,
    id_animal,
    id_responsavel,
    data_inicio,
    data_fim
) VALUES
(1, 2, 1, CURRENT_DATE - 5, NULL),
(2, 6, 2, CURRENT_DATE - 18, CURRENT_DATE - 4)
ON CONFLICT DO NOTHING;

-- =========================================
-- 10. TRANSFERENCIAS
-- =========================================

INSERT INTO transferencia (
    id_transferencia,
    id_animal,
    id_abrigo_origem,
    id_abrigo_destino,
    data_transferencia,
    motivo
) VALUES
(1, 6, 1, 2, CURRENT_DATE - 3, 'Redistribuicao de vagas entre abrigos.')
ON CONFLICT DO NOTHING;

-- =========================================
-- 11. CONSULTAS VETERINARIAS
-- =========================================

INSERT INTO consulta_veterinaria (
    id_consulta,
    id_animal,
    id_veterinario,
    data_consulta,
    descricao,
    procedimento,
    observacoes
) VALUES
(1, 2, 1, CURRENT_DATE - 3, 'Avaliacao clinica inicial.', 'Exame clinico', 'Manter acompanhamento.'),
(2, 1, 2, CURRENT_DATE - 10, 'Avaliacao de rotina.', 'Exame clinico e vacinacao', 'Animal em boas condicoes.')
ON CONFLICT DO NOTHING;

-- =========================================
-- 12. OBITOS
-- =========================================

INSERT INTO obito (
    id_obito,
    id_animal,
    data_obito,
    causa,
    observacoes
) VALUES
(1, 5, CURRENT_DATE - 7, 'Causa natural (registro ficticio).', 'Registro demonstrativo; nao representa caso real.')
ON CONFLICT DO NOTHING;

-- =========================================
-- 13. HISTORICO DE STATUS
-- =========================================

INSERT INTO historico_status (
    id_historico,
    id_animal,
    status_anterior,
    status_novo,
    data_alteracao,
    motivo
) VALUES
(1, 1, NULL, 'em_acolhimento', CURRENT_TIMESTAMP - INTERVAL '60 days', 'Entrada no abrigo apos resgate.'),
(2, 1, 'em_acolhimento', 'disponivel', CURRENT_TIMESTAMP - INTERVAL '45 days', 'Liberado para adocao.'),
(3, 2, NULL, 'em_acolhimento', CURRENT_TIMESTAMP - INTERVAL '12 days', 'Entrada no abrigo apos resgate.'),
(4, 2, 'em_acolhimento', 'em_tratamento', CURRENT_TIMESTAMP - INTERVAL '10 days', 'Encaminhado para tratamento.'),
(5, 1, 'disponivel', 'em_processo_adocao', CURRENT_TIMESTAMP - INTERVAL '20 days', 'Solicitacao aprovada.'),
(6, 1, 'em_processo_adocao', 'adotado', CURRENT_TIMESTAMP - INTERVAL '15 days', 'Adocao concluida.'),
(7, 4, 'em_acolhimento', 'reunido_com_tutor', CURRENT_TIMESTAMP - INTERVAL '25 days', 'Tutor original localizado.'),
(8, 5, 'em_acolhimento', 'falecido', CURRENT_TIMESTAMP - INTERVAL '7 days', 'Obito registrado.')
ON CONFLICT DO NOTHING;

-- =========================================
-- 14. SINCRONIZACAO DAS SEQUENCIAS SERIAL
-- =========================================

DO $$
DECLARE r RECORD; maior BIGINT; seq TEXT;
BEGIN
  FOR r IN SELECT * FROM (VALUES
    ('organizacao','id_organizacao'),('usuario','id_usuario'),
    ('adotante','id_adotante'),('abrigo','id_abrigo'),('animal','id_animal'),
    ('solicitacao_adocao','id_solicitacao'),('adocao','id_adocao'),
    ('resgate','id_resgate'),('resgate_responsavel','id_responsavel_resgate'),
    ('reencontro','id_reencontro'),('veterinario','id_veterinario'),
    ('vacina','id_vacina'),('aplicacao_vacina','id_aplicacao'),
    ('medicamento','id_medicamento'),('administracao_medicamento','id_administracao'),
    ('responsavel_temporario','id_responsavel'),('periodo_responsabilidade','id_periodo'),
    ('transferencia','id_transferencia'),('consulta_veterinaria','id_consulta'),
    ('obito','id_obito'),('historico_status','id_historico')
  ) AS x(tabela,coluna)
  LOOP
    EXECUTE format('SELECT MAX(%I) FROM %I',r.coluna,r.tabela) INTO maior;
    seq := pg_get_serial_sequence('public.'||r.tabela,r.coluna);
    IF seq IS NOT NULL THEN
      IF maior IS NULL THEN PERFORM setval(seq,1,FALSE);
      ELSE PERFORM setval(seq,maior,TRUE);
      END IF;
    END IF;
  END LOOP;
END $$;

COMMIT;