USE BD_AssociacaoVeiculos;

-- FILIAIS
INSERT INTO Filiais (NomeFilial, CodigoFilial, CNPJ, Endereco, Numero, Bairro, Cidade, Estado, CEP, 
    Telefone, Email, HorarioAbertura, HorarioFechamento, FuncionaFinalSemana, ResponsavelFilial, 
    CapacidadeVeiculos, TipoFilial, StatusFilial, Latitude, Longitude) VALUES
('Matriz São Paulo', 'FIL-001', '12.345.678/0001-90', 'Av. Paulista', '1000', 'Bela Vista', 'São Paulo', 'SP', '01310-100',
    '(11) 3000-1000', 'matriz@locadora.com.br', '08:00:00', '18:00:00', TRUE, 'Carlos Silva', 50, 'Matriz', 'Ativa', -23.561414, -46.655881),
('Filial Guarulhos Aeroporto', 'FIL-002', '12.345.678/0002-71', 'Rod. Hélio Smidt', 'S/N', 'Cumbica', 'Guarulhos', 'SP', '07190-100',
    '(11) 2445-2000', 'aeroporto@locadora.com.br', '06:00:00', '23:00:00', TRUE, 'Ana Paula Santos', 30, 'Aeroporto', 'Ativa', -23.432191, -46.469332),
('Filial Campinas', 'FIL-003', '12.345.678/0003-52', 'Av. Norte Sul', '500', 'Centro', 'Campinas', 'SP', '13010-000',
    '(19) 3234-5000', 'campinas@locadora.com.br', '08:00:00', '18:00:00', FALSE, 'Roberto Oliveira', 25, 'Filial', 'Ativa', -22.905564, -47.060178),
('Ponto Rio de Janeiro', 'FIL-004', '12.345.678/0004-33', 'Av. Rio Branco', '300', 'Centro', 'Rio de Janeiro', 'RJ', '20040-001',
    '(21) 2220-3000', 'rio@locadora.com.br', '09:00:00', '19:00:00', TRUE, 'Mariana Costa', 15, 'Ponto Atendimento', 'Ativa', -22.908333, -43.196388);

-- CLIENTES



-- 2. CLIENTES

INSERT INTO Clientes (NomeCompleto, TipoPessoa, CPF, RG, DataNascimento, Endereco, Cidade, Estado, CEP,
    Telefone, Email, CarteiraHabilitacao, CategoriaCNH, DataValidadeHabilitacao, 
    AnaliseCadastral, ScoreCredito, StatusCliente, Banco, Agencia, ContaBancaria) VALUES
('João Pedro Silva', 'Fisica', '123.456.789-00', '12.345.678-9', '1985-03-15', 'Rua das Flores, 123', 'São Paulo', 'SP', '01234-567',
    '(11) 98765-4321', 'joao.silva@email.com', '12345678900', 'B', '2027-03-15', 'Aprovado', 750, 'Ativo', 'Banco do Brasil', '1234', '12345-6'),
('Maria Santos Oliveira', 'Fisica', '987.654.321-00', '98.765.432-1', '1990-07-22', 'Av. Independência, 456', 'São Paulo', 'SP', '02345-678',
    '(11) 97654-3210', 'maria.santos@email.com', '98765432100', 'AB', '2026-11-30', 'Aprovado', 820, 'Ativo', 'Itaú', '5678', '54321-0'),
('Empresa Tech Solutions LTDA', 'Juridica', NULL, NULL, NULL, 'Av. Faria Lima, 1000', 'São Paulo', 'SP', '01452-000',
    '(11) 3456-7890', 'contato@techsolutions.com.br', NULL, NULL, NULL, 'Aprovado', 900, 'Ativo', 'Bradesco', '2468', '13579-2'),
('Carlos Alberto Mendes', 'Fisica', '456.789.123-00', '45.678.912-3', '1988-11-10', 'Rua das Palmeiras, 789', 'Campinas', 'SP', '13010-111',
    '(19) 98888-7777', 'carlos.mendes@email.com', '45678912300', 'B', '2028-06-20', 'Pendente', 680, 'Ativo', 'Santander', '3690', '98765-4'),
('Ana Paula Costa', 'Fisica', '321.654.987-00', '32.165.498-7', '1995-02-28', 'Rua do Comércio, 321', 'Rio de Janeiro', 'RJ', '20010-222',
    '(21) 99999-8888', 'ana.costa@email.com', '32165498700', 'B', '2027-09-15', 'Aprovado', 790, 'Ativo', 'Caixa', '4815', '23456-7');

