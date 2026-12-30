USE federacao;

-- 1. Tipos de categoria (apenas Profissional e Amador)
INSERT INTO tipo (id_tipo, descricao) VALUES
(1, 'Profissional'),
(2, 'Amador');

-- 2. Patrocinadores
INSERT INTO patrocinador (cnpj_patrocinador, nome) VALUES
('11111111000101', 'Banco Nacional'),
('22222222000102', 'Esportes Max'),
('33333333000103', 'Energia Vital'),
('44444444000199', 'Supermercados Nordeste'),
('55555555000188', 'Construtora Horizonte'),
('66666666000177', 'Telecom Bahia'),
('77777777000166', 'Bebidas Tropical'),
('88888888000155', 'Auto Peças Recôncavo'),
('99999999000144', 'Farmácias Popular Sul'),
('10101010000133', 'Transportadora Chapada');

-- 3. Cores (AUTO_INCREMENT: 1=Branco, 2=Preto, 3=Vermelho, 4=Azul, 5=Amarelo, 6=Verde, 7=Grená, 8=Dourado, 9=Laranja, 10=Cinza)
INSERT INTO cor (nome, descricao) VALUES
('Branco', 'Branco neve'),
('Preto', 'Preto fosco'),
('Vermelho', 'Vermelho carmim'),
('Azul', 'Azul marinho'),
('Amarelo', 'Amarelo ouro'),
('Verde', 'Verde esmeralda'),
('Grená', 'Grená tradicional'),
('Dourado', 'Dourado metálico'),
('Laranja', 'Laranja vibrante'),
('Cinza', 'Cinza chumbo');

-- 4. Jogadores
INSERT INTO jogador (cpf_jogador, nome) VALUES
('10101010101', 'Carlos Silva'),
('20202020202', 'Lucas Mendes'),
('30303030303', 'Rafael Costa'),
('40404040404', 'Bruno Oliveira'),
('50505050501', 'Gabriel Santos'),
('60606060602', 'Matheus Almeida'),
('70707070703', 'Thiago Pereira'),
('80808080804', 'Diego Souza'),
('90909090905', 'Felipe Rocha'),
('11223344556', 'André Lima'),
('22334455667', 'Gustavo Nogueira'),
('33445566778', 'Vinícius Cardoso'),
('44556677889', 'Rodrigo Martins'),
('55667788990', 'Leonardo Ferreira'),
('66778899001', 'Eduardo Ribeiro'),
('77889900112', 'Caio Teixeira'),
('88990011223', 'Pedro Henrique'),
('99001122334', 'João Victor'),
('12131415161', 'Daniel Barros'),
('23242526272', 'Samuel Correia'),
('34353637383', 'Igor Cavalcanti'),
('45464748494', 'Murilo Andrade'),
('56575859606', 'Alan Monteiro'),
('67686970717', 'Luan Tavares');

-- 5. Posições
INSERT INTO posicao (sigla_posicao, nome) VALUES
('GOL', 'Goleiro'),
('ZAG', 'Zagueiro'),
('LAT', 'Lateral'),
('VOL', 'Volante'),
('MEI', 'Meio-campista'),
('ATA', 'Atacante');

-- 6. Federação (apenas uma)
INSERT INTO federacao (cnpj_federacao, nome) VALUES
('99999999000199', 'Federação Baiana de Futebol');

-- 7. Árbitros
INSERT INTO arbitro (rg_arbitro, nome) VALUES
('123456789', 'Roberto Almeida'),
('987654321', 'Fernando Souza'),
('456789123', 'Marcelo Vasconcelos'),
('789123456', 'Cláudio Santana'),
('321654987', 'Juliana Moreira'),
('654987321', 'Ricardo Borges'),
('147258369', 'Paulo Henrique'),
('963852741', 'Camila Dantas');

-- 8. Habilitações de arbitragem
INSERT INTO habilitacao (tipo_habilitacao, nome, descricao) VALUES
(1, 'Árbitro Principal', 'Habilitado para apitar em campo'),
(2, 'Árbitro Assistente', 'Habilitado para atuar como bandeirinha'),
(3, 'Árbitro de Vídeo (VAR)', 'Habilitado para operação do VAR'),
(4, 'Quarto Árbitro', 'Habilitado para controle de substituições e área técnica');

