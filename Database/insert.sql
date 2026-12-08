
-- =====================================================
-- POVOAMENTO DO BANCO: PROTECAO ANIMAL
-- =====================================================


-- =====================================================
-- 1. ORGANIZACAO
-- =====================================================

INSERT INTO organizacao
(nome, cnpj, email, telefone, endereco, ativa)
VALUES
('Amigos dos Animais', '12.345.678/0001-90',
 'contato@amigos.org.br', '(85) 3333-1000',
 'Rua das Flores, 100 - Fortaleza - CE', TRUE),

('Patinhas Felizes', '23.456.789/0001-01',
 'contato@patinhas.org.br', '(85) 3333-2000',
 'Avenida Central, 250 - Quixadá - CE', TRUE),

('Vida Animal', '34.567.890/0001-12',
 'contato@vidaanimal.org.br', '(88) 3333-3000',
 'Rua Principal, 80 - Sobral - CE', TRUE);


-- =====================================================
-- 2. USUARIO
-- =====================================================

INSERT INTO usuario
(nome, cpf, email, senha, tipo_perfil, data_nascimento, id_organizacao)
VALUES
('Carlos Mendes', '111.111.111-11',
 'carlos@email.com', 'senha123', 'Administrador',
 '1990-05-10', 1),

('Ana Paula Souza', '222.222.222-22',
 'ana@email.com', 'senha123', 'Representante de Organização',
 '1988-03-15', 1),

('Pedro Henrique', '333.333.333-33',
 'pedro@email.com', 'senha123', 'Protetor Independente',
 '1995-08-20', NULL),

('Mariana Costa', '444.444.444-44',
 'mariana@email.com', 'senha123', 'Representante de Organização',
 '1992-11-25', 2),

('Lucas Ferreira', '555.555.555-55',
 'lucas@email.com', 'senha123', 'Voluntário',
 '2000-02-12', 2);


-- =====================================================
-- 3. ADOTANTE
-- =====================================================

INSERT INTO adotante
(nome, cpf, data_nascimento, email, telefone, espaco_disponivel)
VALUES
('Roberto Almeida', '666.666.666-66',
 '1990-04-12', 'roberto@email.com',
 '(85) 99999-1001', 'Casa com quintal amplo'),

('Fernanda Lima', '777.777.777-77',
 '1995-09-22', 'fernanda@email.com',
 '(85) 99999-1002', 'Apartamento com varanda'),

('Juliana Martins', '888.888.888-88',
 '1987-06-18', 'juliana@email.com',
 '(88) 99999-1003', 'Casa com área externa'),

('Rafael Oliveira', '999.999.999-99',
 '1993-12-05', 'rafael@email.com',
 '(85) 99999-1004', 'Casa com quintal');


-- =====================================================
-- 4. ABRIGO
-- =====================================================

INSERT INTO abrigo
(nome, endereco, capacidade_maxima, contato, id_organizacao)
VALUES
('Abrigo Central',
 'Rua das Flores, 150 - Fortaleza - CE',
 50, '(85) 3333-1001', 1),

('Lar dos Bichos',
 'Avenida Central, 300 - Quixadá - CE',
 35, '(85) 3333-2001', 2),

('Abrigo Vida Nova',
 'Rua Principal, 90 - Sobral - CE',
 40, '(88) 3333-3001', 3);


-- =====================================================
-- 5. VETERINARIO
-- =====================================================

INSERT INTO veterinario
(nome, crmv, uf_crmv, telefone, email, ativo)
VALUES
('Dra. Camila Ribeiro', '12345', 'CE',
 '(85) 98888-1001', 'camila@vet.com', TRUE),

('Dr. João Pedro', '23456', 'CE',
 '(85) 98888-1002', 'joao@vet.com', TRUE),

('Dra. Mariana Alves', '34567', 'CE',
 '(88) 98888-1003', 'mariana@vet.com', TRUE);


-- =====================================================
-- 6. CATALOGO_SAUDE
-- =====================================================

INSERT INTO catalogo_saude
(nome, tipo, fabricante, restricoes_uso, ativo)
VALUES
('Vacina Antirrábica', 'Vacina',
 'Laboratório Vet', 'Aplicação conforme orientação veterinária', TRUE),

('Vacina V10', 'Vacina',
 'Laboratório Animal', 'Indicada para cães', TRUE),

('Vacina Tríplice Felina', 'Vacina',
 'Laboratório Pet', 'Indicada para gatos', TRUE),

('Vermífugo Canino', 'Medicamento',
 'Vet Farma', 'Dosagem conforme peso do animal', TRUE),

('Antibiótico Veterinário', 'Medicamento',
 'Animal Farma', 'Utilizar sob prescrição veterinária', TRUE),