UPDATE Clientes SET CNPJ = '12.345.678/0001-90' WHERE NomeCompleto = 'Empresa Tech Solutions LTDA';

-- FORNECEDORES
INSERT INTO Fornecedores (NomeFornecedor, NomeFantasia, CNPJ, TipoServico, Endereco, Numero, Bairro, Cidade, Estado, CEP,
    Telefone, Email, ContatoResponsavel, StatusParceria, AvaliacaoMedia, DataInicioParceria) VALUES
('Auto Peças Brasil LTDA', 'Auto Peças Brasil', '11.222.333/0001-44', 'Pecas', 'Rua das Peças, 100', '100', 'Industrial', 'São Paulo', 'SP', '03456-789',
    '(11) 3111-2222', 'vendas@autopecasbrasil.com.br', 'Fernando Alves', 'Ativa', 4.5, '2020-01-15'),
('Combustível Total SA', 'Posto Total', '22.333.444/0001-55', 'Combustivel', 'Av. dos Postos, 500', '500', 'Centro', 'São Paulo', 'SP', '04567-890',
    '(11) 3222-3333', 'corporativo@total.com.br', 'Claudia Ribeiro', 'Ativa', 4.8, '2019-06-10'),
('RastreaSeg Tecnologia', 'RastreaSeg', '33.444.555/0001-66', 'Rastreamento', 'Rua Tech, 200', '200', 'Tecnológico', 'Campinas', 'SP', '13100-000',
    '(19) 3333-4444', 'comercial@rastreaseg.com.br', 'Ricardo Tech', 'Ativa', 4.7, '2021-03-20'),
('Limpa Car Serviços', 'Limpa Car', '44.555.666/0001-77', 'Limpeza', 'Rua da Limpeza, 300', '300', 'Serviços', 'São Paulo', 'SP', '05678-901',
    '(11) 3444-5555', 'contato@limpacar.com.br', 'José Limpeza', 'Ativa', 4.3, '2020-08-05');

-- OFICINAS
INSERT INTO Oficinas (NomeOficina, NomeFantasia, CNPJ, TipoServico, Endereco, Numero, Bairro, Cidade, Estado, CEP,
    Telefone, Email, ContatoResponsavel, HorarioAbertura, HorarioFechamento, FuncionaFinalSemana,
    StatusParceria, NivelParceria, AvaliacaoMedia, ID_Fornecedor, ValorHoraMaoObra) VALUES
('Oficina Mecânica Premium', 'Oficina Premium', '55.666.777/0001-88', 'Mecanica Geral', 'Rua dos Mecânicos, 400', '400', 'Industrial', 'São Paulo', 'SP', '06789-012',
    '(11) 3555-6666', 'atendimento@oficinapremium.com.br', 'Paulo Mecânico', '08:00:00', '18:00:00', TRUE, 'Ativa', 'Ouro', 4.6, NULL, 120.00),
('Auto Elétrica Silva', 'Silva Elétrica', '66.777.888/0001-99', 'Eletrica', 'Av. Elétrica, 150', '150', 'Centro', 'Guarulhos', 'SP', '07890-123',
    '(11) 2466-7777', 'silva@autoeletrica.com.br', 'Antonio Silva', '08:00:00', '17:00:00', FALSE, 'Ativa', 'Prata', 4.4, NULL, 100.00),
('Funilaria e Pintura Top', 'Funilaria Top', '77.888.999/0001-00', 'Funilaria', 'Rua da Funilaria, 250', '250', 'Industrial', 'Campinas', 'SP', '13200-000',
    '(19) 3344-8888', 'contato@funilariatop.com.br', 'Marcos Funileiro', '08:00:00', '18:00:00', TRUE, 'Ativa', 'Platina', 4.9, NULL, 150.00);

-- PEÇAS
INSERT INTO Pecas (CodigoPeca, NomePeca, DescricaoPeca, CategoriaPeca, Fabricante, UnidadeMedida,
    QuantidadeEstoque, EstoqueMinimo, PrecoCusto, PrecoVenda, CustoUnitario, ID_Fornecedor,
    LocalizacaoEstoque, StatusPeca, Criticidade) VALUES
