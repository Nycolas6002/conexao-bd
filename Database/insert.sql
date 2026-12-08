
INSERT INTO organizacao
(nome, cnpj, email, telefone, endereco, ativa)
VALUES
('Anjos de Quatro Patas', '45.678.901/0001-23',
 'contato@anjos4patas.org.br', '(85) 3333-4000',
 'Av. Bezerra de Menezes, 420 - Fortaleza - CE', TRUE),

('Santuário Animal Cariri', '56.789.012/0001-34',
 'contato@santuariocariri.org.br', '(88) 3333-5000',
 'Rua São Pedro, 310 - Juazeiro do Norte - CE', TRUE);


INSERT INTO usuario
(nome, cpf, email, senha, tipo_perfil, data_nascimento, id_organizacao)
VALUES
('Beatriz Nogueira', '101.202.303-44',
 'beatriz@email.com', 'senha123', 'Representante de Organização',
 '1991-04-18', 4),

('Thiago Vasconcelos', '202.303.404-55',
 'thiago@email.com', 'senha123', 'Voluntário',
 '1998-09-30', 4),

('Camila Torres', '303.404.505-66',
 'camila.torres@email.com', 'senha123', 'Representante de Organização',
 '1986-12-03', 5),

('Diego Cavalcante', '404.505.606-77',
 'diego@email.com', 'senha123', 'Protetor Independente',
 '1994-07-14', NULL),

('Larissa Monteiro', '505.606.707-88',
 'larissa@email.com', 'senha123', 'Voluntário',
 '2001-01-25', 3);

INSERT INTO adotante
(nome, cpf, data_nascimento, email, telefone, espaco_disponivel)
VALUES
('Marcelo Barbosa', '606.707.808-99',
 '1985-03-11', 'marcelo@email.com',
 '(85) 99999-1005', 'Casa com quintal murado'),

('Patrícia Gomes', '707.808.909-00',
 '1997-08-29', 'patricia@email.com',
 '(85) 99999-1006', 'Apartamento telado'),

('Eduardo Teixeira', '808.909.010-11',
 '1982-11-19', 'eduardo@email.com',
 '(88) 99999-1007', 'Sítio cercado'),

('Vanessa Rocha', '909.010.121-22',
 '1996-05-04', 'vanessa@email.com',
 '(88) 99999-1008', 'Casa com área interna e externa'),

('Gustavo Pinto', '010.121.232-33',
 '1991-10-15', 'gustavo@email.com',
 '(85) 99999-1009', 'Apartamento amplo com varanda telada');



INSERT INTO abrigo
(nome, endereco, capacidade_maxima, contato, id_organizacao)
VALUES
('Recanto dos Anjos',
 'Rua Padre Cícero, 510 - Fortaleza - CE',
 60, '(85) 3333-4001', 4),

('Abrigo Cariri Esperança',
 'Av. Castelo Branco, 1200 - Juazeiro do Norte - CE',
 45, '(88) 3333-5001', 5);

INSERT INTO veterinario
(nome, crmv, uf_crmv, telefone, email, ativo)
VALUES
('Dr. Rafael Sampaio', '45678', 'CE',
 '(85) 98888-1004', 'rafael@vet.com', TRUE),

('Dra. Helena Farias', '56789', 'CE',
 '(88) 98888-1005', 'helena@vet.com', TRUE);


INSERT INTO catalogo_saude
(nome, tipo, fabricante, restricoes_uso, ativo)
VALUES
('Vermífugo Felino', 'Medicamento',
 'Pet Saúde', 'Dosagem conforme peso do gato', TRUE),

('Antipulgas e Carrapatos Oral', 'Medicamento',
 'Vet Farma', 'Não administrar em filhotes com menos de 8 semanas', TRUE),

('Vacina V8', 'Vacina',
 'Laboratório Vet', 'Indicada para cães em esquema inicial ou reforço', TRUE),

('Colírio Antibiótico Veterinário', 'Medicamento',
 'Animal Farma', 'Uso tópico ocular sob prescrição', TRUE);



INSERT INTO animal
(especie, raca, sexo, castrado, idade_aproximada,
 fotografia, situacao, estado_saude,
 id_abrigo, id_usuario_responsavel, id_organizacao_responsavel)
VALUES
('Gato', 'SRD (Sem Raça Definida)', 'Macho', TRUE,
 '3 anos', 'simba.jpg', 'disponível para adoção',
 'Saudável, vermifugado e vacinado', 4, 6, NULL),

('Cachorro', 'Pinscher', 'Fêmea', TRUE,
 '4 anos', 'nina.jpg', 'disponível para adoção',
 'Saudável e dócil', 2, NULL, 2),

('Gato', 'Maine Coon', 'Macho', FALSE,
 '8 meses', 'oliver.jpg', 'em tratamento',
 'Em tratamento de conjuntivite e desnutrição leve', 5, 8, NULL),

('Cachorro', 'Pastor Alemão', 'Macho', TRUE,
 '5 anos', 'zeus.jpg', 'adotado',
 'Saudável', NULL, 9, NULL),