('Anti-inflamatório Veterinário', 'Medicamento',
 'Pet Saúde', 'Utilizar sob orientação veterinária', TRUE);


-- =====================================================
-- 7. ANIMAL
-- =====================================================

INSERT INTO animal
(especie, raca, sexo, castrado, idade_aproximada,
 fotografia, situacao, estado_saude,
 id_abrigo, id_usuario_responsavel, id_organizacao_responsavel)
VALUES
('Cachorro', 'Vira-lata', 'Macho', TRUE,
 '2 anos', 'rex.jpg', 'disponível para adoção',
 'Saudável e vacinado', 1, 2, NULL),

('Gato', 'Siamês', 'Fêmea', FALSE,
 '1 ano', 'luna.jpg', 'em tratamento',
 'Em recuperação de infecção', 2, 4, NULL),

('Cachorro', 'Labrador', 'Macho', TRUE,
 '3 anos', 'thor.jpg', 'adotado',
 'Saudável', NULL, 1, NULL),

('Gato', 'Persa', 'Fêmea', FALSE,
 '4 anos', 'mel.jpg', 'falecido',
 'Óbito registrado', 3, NULL, 3),

('Cachorro', 'Poodle', 'Macho', TRUE,
 '5 anos', 'bobby.jpg', 'resgatado',
 'Em boas condições de saúde', 1, 3, NULL),

('Cachorro', 'Golden Retriever', 'Fêmea', TRUE,
 '2 anos', 'belinha.jpg', 'adotado',
 'Saudável e vacinada', NULL, NULL, 2);


-- =====================================================
-- 8. SOLICITACAO_ADOCAO
-- =====================================================

INSERT INTO solicitacao_adocao
(id_adotante, id_animal, data_registro, situacao, observacoes)
VALUES
(1, 1, '2026-11-10', 'pendente',
 'Interessado em adotar o animal.'),

(2, 3, '2026-10-15', 'aprovada',
 'Adotante aprovado após avaliação.'),

(3, 2, '2026-11-12', 'recusada',
 'Solicitação recusada após avaliação.'),

(4, 6, '2026-10-20', 'aprovada',
 'Adotante aprovado para adoção.');


-- =====================================================
-- 9. HISTORICO_SOLICITACAO_ADOCAO
-- =====================================================

INSERT INTO historico_solicitacao_adocao
(id_solicitacao, situacao_anterior, nova_situacao, data_hora)
VALUES
(1, NULL, 'pendente', '2026-11-10 09:30:00'),

(2, 'pendente', 'aprovada', '2026-10-16 14:00:00'),

(3, NULL, 'recusada', '2026-11-13 10:00:00'),

(4, 'pendente', 'aprovada', '2026-10-21 15:30:00');


-- =====================================================
-- 10. ADOCAO
-- =====================================================

INSERT INTO adocao
(id_animal, id_adotante, id_solicitacao, data_adocao)
VALUES
(3, 2, 2, '2026-10-18'),

(6, 4, 4, '2026-10-25');


-- =====================================================
-- 11. HISTORICO_SITUACAO
-- =====================================================

INSERT INTO historico_situacao
(id_animal, situacao_anterior, nova_situacao, data_hora, observacoes)
VALUES
(1, 'resgatado', 'disponível para adoção',
 '2026-11-05 10:00:00', 'Animal liberado para adoção.'),

(2, 'resgatado', 'em tratamento',
 '2026-11-06 11:30:00', 'Início do tratamento veterinário.'),

(3, 'disponível para adoção', 'adotado',
 '2026-10-18 16:00:00', 'Adoção concluída.'),

(4, 'em tratamento', 'falecido',
 '2026-10-12 08:00:00', 'Óbito registrado.'),

(6, 'disponível para adoção', 'adotado',
 '2026-10-25 14:00:00', 'Adoção concluída.');


-- =====================================================
-- 12. RESGATE
-- =====================================================

INSERT INTO resgate
(id_animal, endereco, data_resgate, responsaveis_envolvidos, condicoes_iniciais)
VALUES
(1, 'Rua das Palmeiras, 100 - Fortaleza - CE',
 '2026-11-01', 'Carlos Mendes e Ana Paula Souza',
 'Animal encontrado abandonado, mas sem ferimentos.'),

(2, 'Avenida Central, 200 - Quixadá - CE',
 '2026-11-03', 'Mariana Costa e Lucas Ferreira',
 'Animal apresentava sinais de infecção.'),

(3, 'Rua do Comércio, 50 - Fortaleza - CE',
 '2026-09-20', 'Pedro Henrique',
 'Animal encontrado em situação de abandono.'),