('PEC-001', 'Óleo Motor 5W30', 'Óleo sintético para motor', 'Lubrificantes', 'Mobil', 'Litro', 150, 50, 25.00, 45.00, 25.00, 1, 'Corredor A-01', 'Disponivel', 'Alta'),
('PEC-002', 'Filtro de Óleo', 'Filtro de óleo universal', 'Filtros', 'Fram', 'Unidade', 200, 80, 15.00, 30.00, 15.00, 1, 'Corredor A-02', 'Disponivel', 'Alta'),
('PEC-003', 'Pastilha de Freio Dianteira', 'Pastilha de freio para veículos leves', 'Freios', 'Bosch', 'Jogo', 50, 20, 80.00, 150.00, 80.00, 1, 'Corredor B-01', 'Disponivel', 'Critica'),
('PEC-004', 'Bateria 60Ah', 'Bateria automotiva 60 amperes', 'Elétrica', 'Moura', 'Unidade', 30, 10, 280.00, 450.00, 280.00, 1, 'Corredor C-01', 'Disponivel', 'Media'),
('PEC-005', 'Pneu 185/65 R15', 'Pneu aro 15', 'Pneus', 'Pirelli', 'Unidade', 80, 30, 250.00, 400.00, 250.00, 1, 'Corredor D-01', 'Disponivel', 'Alta'),
('PEC-006', 'Vela de Ignição', 'Vela de ignição standard', 'Motor', 'NGK', 'Unidade', 100, 40, 12.00, 25.00, 12.00, 1, 'Corredor A-03', 'Disponivel', 'Media'),
('PEC-007', 'Correia Dentada', 'Correia dentada universal', 'Motor', 'Gates', 'Unidade', 40, 15, 65.00, 120.00, 65.00, 1, 'Corredor B-02', 'Disponivel', 'Alta');

-- VEÍCULOS
INSERT INTO Veiculos (Placa, Renavam, Chassi, Marca, Modelo, AnoFabricacao, AnoModelo, Categoria, TipoVeiculo,
    Combustivel, KmAtual, CorVeiculo, Status, ValorAluguelDiario, ValorAluguelSemanal, ValorAluguelMensal,
    DataAquisicao, ValorAquisicao, ID_Filial, LocalizacaoAtual, DataProximaRevisao) VALUES
('ABC-1234', '12345678901', '9BWZZZ377VT004251', 'Volkswagen', 'Gol 1.0', 2022, 2023, 'Econômico', 'Hatchback', 'Flex', 15000.50, 'Branco', 'Disponivel', 
    100.00, 600.00, 2200.00, '2023-01-15', 45000.00, 1, 'Matriz São Paulo', '2025-12-15'),
('DEF-5678', '23456789012', '9BWZZZ377VT004252', 'Chevrolet', 'Onix 1.0', 2022, 2023, 'Econômico', 'Hatchback', 'Flex', 12000.00, 'Prata', 'Disponivel',
    110.00, 650.00, 2400.00, '2023-02-20', 48000.00, 1, 'Matriz São Paulo', '2025-11-20'),
('GHI-9012', '34567890123', '9BWZZZ377VT004253', 'Fiat', 'Argo 1.3', 2023, 2023, 'Econômico', 'Hatchback', 'Flex', 8000.00, 'Vermelho', 'Disponivel',
    120.00, 700.00, 2600.00, '2023-03-10', 52000.00, 2, 'Filial Guarulhos', '2026-01-10'),
('JKL-3456', '45678901234', '9BWZZZ377VT004254', 'Hyundai', 'HB20 1.6', 2022, 2023, 'Intermediário', 'Hatchback', 'Flex', 18000.00, 'Preto', 'Disponivel',
    130.00, 750.00, 2800.00, '2023-04-05', 55000.00, 1, 'Matriz São Paulo', '2025-12-05'),
('MNO-7890', '56789012345', '9BWZZZ377VT004255', 'Renault', 'Kwid 1.0', 2023, 2023, 'Econômico', 'Hatchback', 'Flex', 5000.00, 'Azul', 'Disponivel',
    95.00, 550.00, 2000.00, '2023-05-20', 42000.00, 3, 'Filial Campinas', '2026-02-20'),
('PQR-1122', '67890123456', '9BWZZZ377VT004256', 'Toyota', 'Corolla 2.0', 2023, 2023, 'Executivo', 'Sedan', 'Flex', 10000.00, 'Cinza', 'Disponivel',
    200.00, 1200.00, 4500.00, '2023-06-15', 110000.00, 1, 'Matriz São Paulo', '2025-12-15'),
('STU-3344', '78901234567', '9BWZZZ377VT004257', 'Honda', 'Civic 2.0', 2022, 2023, 'Executivo', 'Sedan', 'Flex', 22000.00, 'Branco', 'Disponivel',
    220.00, 1300.00, 4800.00, '2023-07-01', 125000.00, 1, 'Matriz São Paulo', '2025-11-01'),