-- 9. Times (1 = Profissional, 2 = Amador)
INSERT INTO time (cnpj_time, nome, cidade, ano, id_tipo) VALUES
('44444444000104', 'Esporte Clube Bahia', 'Salvador', '1931', 1),
('55555555000105', 'Esporte Clube Vitória', 'Salvador', '1899', 1),
('66666666000106', 'Atlético de Alagoinhas', 'Alagoinhas', '1970', 1),
('77777777000107', 'Associação Desportiva Bahia de Feira', 'Feira de Santana', '1937', 1),
('88888888000108', 'Sociedade Desportiva Juazeirense', 'Juazeiro', '2006', 1),
('12121212000112', 'Itabuna Esporte Clube', 'Itabuna', '1967', 1),
('13131313000113', 'Esporte Clube Jacuipense', 'Riachão do Jacuípe', '1965', 1),
('14141414000114', 'Galícia Esporte Clube', 'Salvador', '1933', 2),
('15151515000115', 'Botafogo Sport Club', 'Senhor do Bonfim', '1919', 2),
('16161616000116', 'Fluminense de Feira Futebol Clube', 'Feira de Santana', '1941', 2),
('17171717000117', 'Catuense Futebol', 'Catu', '1974', 2);

-- 10. Diretores
INSERT INTO diretor (cpf_diretor, nome, sobre, cnpj_time) VALUES
('50505050505', 'Marcos Antônio', 'Diretor de Futebol Profissional', '44444444000104'),
('60606060606', 'Paulo Ricardo', 'Diretor Executivo', '55555555000105'),
('70707070707', 'Sérgio Mendes', 'Presidente Executivo', '66666666000106'),
('80808080808', 'Antônio Carlos', 'Diretor de Operações', '77777777000107'),
('90909090909', 'Henrique Batista', 'Diretor Administrativo', '88888888000108'),
('10203040506', 'Renata Vasconcelos', 'Diretora de Futebol', '12121212000112'),
('20304050607', 'Jorge Luiz', 'Supervisor Geral', '13131313000113'),
('30405060708', 'Fábio Menezes', 'Coordenador Amador', '14141414000114'),
('40506070809', 'Cláudia Regina', 'Diretora Financeira', '15151515000115'),
('50607080910', 'Marcelo Guedes', 'Diretor Esportivo', '16161616000116');

-- 11. Uniformes
INSERT INTO uniforme (num_uniforme, descricao, cnpj_time) VALUES
(1, 'Uniforme Titular - Tricolor', '44444444000104'),
(2, 'Uniforme Reserva - Branco', '44444444000104'),
(3, 'Uniforme III - Dourado e Azul', '44444444000104'),
(1, 'Uniforme Titular - Rubro-Negro', '55555555000105'),
(2, 'Uniforme Reserva - Branco e Vermelho', '55555555000105'),
(1, 'Uniforme Titular - Carcará Preto e Amarelo', '66666666000106'),
(1, 'Uniforme Titular - Tremendão Azul e Branco', '77777777000107'),
(1, 'Uniforme Titular - Cancão Verde e Amarelo', '88888888000108'),
(1, 'Uniforme Titular - Dragão Azul e Branco', '12121212000112'),
(1, 'Uniforme Titular - Leão Grená e Branco', '13131313000113'),
(1, 'Uniforme Titular - Azul e Branco', '14141414000114'),
(1, 'Uniforme Titular - Alvinegro', '15151515000115'),
(1, 'Uniforme Titular - Tricolor do Sertão', '16161616000116'),
(1, 'Uniforme Titular - Verde e Branco', '17171717000117');

-- 12. Campeonatos (todos vinculados à federação 99999999000199)
INSERT INTO campeonato (sigla_campeonato, nome, edicao_campeonato, cnpj_federacao) VALUES
('BAIANO', 'Campeonato Baiano', 2026, '99999999000199'),
('BAIANO', 'Campeonato Baiano', 2025, '99999999000199'),
('COPANE', 'Copa do Nordeste', 2026, '99999999000199'),
('COPAGOV', 'Copa Governador do Estado', 2026, '99999999000199'),
('AMADOR', 'Campeonato Baiano Amador', 2026, '99999999000199');