('Cachorro', 'Beagle', 'Fêmea', TRUE,
 '2 anos', 'amora.jpg', 'disponível para adoção',
 'Saudável e castrada', 4, NULL, 4),

('Gato', 'Angorá', 'Fêmea', TRUE,
 '6 anos', 'mimi.jpg', 'resgatado',
 'Em observação após resgate', 5, 8, NULL),

('Cachorro', 'Dachshund', 'Macho', FALSE,
 '1 ano', 'tobias.jpg', 'em tratamento',
 'Recuperando-se de fratura na pata traseira', 1, 2, NULL),

('Gato', 'SRD (Sem Raça Definida)', 'Fêmea', FALSE,
 '2 anos', 'jade.jpg', 'falecido',
 'Óbito registrado após atropelamento', 4, NULL, 4);



INSERT INTO solicitacao_adocao
(id_adotante, id_animal, data_registro, situacao, observacoes)
VALUES
(5, 10, '2026-10-28', 'aprovada',
 'Quintal totalmente murado e aprovado na visita.'),

(6, 7, '2026-11-15', 'pendente',
 'Apartamento possui redes de proteção instaladas.'),

(7, 8, '2026-11-18', 'pendente',
 'Aguardando entrevista com a equipe do abrigo.'),

(8, 11, '2026-11-20', 'em análise',
 'Documentação enviada, aguardando validação.'),

(9, 7, '2026-11-14', 'recusada',
 'Candidato desistiu durante o processo.'),

(5, 8, '2026-11-22', 'pendente',
 'Interesse em adotar segundo animal para companhia.');


INSERT INTO historico_solicitacao_adocao
(id_solicitacao, situacao_anterior, nova_situacao, data_hora)
VALUES
(5, NULL, 'pendente', '2026-10-28 10:00:00'),
(5, 'pendente', 'aprovada', '2026-10-30 16:20:00'),
(6, NULL, 'pendente', '2026-11-15 11:10:00'),
(7, NULL, 'pendente', '2026-11-18 09:45:00'),
(8, 'pendente', 'em análise', '2026-11-21 14:00:00'),
(9, 'pendente', 'recusada', '2026-11-16 17:30:00'),
(10, NULL, 'pendente', '2026-11-22 13:15:00');


INSERT INTO adocao
(id_animal, id_adotante, id_solicitacao, data_adocao)
VALUES
(10, 5, 5, '2026-11-02');



INSERT INTO historico_situacao
(id_animal, situacao_anterior, nova_situacao, data_hora, observacoes)
VALUES
(7, 'resgatado', 'disponível para adoção',
 '2026-11-10 09:00:00', 'Liberado após protocolo vacinal completo.'),

(8, 'resgatado', 'disponível para adoção',
 '2026-11-12 14:30:00', 'Animal castrado e apto para adoção.'),

(9, 'resgatado', 'em tratamento',
 '2026-11-14 10:15:00', 'Iniciado tratamento ocular e nutricional.'),

(10, 'disponível para adoção', 'adotado',
 '2026-11-02 15:00:00', 'Termo de adoção assinado por Marcelo Barbosa.'),

(11, 'resgatado', 'disponível para adoção',
 '2026-11-16 11:00:00', 'Liberado para adoção após quarentena.'),

(13, 'resgatado', 'em tratamento',
 '2026-11-19 16:40:00', 'Imobilização e analgesia iniciadas.'),

(14, 'resgatado', 'em tratamento',
 '2026-11-05 08:20:00', 'Entrada em estado crítico após atropelamento.'),

(14, 'em tratamento', 'falecido',
 '2026-11-06 07:10:00', 'Não resistiu aos ferimentos internos.');


INSERT INTO resgate
(id_animal, endereco, data_resgate, responsaveis_envolvidos, condicoes_iniciais)
VALUES
(7, 'Av. Sargento Hermínio, 900 - Fortaleza - CE',
 '2026-11-01', 'Beatriz Nogueira e Thiago Vasconcelos',
 'Gato dócil encontrado dentro de caixa de papelão.'),

(8, 'Rua José de Alencar, 140 - Quixadá - CE',
 '2026-11-04', 'Mariana Costa',
 'Cadela encontrada vagando próximo à rodoviária.'),

(9, 'Av. Padre Cícero, 2100 - Juazeiro do Norte - CE',
 '2026-11-13', 'Camila Torres',
 'Filhote magro com secreção nos olhos.'),

(10, 'Rua Barão do Rio Branco, 750 - Fortaleza - CE',
 '2026-10-10', 'Diego Cavalcante',
 'Cão adulto abandonado amarrado a um poste.'),

(11, 'Rua 13 de Maio, 320 - Fortaleza - CE',
 '2026-11-05', 'Beatriz Nogueira',
 'Cadela saudável encontrada perdida sem identificação.'),

(12, 'Rua São José, 500 - Juazeiro do Norte - CE',
 '2026-11-25', 'Camila Torres',
 'Gata assustada resgatada de telhado.'),

(13, 'Av. Beira Mar, 1500 - Fortaleza - CE',
 '2026-11-18', 'Carlos Mendes e Thiago Vasconcelos',
 'Cão mancando bastante da pata traseira direita.'),