('VWX-5566', '89012345678', '9BWZZZ377VT004258', 'Jeep', 'Compass 2.0', 2023, 2023, 'SUV', 'SUV', 'Flex', 8500.00, 'Prata', 'Disponivel',
    250.00, 1500.00, 5500.00, '2023-08-10', 145000.00, 2, 'Filial Guarulhos', '2026-01-10'),
('YZA-7788', '90123456789', '9BWZZZ377VT004259', 'Nissan', 'Kicks 1.6', 2023, 2023, 'SUV', 'SUV', 'Flex', 6000.00, 'Laranja', 'Disponivel',
    180.00, 1050.00, 3900.00, '2023-09-15', 95000.00, 4, 'Ponto Rio de Janeiro', '2026-02-15'),
('BCD-9900', '01234567890', '9BWZZZ377VT004260', 'Volkswagen', 'T-Cross 1.4', 2022, 2023, 'SUV', 'SUV', 'Flex', 15500.00, 'Azul', 'Alugado',
    240.00, 1400.00, 5200.00, '2023-10-20', 105000.00, 1, 'Matriz São Paulo', '2025-12-20');

-- ACESSÓRIOS
INSERT INTO Acessorios (NomeAcessorio, Descricao, TipoAcessorio, ValorAdicional, StatusAcessorio) VALUES
('GPS', 'Sistema de navegação GPS', 'Eletrônico', 15.00, 'Ativo'),
('Cadeirinha Infantil', 'Cadeirinha para crianças até 25kg', 'Segurança', 20.00, 'Ativo'),
('Rack de Teto', 'Suporte para bagagem no teto', 'Bagagem', 25.00, 'Ativo'),
('Bebê Conforto', 'Bebê conforto até 13kg', 'Segurança', 18.00, 'Ativo'),
('Corrente para Neve', 'Correntes para pneus', 'Segurança', 30.00, 'Ativo');

-- VEÍCULO ACESSÓRIOS
INSERT INTO VeiculoAcessorios (ID_Veiculo, ID_Acessorio, Quantidade, DataInstalacao, StatusFuncionamento) VALUES
(1, 1, 1, '2023-01-15', 'Funcionando'),
(3, 1, 1, '2023-03-10', 'Funcionando'),
(6, 1, 1, '2023-06-15', 'Funcionando'),
(7, 1, 1, '2023-07-01', 'Funcionando'),
(8, 1, 1, '2023-08-10', 'Funcionando');

-- CONTRATOS
INSERT INTO Contratos (ID_Cliente, ID_Veiculo, NumeroContrato, DataRetirada, LocalRetirada, ID_FilialRetirada,
    DataDevolucaoPrevista, LocalDevolucao, ID_FilialDevolucao, TarifaDiaria, KmInicial, TipoLocacao, QuantidadeDias,
    SeguroTotal, Caucao, ValorTotal, StatusContrato, TermosAceitos) VALUES
(1, 10, 'CTR-2025-000001', '2025-11-01 10:00:00', 'Matriz São Paulo', 1, '2025-11-08 10:00:00', 'Matriz São Paulo', 1,
    240.00, 15500.00, 'Diaria', 7, TRUE, 500.00, 1680.00, 'Ativo', TRUE),
(2, 3, 'CTR-2025-000002', '2025-10-15 14:00:00', 'Filial Guarulhos', 2, '2025-10-22 14:00:00', 'Filial Guarulhos', 2,
    120.00, 8000.00, 'Diaria', 7, FALSE, 300.00, 840.00, 'Concluido', TRUE),
(3, 6, 'CTR-2025-000003', '2025-11-05 09:00:00', 'Matriz São Paulo', 1, '2025-11-12 09:00:00', 'Matriz São Paulo', 1,
    200.00, 10000.00, 'Diaria', 7, TRUE, 800.00, 1400.00, 'Ativo', TRUE),
(4, 5, 'CTR-2025-000004', '2025-10-20 11:00:00', 'Filial Campinas', 3, '2025-10-23 11:00:00', 'Filial Campinas', 3,
    95.00, 5000.00, 'Diaria', 3, FALSE, 200.00, 285.00, 'Concluido', TRUE),
(5, 9, 'CTR-2025-000005', '2025-11-08 16:00:00', 'Ponto Rio de Janeiro', 4, '2025-11-15 16:00:00', 'Ponto Rio de Janeiro', 4,
    180.00, 6000.00, 'Diaria', 7, TRUE, 600.00, 1260.00, 'Ativo', TRUE);