-- 13. Time x Patrocinador
INSERT INTO time_patrocinador (cnpj_time, cnpj_patrocinador) VALUES
('44444444000104', '11111111000101'),
('44444444000104', '22222222000102'),
('44444444000104', '66666666000177'),
('55555555000105', '11111111000101'),
('55555555000105', '55555555000188'),
('66666666000106', '33333333000103'),
('77777777000107', '44444444000199'),
('88888888000108', '77777777000166'),
('12121212000112', '33333333000103'),
('13131313000113', '44444444000199'),
('14141414000114', '88888888000155'),
('15151515000115', '99999999000144'),
('16161616000116', '10101010000133'),
('17171717000117', '88888888000155');

-- 14. Uniforme x Cor (1=Branco, 2=Preto, 3=Vermelho, 4=Azul, 5=Amarelo, 6=Verde, 7=Grená, 8=Dourado, 9=Laranja, 10=Cinza)
INSERT INTO uniforme_cor (num_uniforme, cnpj_time, id_cor) VALUES
(1, '44444444000104', 1),
(1, '44444444000104', 3),
(1, '44444444000104', 4),
(2, '44444444000104', 1),
(3, '44444444000104', 4),
(3, '44444444000104', 8),
(1, '55555555000105', 2),
(1, '55555555000105', 3),
(2, '55555555000105', 1),
(2, '55555555000105', 3),
(1, '66666666000106', 2),
(1, '66666666000106', 5),
(1, '77777777000107', 1),
(1, '77777777000107', 4),
(1, '88888888000108', 5),
(1, '88888888000108', 6),
(1, '12121212000112', 1),
(1, '12121212000112', 4),
(1, '13131313000113', 1),
(1, '13131313000113', 7),
(1, '14141414000114', 1),
(1, '14141414000114', 4),
(1, '15151515000115', 1),
(1, '15151515000115', 2),
(1, '16161616000116', 1),
(1, '16161616000116', 3),
(1, '16161616000116', 6),
(1, '17171717000117', 1),
(1, '17171717000117', 6);

-- 15. Time x Jogador
INSERT INTO time_jogador (cnpj_time, cpf_jogador) VALUES
('44444444000104', '10101010101'),
('44444444000104', '20202020202'),
('44444444000104', '50505050501'),
('55555555000105', '30303030303'),
('55555555000105', '40404040404'),
('55555555000105', '60606060602'),
('66666666000106', '70707070703'),
('66666666000106', '80808080804'),
('77777777000107', '90909090905'),
('77777777000107', '11223344556'),
('88888888000108', '22334455667'),
('88888888000108', '33445566778'),
('12121212000112', '44556677889'),
('12121212000112', '55667788990'),
('13131313000113', '66778899001'),
('13131313000113', '77889900112'),
('14141414000114', '88990011223'),
('14141414000114', '99001122334'),
('15151515000115', '12131415161'),
('15151515000115', '23242526272'),
('16161616000116', '34353637383'),
('16161616000116', '45464748494'),
('17171717000117', '56575859606'),
('17171717000117', '67686970717');

-- 16. Jogador x Posição
INSERT INTO jogador_posicao (cpf_jogador, sigla_posicao) VALUES
('10101010101', 'ATA'),
('10101010101', 'MEI'),
('20202020202', 'GOL'),
('30303030303', 'ZAG'),
('40404040404', 'ATA'),
('50505050501', 'LAT'),
('60606060602', 'VOL'),
('70707070703', 'GOL'),
('80808080804', 'MEI'),
('90909090905', 'ATA'),
('11223344556', 'ZAG'),
('22334455667', 'VOL'),
('33445566778', 'ATA'),
('44556677889', 'MEI'),
('55667788990', 'LAT'),
('66778899001', 'GOL'),
('77889900112', 'ZAG'),
('88990011223', 'ATA'),
('99001122334', 'VOL'),
('12131415161', 'MEI'),
('23242526272', 'ZAG'),
('34353637383', 'ATA'),
('45464748494', 'LAT'),
('56575859606', 'GOL'),
('67686970717', 'MEI');