(14, 'Av. Mister Hull, 3400 - Fortaleza - CE',
 '2026-11-05', 'Beatriz Nogueira',
 'Gata resgatada da via após atropelamento.');


INSERT INTO vacinacao
(id_animal, id_item, data_aplicacao, data_proxima_dose, aplicador)
VALUES
(7, 1, '2026-11-09', '2027-11-09', 'Dr. Rafael Sampaio'),
(7, 3, '2026-11-09', '2027-11-09', 'Dr. Rafael Sampaio'),
(8, 1, '2026-11-11', '2027-11-11', 'Dr. João Pedro'),
(8, 9, '2026-11-11', '2026-12-11', 'Dr. João Pedro'),
(10, 2, '2026-10-20', '2027-10-20', 'Dra. Camila Ribeiro'),
(11, 1, '2026-11-15', '2027-11-15', 'Dr. Rafael Sampaio');



INSERT INTO medicamento_administrado
(id_animal, id_item, dosagem, frequencia, data_inicio, data_termino)
VALUES
(7, 7, '1 comprimido', 'Dose única', '2026-11-02', '2026-11-02'),
(8, 8, '1 tablete mastigável', 'Dose única', '2026-11-05', '2026-11-05'),
(9, 10, '2 gotas em cada olho', 'A cada 8 horas', '2026-11-14', '2026-11-24'),
(9, 7, '1/2 comprimido', 'Dose única', '2026-11-14', '2026-11-14'),
(13, 6, '2 ml', 'Uma vez ao dia', '2026-11-19', '2026-11-26'),
(14, 6, '1,5 ml', 'A cada 12 horas', '2026-11-05', '2026-11-06');


INSERT INTO responsavel_temporario
(id_animal, id_adotante, id_organizacao, data_inicio, data_encerramento)
VALUES
(7, 6, NULL, '2026-11-02', '2026-11-10'),
(9, NULL, 5, '2026-11-13', NULL),
(11, 9, NULL, '2026-11-06', '2026-11-16'),
(13, NULL, 4, '2026-11-18', NULL);



INSERT INTO transferencia
(id_animal, id_abrigo_origem, id_abrigo_destino,
 responsavel_origem, responsavel_destino, data_transferencia)
VALUES
(11, 1, 4, 'Ana Paula Souza', 'Beatriz Nogueira', '2026-11-16'),
(13, 4, 1, 'Thiago Vasconcelos', 'Carlos Mendes', '2026-11-19'),
(8, 3, 2, 'Larissa Monteiro', 'Mariana Costa', '2026-11-08');



INSERT INTO atendimento_veterinario
(id_animal, id_veterinario, data_atendimento,
 motivo, avaliacao_clinica, diagnostico)
VALUES
(7, 4, '2026-11-09',
 'Check-up e imunização',
 'Mucosas coradas, peso ideal e sem parasitas.',
 'Animal saudável.'),

(8, 2, '2026-11-11',
 'Avaliação pré-adoção',
 'Bom estado geral, já castrada.',
 'Apta para adoção.'),

(9, 5, '2026-11-14',
 'Infecção ocular e baixo peso',
 'Hiperemia conjuntival bilateral e desidratação leve.',
 'Conjuntivite bacteriana e desnutrição leve.'),

(10, 1, '2026-10-20',
 'Avaliação antes da adoção',
 'Cão vigoroso, exames laboratoriais normais.',
 'Apto para adoção.'),

(13, 4, '2026-11-19',
 'Claudicação aguda em membro posterior',
 'Dor à palpação e edema no fêmur direito.',
 'Fratura fechada em membro posterior direito.'),

(14, 4, '2026-11-05',
 'Emergência por trauma automobilístico',
 'Hipotermia, choque hipovolêmico e hemorragia interna.',
 'Politraumatismo grave.');



INSERT INTO procedimento
(id_atendimento, tipo, descricao)
VALUES
(5, 'Vacinação', 'Aplicação de antirrábica e tríplice felina.'),
(6, 'Exame clínico', 'Triagem clínica completa para adoção.'),
(7, 'Limpeza ocular e prescrição', 'Higienização com soro fisiológico e início de colírio antibiótico.'),
(8, 'Exame clínico', 'Avaliação geral e reforço vacinal V10.'),
(9, 'Radiografia e imobilização', 'Raio-X do membro posterior e colocação de tala.'),
(10, 'Atendimento de emergência', 'Fluidoterapia intravenosa e estabilização térmica.'),
(10, 'Ultrassonografia FAST', 'Avaliação rápida de hemorragia abdominal.');


INSERT INTO reencontro
(id_animal, nome_tutor_original, data_evento, documentacao_evidencia)
VALUES
(12, 'Sônia Maria Duarte', '2026-11-27',
 'Carteira de vacinação antiga com número de microchip e fotos.');



INSERT INTO obito
(id_animal, data_obito, causa_mortis, responsavel_registro)
VALUES
(14, '2026-11-06',
 'Choque hipovolêmico e hemorragia interna decorrentes de atropelamento.',
 'Dr. Rafael Sampaio');