UPDATE Contratos SET 
    DataDevolucaoReal = '2025-10-22 15:30:00',
    KmFinal = 8450.00,
    KmPercorrido = 450.00,
    ValorFinal = 840.00,
    StatusContrato = 'Concluido',
    DataFechamento = '2025-10-22 15:30:00'
WHERE NumeroContrato = 'CTR-2025-000002';

UPDATE Contratos SET 
    DataDevolucaoReal = '2025-10-23 10:15:00',
    KmFinal = 5320.00,
    KmPercorrido = 320.00,
    ValorFinal = 285.00,
    StatusContrato = 'Concluido',
    DataFechamento = '2025-10-23 10:15:00'
WHERE NumeroContrato = 'CTR-2025-000004';

-- PAGAMENTOS
INSERT INTO Pagamentos (ID_Contrato, NumeroTransacao, DataPagamento, DataVencimento, ValorTotal, ValorDiarias,
    ValorProtecoes, ValorPago, ValorRestante, FormaPagamento, MetodoPagamento, StatusPagamento,
    ResponsavelFinanceiro, CPF_CNPJResponsavel) VALUES
(1, 'TRX-2025-000001', '2025-11-01 10:30:00', '2025-11-01', 1680.00, 1680.00, 0.00, 1680.00, 0.00,
    'Cartao Credito', 'Cartao Credito', 'Aprovado', 'João Pedro Silva', '123.456.789-00'),
(2, 'TRX-2025-000002', '2025-10-15 14:30:00', '2025-10-15', 840.00, 840.00, 0.00, 840.00, 0.00,
    'PIX', 'PIX', 'Aprovado', 'Maria Santos Oliveira', '987.654.321-00'),
(3, 'TRX-2025-000003', '2025-11-05 09:30:00', '2025-11-05', 1400.00, 1400.00, 0.00, 1400.00, 0.00,
    'Transferencia', 'Transferencia', 'Aprovado', 'Empresa Tech Solutions LTDA', '12.345.678/0001-90'),
(4, 'TRX-2025-000004', '2025-10-20 11:30:00', '2025-10-20', 285.00, 285.00, 0.00, 285.00, 0.00,
    'Cartao Debito', 'Cartao Debito', 'Aprovado', 'Carlos Alberto Mendes', '456.789.123-00'),
(5, 'TRX-2025-000005', '2025-11-08 16:30:00', '2025-11-08', 1260.00, 1260.00, 0.00, 700.00, 560.00,
    'Cartao Credito', 'Cartao Credito', 'Processando', 'Ana Paula Costa', '321.654.987-00');

-- MANUTENÇÕES
INSERT INTO Manutencoes (ID_Veiculo, NumeroOS, TipoManutencao, DescricaoServico, DataManutencao, DataInicio,
    DataConclusao, Quilometragem, ID_Oficina, Mecanico, CustoMaoObra, CustoPecas, CustoTotal,
    StatusManutencao, Prioridade, Garantia, PrazoGarantia) VALUES
(2, 'OS-2025-001', 'Preventiva', 'Troca de óleo e filtros', '2025-10-05', '2025-10-05 08:00:00', '2025-10-05 10:00:00',
    12000.00, 1, 'Paulo Mecânico', 120.00, 70.00, 190.00, 'Concluida', 'Media', TRUE, 90),
(4, 'OS-2025-002', 'Preventiva', 'Revisão dos 15.000km', '2025-09-15', '2025-09-15 09:00:00', '2025-09-15 12:00:00',
    15000.00, 1, 'Paulo Mecânico', 240.00, 150.00, 390.00, 'Concluida', 'Alta', TRUE, 90),
(7, 'OS-2025-003', 'Corretiva', 'Substituição de bateria', '2025-10-20', '2025-10-20 14:00:00', '2025-10-20 15:30:00',
    22000.00, 2, 'Antonio Silva', 100.00, 280.00, 380.00, 'Concluida', 'Alta', TRUE, 180),
(1, 'OS-2025-004', 'Preventiva', 'Alinhamento e balanceamento', '2025-11-02', '2025-11-02 10:00:00', NULL,
    15000.50, 3, 'Marcos Funileiro', 150.00, 0.00, 150.00, 'Em Andamento', 'Baixa', FALSE, 0);

