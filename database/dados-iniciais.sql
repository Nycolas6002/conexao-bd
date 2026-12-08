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
NSERT INTO vacinacao
(id_vacinacao, id_animal, id_item, data_aplicacao, data_proxima_dose, aplicador)
VALUES
(1, 1, 1, '2025-01-20', NULL, 'Dra. Camila Ribeiro'),
(2, 1, 2, '2025-01-20', '2026-01-20', 'Dra. Camila Ribeiro'),
(3, 2, 3, '2025-02-20', '2026-02-20', 'Dr. Felipe Andrade'),
(4, 2, 1, '2025-02-20', NULL, 'Dr. Felipe Andrade'),
(5, 6, 2, '2025-03-18', '2026-03-18', 'Dra. Camila Ribeiro');