(4, 'Rua São José, 80 - Sobral - CE',
 '2026-10-01', 'Mariana Alves',
 'Animal encontrado com problemas de saúde.'),

(5, 'Rua das Acácias, 40 - Fortaleza - CE',
 '2026-10-15', 'Pedro Henrique e Carlos Mendes',
 'Animal encontrado próximo a uma praça.');


-- =====================================================
-- 13. VACINACAO
-- =====================================================

INSERT INTO vacinacao
(id_animal, id_item, data_aplicacao, data_proxima_dose, aplicador)
VALUES
(1, 1, '2026-11-05', '2027-11-05',
 'Dra. Camila Ribeiro'),

(1, 2, '2026-11-05', '2027-11-05',
 'Dra. Camila Ribeiro'),

(2, 3, '2026-11-08', '2026-12-08',
 'Dr. João Pedro'),

(3, 1, '2026-09-25', NULL,
 'Dra. Camila Ribeiro'),

(6, 2, '2026-10-10', '2027-10-10',
 'Dra. Mariana Alves');


-- =====================================================
-- 14. MEDICAMENTO_ADMINISTRADO
-- =====================================================

INSERT INTO medicamento_administrado
(id_animal, id_item, dosagem, frequencia, data_inicio, data_termino)
VALUES
(2, 4, '5 ml', 'Uma vez ao dia',
 '2026-11-06', '2026-11-13'),

(2, 5, '2 ml', 'A cada 12 horas',
 '2026-11-06', '2026-11-12'),

(4, 6, '1 ml', 'Uma vez ao dia',
 '2026-10-05', '2026-10-10'),

(5, 4, '3 ml', 'Uma vez ao dia',
 '2026-10-16', '2026-10-23');


-- =====================================================
-- 15. RESPONSAVEL_TEMPORARIO
-- =====================================================

INSERT INTO responsavel_temporario
(id_animal, id_adotante, id_organizacao, data_inicio, data_encerramento)
VALUES
(5, 1, NULL, '2026-10-20', '2026-11-05'),

(1, NULL, 1, '2026-11-01', NULL),

(2, NULL, 2, '2026-11-03', NULL);


-- =====================================================
-- 16. TRANSFERENCIA
-- =====================================================

INSERT INTO transferencia
(id_animal, id_abrigo_origem, id_abrigo_destino,
 responsavel_origem, responsavel_destino, data_transferencia)
VALUES
(2, 1, 2, 'Carlos Mendes', 'Mariana Costa',
 '2026-11-03'),

(5, 3, 1, 'Mariana Costa', 'Pedro Henrique',
 '2026-10-18'),

(1, 2, 1, 'Lucas Ferreira', 'Ana Paula Souza',
 '2026-11-02');


-- =====================================================
-- 17. ATENDIMENTO_VETERINARIO
-- =====================================================

INSERT INTO atendimento_veterinario
(id_animal, id_veterinario, data_atendimento,
 motivo, avaliacao_clinica, diagnostico)
VALUES
(1, 1, '2026-11-05',
 'Avaliação de rotina',
 'Animal em boas condições físicas.',
 'Animal saudável.'),

(2, 2, '2026-11-06',
 'Problemas de saúde',
 'Apresentava sinais de infecção.',
 'Infecção em tratamento.'),

(3, 1, '2026-09-25',
 'Avaliação antes da adoção',
 'Animal saudável e ativo.',
 'Apto para adoção.'),

(4, 3, '2026-10-10',
 'Complicações de saúde',
 'Quadro clínico grave.',
 'Complicações clínicas.');

 
-- =====================================================
-- 18. PROCEDIMENTO
-- =====================================================

INSERT INTO procedimento
(id_atendimento, tipo, descricao)
VALUES
(1, 'Exame clínico',
 'Avaliação geral do estado de saúde.'),

(1, 'Vacinação',
 'Aplicação de vacina antirrábica.'),

(2, 'Tratamento medicamentoso',
 'Administração de medicamentos para infecção.'),

(3, 'Exame clínico',
 'Avaliação das condições de saúde antes da adoção.'),

(4, 'Atendimento de emergência',
 'Procedimentos realizados durante atendimento de emergência.');


-- =====================================================
-- 19. REENCONTRO
-- =====================================================

INSERT INTO reencontro
(id_animal, nome_tutor_original, data_evento, documentacao_evidencia)
VALUES
(5, 'Antônio Ferreira', '2026-11-06',
 'Fotografias antigas e documentos apresentados pelo tutor.');


-- =====================================================
-- 20. OBITO
-- =====================================================

INSERT INTO obito
(id_animal, data_obito, causa_mortis, responsavel_registro)
VALUES
(4, '2026-10-12',
 'Complicações decorrentes de problemas de saúde.',
 'Dra. Mariana Alves');