-- MANUTENÇÃO PEÇAS
INSERT INTO ManutencaoPecas (ID_Manutencao, ID_Peca, Quantidade, PrecoUnitario, PrecoTotal) VALUES
(1, 1, 4, 45.00, 180.00),  -- Óleo 5W30
(1, 2, 1, 30.00, 30.00),   -- Filtro de óleo
(2, 1, 4, 45.00, 180.00),
(2, 2, 1, 30.00, 30.00),
(2, 6, 4, 25.00, 100.00),  -- Velas
(3, 4, 1, 450.00, 450.00); -- Bateria

-- OCORRÊNCIAS
INSERT INTO Ocorrencias (ID_Veiculo, ID_Contrato, ID_Cliente, NumeroOcorrencia, TipoOcorrencia, DataOcorrencia,
    LocalOcorrencia, Cidade, Estado, Descricao, ValorDanos, StatusOcorrencia, AcionouSeguro) VALUES
(3, 2, 2, 'OCO-2025-001', 'Avaria', '2025-10-18 15:30:00', 'Av. Principal, 1500', 'Guarulhos', 'SP',
    'Arranhão na porta traseira esquerda do veículo', 800.00, 'Resolvida', FALSE),
(10, 1, 1, 'OCO-2025-002', 'Colisao', '2025-11-03 18:00:00', 'Rua das Flores, 500', 'São Paulo', 'SP',
    'Colisão leve no para-choque dianteiro', 2500.00, 'Em Analise', TRUE);

-- VISTORIAS
INSERT INTO ChecklistVistoria (ID_Contrato, ID_Veiculo, NumeroVistoria, TipoVistoria, DataVistoria,
    ResponsavelVistoria, EstadoGeralVeiculo, KmVistoria, NivelCombustivel, StatusLimpeza,
    PneuDianteiroEsquerdo, PneuDianteiroDireito, PneuTraseiroEsquerdo, PneuTraseiroDireito,
    EstepeDisponivel, Macaco, ChaveRoda, Triangulo, Extintor, DocumentosVeiculo,
    Farois, Lanternas, LuzFreio, VistoriaAprovada) VALUES
(1, 10, 'VIST-2025-001', 'Retirada', '2025-11-01 09:45:00', 'Inspetor Carlos', 'Bom', 15500.00, 'Cheio', 'Limpo',
    'Bom', 'Bom', 'Bom', 'Bom', TRUE, TRUE, TRUE, TRUE, TRUE, TRUE,
    TRUE, TRUE, TRUE, TRUE),
(2, 3, 'VIST-2025-002', 'Retirada', '2025-10-15 13:45:00', 'Inspetor Ana', 'Excelente', 8000.00, 'Cheio', 'Limpo',
    'Bom', 'Bom', 'Bom', 'Bom', TRUE, TRUE, TRUE, TRUE, TRUE, TRUE,
    TRUE, TRUE, TRUE, TRUE),
(2, 3, 'VIST-2025-003', 'Devolucao', '2025-10-22 15:15:00', 'Inspetor Carlos', 'Bom', 8450.00, '3/4', 'Limpo',
    'Bom', 'Bom', 'Bom', 'Bom', TRUE, TRUE, TRUE, TRUE, TRUE, TRUE,
    TRUE, TRUE, TRUE, TRUE);

-- MOTORISTAS ADICIONAIS
INSERT INTO MotoristasAdicionais (ID_Contrato, ID_Cliente, NomeCompleto, CPF, DataNascimento, Telefone,
    CarteiraHabilitacao, CategoriaCNH, DataValidadeHabilitacao, StatusAnaliseCadastral,
    PresencaRetirada, StatusMotorista, TaxaAdicional) VALUES
(1, 1, 'Pedro Silva Santos', '111.222.333-44', '1990-05-20', '(11) 99888-7777',
    '11122233344', 'B', '2027-08-15', 'Aprovado', TRUE, 'Ativo', 50.00),
(3, 3, 'Roberto Alves Junior', '222.333.444-55', '1985-12-10', '(11) 98777-6666',
    '22233344455', 'B', '2026-06-20', 'Aprovado', TRUE, 'Ativo', 50.00);

-- MULTAS E INFRAÇÕES
INSERT INTO MultasInfracoes (ID_Contrato, ID_Veiculo, ID_Cliente, NumeroAuto, DataInfracao, HoraInfracao,
    LocalInfracao, TipoInfracao, GravidadeInfracao, DescricaoInfracao, ValorMulta, PontosCarteira,
    StatusMulta, ResponsavelPagamento) VALUES