-- 17. Árbitro x Habilitação
INSERT INTO arbitro_habilitacao (rg_arbitro, tipo_habilitacao) VALUES
('123456789', 1),
('123456789', 3),
('987654321', 2),
('456789123', 1),
('456789123', 4),
('789123456', 2),
('321654987', 1),
('321654987', 3),
('654987321', 4),
('147258369', 1),
('147258369', 2),
('963852741', 2),
('963852741', 4);

-- 18. Partidas
INSERT INTO partida (num_partida, data, local, sigla_campeonato, edicao_campeonato, rg_arbitro, cnpj_time_visitante, cnpj_time_mandante) VALUES
(1, '2026-02-15', 'Arena Fonte Nova', 'BAIANO', 2026, '123456789', '55555555000105', '44444444000104'),
(2, '2026-03-01', 'Estádio Barradão', 'BAIANO', 2026, '123456789', '66666666000106', '55555555000105'),
(3, '2026-03-08', 'Arena Cajueiro', 'BAIANO', 2026, '456789123', '88888888000108', '77777777000107'),
(4, '2026-03-15', 'Estádio Luiz Viana Filho', 'BAIANO', 2026, '321654987', '13131313000113', '12121212000112'),
(5, '2026-03-22', 'Estádio Antônio Carneiro', 'BAIANO', 2026, '456789123', '44444444000104', '66666666000106'),
(6, '2026-04-05', 'Estádio Adauto Moraes', 'BAIANO', 2026, '321654987', '55555555000105', '88888888000108'),
(1, '2026-04-12', 'Arena Fonte Nova', 'COPANE', 2026, '123456789', '77777777000107', '44444444000104'),
(2, '2026-04-19', 'Estádio Barradão', 'COPANE', 2026, '456789123', '12121212000112', '55555555000105'),
(1, '2026-05-03', 'Parque Santiago', 'AMADOR', 2026, '147258369', '15151515000115', '14141414000114'),
(2, '2026-05-10', 'Estádio Joia da Princesa', 'AMADOR', 2026, '147258369', '17171717000117', '16161616000116'),
(3, '2026-05-17', 'Estádio Pedro Amorim', 'AMADOR', 2026, '321654987', '16161616000116', '15151515000115'),
(4, '2026-05-24', 'Estádio Antônio Pena', 'AMADOR', 2026, '123456789', '14141414000114', '17171717000117');

-- 19. Partida x Jogador (Estatísticas)
INSERT INTO partida_jogador (num_partida, sigla_campeonato, edicao_campeonato, cpf_jogador, gols_prol, gols_contra) VALUES
(1, 'BAIANO', 2026, '10101010101', 2, 0),
(1, 'BAIANO', 2026, '20202020202', 0, 0),
(1, 'BAIANO', 2026, '40404040404', 1, 0),
(2, 'BAIANO', 2026, '30303030303', 0, 1),
(2, 'BAIANO', 2026, '60606060602', 2, 0),
(2, 'BAIANO', 2026, '80808080804', 1, 0),
(3, 'BAIANO', 2026, '90909090905', 1, 0),
(3, 'BAIANO', 2026, '33445566778', 1, 0),
(4, 'BAIANO', 2026, '44556677889', 2, 0),
(4, 'BAIANO', 2026, '77889900112', 0, 1),
(5, 'BAIANO', 2026, '50505050501', 1, 0),
(5, 'BAIANO', 2026, '10101010101', 1, 0),
(6, 'BAIANO', 2026, '40404040404', 2, 0),
(6, 'BAIANO', 2026, '22334455667', 1, 0),
(1, 'COPANE', 2026, '10101010101', 3, 0),
(1, 'COPANE', 2026, '11223344556', 1, 0),
(2, 'COPANE', 2026, '40404040404', 1, 0),
(2, 'COPANE', 2026, '55667788990', 1, 0),
(1, 'AMADOR', 2026, '88990011223', 2, 0),
(1, 'AMADOR', 2026, '12131415161', 1, 0),
(2, 'AMADOR', 2026, '34353637383', 1, 0),
(2, 'AMADOR', 2026, '56575859606', 0, 1),
(3, 'AMADOR', 2026, '23242526272', 1, 0),
(3, 'AMADOR', 2026, '45464748494', 2, 0),
(4, 'AMADOR', 2026, '67686970717', 1, 0),
(4, 'AMADOR', 2026, '99001122334', 1, 0);