(2, 3, 2, 'AUTO-2025-001', '2025-10-18', '14:30:00', 'Av. Principal, 2000 - Guarulhos/SP',
    'Excesso de Velocidade', 'Grave', 'Velocidade 20% acima do permitido', 195.23, 5, 'Pendente', 'Cliente');

-- SEGURADORAS
INSERT INTO Seguradoras (NomeSeguradora, CNPJ, Telefone, TelefoneEmergencia, Email, Endereco, Cidade, Estado,
    ContatoResponsavel, StatusSeguradora, AvaliacaoMedia) VALUES
('Seguradora Porto Seguro', '61.198.164/0001-60', '(11) 3366-3000', '0800-727-2487', 'corporativo@portoseguro.com.br',
    'Alameda Barão de Piracicaba, 618', 'São Paulo', 'SP', 'Departamento Frota', 'Ativa', 4.5),
('Mapfre Seguros', '61.074.175/0001-38', '(11) 4004-9000', '0800-775-5000', 'empresarial@mapfre.com.br',
    'Av. das Nações Unidas, 14.261', 'São Paulo', 'SP', 'Gerência Frotas', 'Ativa', 4.3);

-- SEGUROS E COBERTURAS
INSERT INTO SegurosCobertura (ID_Veiculo, ID_Seguradora, TipoProtecao, NomeProtecao, NumeroApolice,
    DataInicio, DataTermino, ValorApolice, ValorFranquia, ItensCobertos, StatusProtecao,
    CoberturaNacional, AssistenciaReboque) VALUES
(10, 1, 'Seguro Total', 'Proteção Total Veículo', 'APO-2025-001', '2025-01-01', '2025-12-31',
    3500.00, 2000.00, 'Colisão, Roubo, Furto, Incêndio, Terceiros', 'Ativa', TRUE, TRUE),
(6, 1, 'Seguro Total', 'Proteção Total Veículo', 'APO-2025-002', '2025-01-01', '2025-12-31',
    4200.00, 2500.00, 'Colisão, Roubo, Furto, Incêndio, Terceiros', 'Ativa', TRUE, TRUE),
(7, 2, 'Seguro Total', 'Proteção Completa', 'APO-2025-003', '2025-01-01', '2025-12-31',
    4500.00, 2800.00, 'Colisão, Roubo, Furto, Incêndio, Terceiros, Vidros', 'Ativa', TRUE, TRUE);

-- USUÁRIOS DO SISTEMA
INSERT INTO Usuarios (NomeCompleto, NomeUsuario, Login, Senha, CPF, Email, Telefone, Cargo, Departamento,
    ID_Filial, NivelAcesso, StatusUsuario, RequererTrocaSenha) VALUES
('Administrador Sistema', 'admin', 'admin', 'admin123', '000.000.000-00', 'admin@locadora.com.br', '(11) 3000-1001',
    'Administrador', 'TI', 1, 'Administrador', 'Ativo', FALSE),
('Maria Gerente', 'maria.gerente', 'maria.gerente', 'senha123', '100.200.300-40', 'maria.gerente@locadora.com.br', '(11) 3000-1002',
    'Gerente Geral', 'Administração', 1, 'Gerente', 'Ativo', TRUE),
('João Atendente', 'joao.atendente', 'joao.atendente', 'senha123', '200.300.400-50', 'joao.atendente@locadora.com.br', '(11) 3000-1003',
    'Atendente', 'Atendimento', 1, 'Atendente', 'Ativo', TRUE),
('Paula Financeiro', 'paula.financeiro', 'paula.financeiro', 'senha123', '300.400.500-60', 'paula.financeiro@locadora.com.br', '(11) 3000-1004',
    'Analista Financeiro', 'Financeiro', 1, 'Financeiro', 'Ativo', TRUE);

-- PERFIS DE ACESSO
INSERT INTO PerfisAcesso (NomePerfil, DescricaoPerfil, NivelHierarquia, PerfilSistema, PerfilAtivo) VALUES
('Administrador', 'Acesso total ao sistema', 1, TRUE, TRUE),
('Gerente', 'Gerenciamento de operações', 2, TRUE, TRUE),
('Atendente', 'Atendimento e contratos', 3, TRUE, TRUE),
('Financeiro', 'Gestão financeira e pagamentos', 3, TRUE, TRUE),
('Consulta', 'Apenas visualização', 4, TRUE, TRUE);

-- MOVIMENTAÇÕES DE ESTOQUE
INSERT INTO MovimentacoesEstoque (ID_Peca, TipoMovimentacao, DataMovimentacao, Quantidade, QuantidadeAnterior,
    QuantidadePosterior, CustoUnitario, ValorTotal, ID_Filial, NumeroDocumento, Motivo, ResponsavelMovimentacao) VALUES
(1, 'Entrada', '2025-10-01 10:00:00', 50, 100, 150, 25.00, 1250.00, 1, 'NF-001', 'Compra fornecedor', 'João Estoque'),
(2, 'Entrada', '2025-10-01 10:15:00', 100, 100, 200, 15.00, 1500.00, 1, 'NF-001', 'Compra fornecedor', 'João Estoque'),
(1, 'Saida', '2025-10-05 09:00:00', 4, 150, 146, 25.00, 100.00, 1, 'OS-2025-001', 'Manutenção veículo', 'Paulo Mecânico'),
(2, 'Saida', '2025-10-05 09:15:00', 1, 200, 199, 15.00, 15.00, 1, 'OS-2025-001', 'Manutenção veículo', 'Paulo Mecânico');

-- HISTÓRICO DE ALUGUÉIS
INSERT INTO HistoricoAlugueis (ID_Cliente, ID_Contrato, DataAluguel, QuantidadeDias, ValorTotalPago,
    AvaliacaoCliente, ComentarioCliente, StatusHistorico) VALUES
(2, 2, '2025-10-15', 7, 840.00, 5, 'Excelente atendimento e veículo em ótimo estado!', 'Concluido'),
(4, 4, '2025-10-20', 3, 285.00, 4, 'Bom serviço, veículo limpo e pontualidade na entrega.', 'Concluido');

-- ESTOQUE POR FILIAL
INSERT INTO EstoqueFiliais (ID_Filial, ID_Peca, QuantidadeEstoque, EstoqueMinimo, EstoqueMaximo, LocalizacaoEstoque) VALUES
(1, 1, 146, 50, 200, 'Corredor A-01'),
(1, 2, 199, 80, 250, 'Corredor A-02'),
(1, 3, 50, 20, 80, 'Corredor B-01'),
(2, 1, 30, 20, 100, 'Depósito A'),
(2, 2, 40, 30, 120, 'Depósito A'),
(3, 1, 25, 15, 80, 'Almoxarifado'),
(3, 5, 20, 10, 50, 'Pátio');

-- FUNCIONÁRIOS DAS FILIAIS
INSERT INTO FuncionariosFiliais (ID_Filial, NomeCompleto, CPF, RG, DataNascimento, Telefone, Email, Cargo,
    Departamento, DataAdmissao, Salario, StatusFuncionario) VALUES
(1, 'Carlos Silva', '111.111.111-11', '11.111.111-1', '1980-05-15', '(11) 98765-4321', 'carlos.silva@locadora.com.br',
    'Gerente Filial', 'Administração', '2020-01-10', 5500.00, 'Ativo'),
(1, 'Fernanda Costa', '222.222.222-22', '22.222.222-2', '1992-08-20', '(11) 98765-4322', 'fernanda.costa@locadora.com.br',
    'Atendente', 'Atendimento', '2021-03-15', 2800.00, 'Ativo'),
(2, 'Ana Paula Santos', '333.333.333-33', '33.333.333-3', '1985-11-10', '(11) 2445-2001', 'ana.santos@locadora.com.br',
    'Gerente Filial', 'Administração', '2019-06-01', 5800.00, 'Ativo'),
(3, 'Roberto Oliveira', '444.444.444-44', '44.444.444-4', '1988-03-25', '(19) 98888-7777', 'roberto.oliveira@locadora.com.br',
    'Gerente Filial', 'Administração', '2020-08-15', 5200.00, 'Ativo');

-- VERIFICAÇÕES
SELECT COUNT(*) AS TotalClientes FROM Clientes;
SELECT Status, COUNT(*) AS Quantidade FROM Veiculos GROUP BY Status;
SELECT COUNT(*) AS ContratosAtivos FROM Contratos WHERE StatusContrato = 'Ativo';
SELECT p.NomePeca, p.QuantidadeEstoque, p.EstoqueMinimo, p.StatusPeca FROM Pecas p ORDER BY p.QuantidadeEstoque;
SELECT StatusManutencao, COUNT(*) AS Quantidade FROM Manutencoes GROUP BY StatusManutencao;
SELECT StatusPagamento, COUNT(*) AS Quantidade, SUM(ValorTotal) AS Total FROM Pagamentos GROUP BY StatusPagamento;
