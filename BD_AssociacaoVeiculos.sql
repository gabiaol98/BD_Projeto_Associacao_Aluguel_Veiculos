/* 
Script para a criação de um banco de dados para associação de aluguel de veículos.
Este script cria tabelas para armazenar informações sobre clientes, veículos, contratos, pagamentos, manutenções e ocorrências.
*/
CREATE DATABASE BD_AssociacaoVeiculos;
USE BD_AssociacaoVeiculos;

-- Tabela para armazenar informações dos clientes
CREATE TABLE Clientes (
    ID_Cliente INT PRIMARY KEY AUTO_INCREMENT,
    NomeCompleto VARCHAR(200) NOT NULL,
    TipoPessoa ENUM('Fisica', 'Juridica') NOT NULL DEFAULT 'Fisica',
    CPF VARCHAR(14) UNIQUE,
    CNPJ VARCHAR(18) UNIQUE,
    RG VARCHAR(20),
    Passaporte VARCHAR(20),
    DataNascimento DATE,
    Nacionalidade VARCHAR(50) DEFAULT 'Brasileira',
    Endereco VARCHAR(255),
    Cidade VARCHAR(100),
    Estado VARCHAR(2),
    CEP VARCHAR(10),
    Telefone VARCHAR(15),
    TelefoneSecundario VARCHAR(15),
    Email VARCHAR(100) NOT NULL,
    EmailSecundario VARCHAR(100),
    CarteiraHabilitacao VARCHAR(20) UNIQUE,
    CategoriaCNH VARCHAR(5),
    DataValidadeHabilitacao DATE,
    CartaoCredito VARCHAR(20),
    LimiteCartao DECIMAL(10, 2),
    BandeiraCartao VARCHAR(30),
    AnaliseCadastral ENUM('Aprovado', 'Pendente', 'Reprovado', 'Em Analise') DEFAULT 'Pendente',
    ScoreCredito INT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    FormaPagamentoPreferencial VARCHAR(50),
    Banco VARCHAR(100),
    Agencia VARCHAR(10),
    ContaBancaria VARCHAR(20),
    TipoConta VARCHAR(20),
    StatusCliente ENUM('Ativo', 'Inativo', 'Bloqueado') DEFAULT 'Ativo',
    Observacoes TEXT,
    CONSTRAINT chk_cpf_cnpj CHECK (
        (TipoPessoa = 'Fisica' AND CPF IS NOT NULL) OR 
        (TipoPessoa = 'Juridica' AND CNPJ IS NOT NULL)
    )
);

-- Tabela para armazenar informações dos veículos
CREATE TABLE Veiculos (
    ID_Veiculo INT PRIMARY KEY AUTO_INCREMENT,
    Placa VARCHAR(10) UNIQUE NOT NULL,
    Renavam VARCHAR(11) UNIQUE NOT NULL,
    Chassi VARCHAR(17) UNIQUE NOT NULL,
    Marca VARCHAR(50) NOT NULL,
    Modelo VARCHAR(100) NOT NULL,
    AnoFabricacao INT NOT NULL,
    AnoModelo INT NOT NULL,
    Categoria VARCHAR(50) NOT NULL,
    TipoVeiculo VARCHAR(30),
    Combustivel VARCHAR(30),
    KmAtual DECIMAL(10, 2) DEFAULT 0,
    CorVeiculo VARCHAR(30),
    Status ENUM('Disponivel', 'Alugado', 'Manutencao', 'Reservado', 'Inativo', 'Vendido') DEFAULT 'Disponivel',
    ValorAluguelDiario DECIMAL(10, 2) NOT NULL,
    ValorAluguelSemanal DECIMAL(10, 2),
    ValorAluguelMensal DECIMAL(10, 2),
    SeguroObrigatorio VARCHAR(50),
    ApoliceSeguro VARCHAR(50),
    SeguradoraID INT,
    DataVencimentoSeguro DATE,
    DataAquisicao DATE NOT NULL,
    ValorAquisicao DECIMAL(12, 2),
    LocalizacaoAtual VARCHAR(100),
    ID_Filial INT,
    TagIdentificacao VARCHAR(20),
    RastreadorAtivo BOOLEAN DEFAULT FALSE,
    NumeroRastreador VARCHAR(50),
    TanqueCheio BOOLEAN DEFAULT TRUE,
    StatusLimpeza ENUM('Limpo', 'Necessita Limpeza', 'Em Limpeza') DEFAULT 'Limpo',
    DataUltimaLimpeza DATETIME,
    DataProximaRevisao DATE,
    KmProximaRevisao DECIMAL(10, 2),
    Observacoes TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tabela para armazenar informações dos contratos de aluguel
CREATE TABLE Contratos (
    ID_Contrato INT PRIMARY KEY AUTO_INCREMENT,
    ID_Cliente INT NOT NULL,
    ID_Veiculo INT NOT NULL,
    NumeroContrato VARCHAR(50) UNIQUE NOT NULL,
    DataRetirada DATETIME NOT NULL,
    LocalRetirada VARCHAR(100) NOT NULL,
    ID_FilialRetirada INT,
    DataDevolucaoPrevista DATETIME NOT NULL,
    DataDevolucaoReal DATETIME,
    LocalDevolucao VARCHAR(100) NOT NULL,
    ID_FilialDevolucao INT,
    TarifaDiaria DECIMAL(10, 2) NOT NULL,
    TarifaKmExcedente DECIMAL(10, 2) DEFAULT 0,
    LimiteKmDiario DECIMAL(10, 2),
    KmInicial DECIMAL(10, 2) NOT NULL,
    KmFinal DECIMAL(10, 2),
    KmPercorrido DECIMAL(10, 2),
    TipoLocacao ENUM('Diaria', 'Semanal', 'Mensal', 'Por Hora', 'Personalizada') NOT NULL DEFAULT 'Diaria',
    QuantidadeDias INT,
    ProtecoesContratadas TEXT,
    SeguroTotal BOOLEAN DEFAULT FALSE,
    SeguroParcial BOOLEAN DEFAULT FALSE,
    ProtecaoTerceiros BOOLEAN DEFAULT FALSE,
    ProtecaoVidros BOOLEAN DEFAULT FALSE,
    Caucao DECIMAL(10, 2) DEFAULT 0,
    StatusCaucao ENUM('Pendente', 'Recebida', 'Devolvida', 'Utilizada') DEFAULT 'Pendente',
    ValorTotal DECIMAL(10, 2),
    ValorExtras DECIMAL(10, 2) DEFAULT 0,
    ValorMultas DECIMAL(10, 2) DEFAULT 0,
    ValorFinal DECIMAL(10, 2),
    StatusContrato ENUM('Ativo', 'Concluido', 'Cancelado', 'Em Atraso', 'Pendente') DEFAULT 'Pendente',
    DataFechamento DATETIME,
    Observacoes TEXT,
    CondicoesContratuais TEXT,
    TermosAceitos BOOLEAN DEFAULT FALSE,
    DataAceiteTermos DATETIME,
    AssinaturaDigital VARCHAR(255),
    DataCriacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente),
    FOREIGN KEY (ID_Veiculo) REFERENCES Veiculos(ID_Veiculo)
);

-- Tabela para armazenar informações dos pagamentos
CREATE TABLE Pagamentos (
    ID_Pagamento INT PRIMARY KEY AUTO_INCREMENT,
    ID_Contrato INT NOT NULL,
    NumeroTransacao VARCHAR(100) UNIQUE,
    DataPagamento DATETIME NOT NULL,
    DataVencimento DATE,
    ValorTotal DECIMAL(10, 2) NOT NULL,
    ValorDiarias DECIMAL(10, 2) DEFAULT 0,
    ValorHorasExtras DECIMAL(10, 2) DEFAULT 0,
    ValorKmExcedente DECIMAL(10, 2) DEFAULT 0,
    ValorCombustivel DECIMAL(10, 2) DEFAULT 0,
    ValorLavagem DECIMAL(10, 2) DEFAULT 0,
    ValorTaxaRetorno DECIMAL(10, 2) DEFAULT 0,
    ValorAvarias DECIMAL(10, 2) DEFAULT 0,
    ValorMultas DECIMAL(10, 2) DEFAULT 0,
    ValorProtecoes DECIMAL(10, 2) DEFAULT 0,
    ValorAcessorios DECIMAL(10, 2) DEFAULT 0,
    ValorTaxaAdministrativa DECIMAL(10, 2) DEFAULT 0,
    ValorDesconto DECIMAL(10, 2) DEFAULT 0,
    ValorPago DECIMAL(10, 2) NOT NULL,
    ValorRestante DECIMAL(10, 2) DEFAULT 0,
    FormaPagamento VARCHAR(50) NOT NULL,
    MetodoPagamento ENUM('Dinheiro', 'Cartao Credito', 'Cartao Debito', 'PIX', 'Transferencia', 'Boleto', 'Cheque') NOT NULL,
    Parcelamento INT DEFAULT 1,
    NumeroParcelas INT DEFAULT 1,
    ParcelaAtual INT DEFAULT 1,
    JurosParcelas DECIMAL(10, 2) DEFAULT 0,
    ComprovantePagamento VARCHAR(255),
    CodigoAutorizacao VARCHAR(100),
    NSU VARCHAR(50),
    ResponsavelFinanceiro VARCHAR(200),
    CPF_CNPJResponsavel VARCHAR(18),
    StatusPagamento ENUM('Pendente', 'Aprovado', 'Recusado', 'Estornado', 'Cancelado', 'Processando') DEFAULT 'Pendente',
    Observacoes TEXT,
    DataCriacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Contrato) REFERENCES Contratos(ID_Contrato)
);

-- Tabela para armazenar informações das manutenções dos veículos
CREATE TABLE Manutencoes (
    ID_Manutencao INT PRIMARY KEY AUTO_INCREMENT,
    ID_Veiculo INT NOT NULL,
    NumeroOS VARCHAR(50) UNIQUE,
    TipoManutencao ENUM('Preventiva', 'Corretiva', 'Preditiva', 'Emergencial', 'Revisao') NOT NULL,
    DescricaoServico TEXT NOT NULL,
    DataManutencao DATE NOT NULL,
    DataInicio DATETIME,
    DataConclusao DATETIME,
    Quilometragem DECIMAL(10, 2) NOT NULL,
    ID_Oficina INT,
    Mecanico VARCHAR(100),
    CustoServico DECIMAL(10, 2) DEFAULT 0,
    CustoMaoObra DECIMAL(10, 2) DEFAULT 0,
    CustoPecas DECIMAL(10, 2) DEFAULT 0,
    CustoTotal DECIMAL(10, 2) DEFAULT 0,
    PecasSubstituidas TEXT,
    PecasUtilizadas TEXT,
    ProximaRevisao DATE,
    KmProximaRevisao DECIMAL(10, 2),
    TipoProximaRevisao VARCHAR(100),
    StatusManutencao ENUM('Agendada', 'Em Andamento', 'Concluida', 'Cancelada', 'Pendente Aprovacao') DEFAULT 'Agendada',
    Prioridade ENUM('Baixa', 'Media', 'Alta', 'Urgente') DEFAULT 'Media',
    Garantia BOOLEAN DEFAULT FALSE,
    PrazoGarantia INT,
    NotaFiscal VARCHAR(50),
    FormaPagamento VARCHAR(50),
    Observacoes TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Veiculo) REFERENCES Veiculos(ID_Veiculo),
    FOREIGN KEY (ID_Oficina) REFERENCES Oficinas(ID_Oficina)
);

-- Tabela para armazenar informações das ocorrências relacionadas aos veículos
CREATE TABLE Ocorrencias (
    ID_Ocorrencia INT PRIMARY KEY AUTO_INCREMENT,
    ID_Veiculo INT NOT NULL,
    ID_Contrato INT,
    ID_Cliente INT,
    NumeroOcorrencia VARCHAR(50) UNIQUE,
    TipoOcorrencia ENUM('Acidente', 'Furto', 'Roubo', 'Avaria', 'Multa', 'Sinistro', 'Vandalismo', 'Colisao', 'Dano Natural', 'Outro') NOT NULL,
    DataOcorrencia DATETIME NOT NULL,
    HoraOcorrencia TIME,
    LocalOcorrencia VARCHAR(255) NOT NULL,
    Cidade VARCHAR(100),
    Estado VARCHAR(2),
    Descricao TEXT NOT NULL,
    BoletimOcorrencia VARCHAR(50),
    OrgaoRegistro VARCHAR(100),
    DataRegistroBO DATE,
    LaudoPericial VARCHAR(50),
    DataLaudoPericial DATE,
    PeritoResponsavel VARCHAR(150),
    ValorDanos DECIMAL(10, 2) DEFAULT 0,
    ValorEstimado DECIMAL(10, 2),
    ValorFranquia DECIMAL(10, 2),
    ResponsavelOcorrencia VARCHAR(200),
    TipoResponsavel ENUM('Cliente', 'Terceiros', 'Locadora', 'Indefinido') DEFAULT 'Indefinido',
    CPF_CNPJResponsavel VARCHAR(18),
    Testemunhas TEXT,
    FotosOcorrencia VARBINARY(MAX),
    VideosOcorrencia VARBINARY(MAX),
    StatusOcorrencia ENUM('Aberta', 'Em Analise', 'Aguardando Pericia', 'Aguardando Reparo', 'Resolvida', 'Arquivada', 'Contestada') DEFAULT 'Aberta',
    AcionouSeguro BOOLEAN DEFAULT FALSE,
    NumeroSinistro VARCHAR(50),
    ID_Seguradora INT,
    StatusSeguro VARCHAR(50),
    VitimadosCausados TEXT,
    DanosMateriais TEXT,
    Condutor VARCHAR(200),
    CNHCondutor VARCHAR(20),
    Observacoes TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Veiculo) REFERENCES Veiculos(ID_Veiculo),
    FOREIGN KEY (ID_Contrato) REFERENCES Contratos(ID_Contrato),
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente)
);

-- Tabela para armazenar histórico de aluguéis dos clientes
CREATE TABLE HistoricoAlugueis (
    ID_Historico INT PRIMARY KEY AUTO_INCREMENT,
    ID_Cliente INT NOT NULL,
    ID_Contrato INT NOT NULL,
    DataAluguel DATE NOT NULL,
    QuantidadeDias INT,
    ValorTotalPago DECIMAL(10, 2),
    AvaliacaoCliente INT CHECK (AvaliacaoCliente BETWEEN 1 AND 5),
    ComentarioCliente TEXT,
    StatusHistorico VARCHAR(30) DEFAULT 'Concluido',
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente),
    FOREIGN KEY (ID_Contrato) REFERENCES Contratos(ID_Contrato)
);

-- Tabela para cadastro de filiais
CREATE TABLE Filiais (
    ID_Filial INT PRIMARY KEY AUTO_INCREMENT,
    NomeFilial VARCHAR(150) NOT NULL,
    CodigoFilial VARCHAR(20) UNIQUE,
    CNPJ VARCHAR(18) UNIQUE,
    Endereco VARCHAR(255) NOT NULL,
    Numero VARCHAR(10),
    Complemento VARCHAR(100),
    Bairro VARCHAR(100),
    Cidade VARCHAR(100) NOT NULL,
    Estado VARCHAR(2) NOT NULL,
    CEP VARCHAR(10) NOT NULL,
    Telefone VARCHAR(15) NOT NULL,
    TelefoneSecundario VARCHAR(15),
    Email VARCHAR(100),
    HorarioFuncionamento TEXT,
    HorarioAbertura TIME,
    HorarioFechamento TIME,
    FuncionaFinalSemana BOOLEAN DEFAULT TRUE,
    FuncionaFeriados BOOLEAN DEFAULT FALSE,
    ResponsavelFilial VARCHAR(200),
    CargoResponsavel VARCHAR(100),
    TelefoneResponsavel VARCHAR(15),
    EmailResponsavel VARCHAR(100),
    CapacidadeVeiculos INT DEFAULT 0,
    QuantidadeVeiculosDisponiveis INT DEFAULT 0,
    EstoqueLocalPecas BOOLEAN DEFAULT FALSE,
    OficinaInterna BOOLEAN DEFAULT FALSE,
    LavagemInterna BOOLEAN DEFAULT FALSE,
    EstacionamentoCoberto BOOLEAN DEFAULT FALSE,
    AreaTotal DECIMAL(10, 2),
    TipoFilial ENUM('Matriz', 'Filial', 'Ponto Atendimento', 'Aeroporto', 'Shopping') DEFAULT 'Filial',
    StatusFilial ENUM('Ativa', 'Inativa', 'Em Reforma', 'Temporariamente Fechada') DEFAULT 'Ativa',
    DataInauguracao DATE,
    Latitude DECIMAL(10, 8),
    Longitude DECIMAL(11, 8),
    Observacoes TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tabela para estoque local de peças por filial
CREATE TABLE EstoqueFiliais (
    ID_EstoqueFilial INT PRIMARY KEY AUTO_INCREMENT,
    ID_Filial INT NOT NULL,
    ID_Peca INT NOT NULL,
    QuantidadeEstoque INT DEFAULT 0,
    EstoqueMinimo INT DEFAULT 0,
    EstoqueMaximo INT DEFAULT 0,
    LocalizacaoEstoque VARCHAR(50),
    DataUltimaContagem DATE,
    ResponsavelContagem VARCHAR(100),
    Observacoes TEXT,
    FOREIGN KEY (ID_Filial) REFERENCES Filiais(ID_Filial),
    FOREIGN KEY (ID_Peca) REFERENCES Pecas(ID_Peca),
    UNIQUE KEY unique_filial_peca (ID_Filial, ID_Peca)
);

-- Tabela para funcionários das filiais
CREATE TABLE FuncionariosFiliais (
    ID_Funcionario INT PRIMARY KEY AUTO_INCREMENT,
    ID_Filial INT NOT NULL,
    NomeCompleto VARCHAR(200) NOT NULL,
    CPF VARCHAR(14) UNIQUE NOT NULL,
    RG VARCHAR(20),
    DataNascimento DATE,
    Telefone VARCHAR(15),
    Email VARCHAR(100),
    Cargo VARCHAR(100) NOT NULL,
    Departamento VARCHAR(100),
    DataAdmissao DATE NOT NULL,
    DataDemissao DATE,
    Salario DECIMAL(10, 2),
    StatusFuncionario ENUM('Ativo', 'Inativo', 'Ferias', 'Afastado', 'Demitido') DEFAULT 'Ativo',
    Observacoes TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Filial) REFERENCES Filiais(ID_Filial)
);

-- Tabela para armazenar acessórios disponíveis
CREATE TABLE Acessorios (
    ID_Acessorio INT PRIMARY KEY AUTO_INCREMENT,
    NomeAcessorio VARCHAR(100) NOT NULL,
    Descricao TEXT,
    TipoAcessorio VARCHAR(50),
    ValorAdicional DECIMAL(10, 2) DEFAULT 0,
    StatusAcessorio ENUM('Ativo', 'Inativo') DEFAULT 'Ativo'
);

-- Tabela para relacionar veículos e seus acessórios
CREATE TABLE VeiculoAcessorios (
    ID_VeiculoAcessorio INT PRIMARY KEY AUTO_INCREMENT,
    ID_Veiculo INT NOT NULL,
    ID_Acessorio INT NOT NULL,
    Quantidade INT DEFAULT 1,
    DataInstalacao DATE,
    StatusFuncionamento ENUM('Funcionando', 'Com Defeito', 'Removido') DEFAULT 'Funcionando',
    FOREIGN KEY (ID_Veiculo) REFERENCES Veiculos(ID_Veiculo),
    FOREIGN KEY (ID_Acessorio) REFERENCES Acessorios(ID_Acessorio),
    UNIQUE KEY unique_veiculo_acessorio (ID_Veiculo, ID_Acessorio)
);

-- Tabela para histórico de manutenção detalhado
CREATE TABLE HistoricoManutencaoVeiculo (
    ID_HistoricoManutencao INT PRIMARY KEY AUTO_INCREMENT,
    ID_Veiculo INT NOT NULL,
    ID_Manutencao INT,
    DataManutencao DATE NOT NULL,
    KmManutencao DECIMAL(10, 2),
    TipoManutencao VARCHAR(100) NOT NULL,
    DescricaoServico TEXT,
    Pecas TEXT,
    Custo DECIMAL(10, 2),
    Oficina VARCHAR(100),
    Mecanico VARCHAR(100),
    StatusManutencao VARCHAR(30) DEFAULT 'Concluida',
    ProximaManutencao DATE,
    FOREIGN KEY (ID_Veiculo) REFERENCES Veiculos(ID_Veiculo),
    FOREIGN KEY (ID_Manutencao) REFERENCES Manutencoes(ID_Manutencao)
);

-- Tabela para motoristas adicionais e condutores autorizados
CREATE TABLE MotoristasAdicionais (
    ID_MotoristaAdicional INT PRIMARY KEY AUTO_INCREMENT,
    ID_Contrato INT NOT NULL,
    ID_Cliente INT,
    NomeCompleto VARCHAR(200) NOT NULL,
    CPF VARCHAR(14) NOT NULL,
    RG VARCHAR(20),
    OrgaoEmissorRG VARCHAR(20),
    DataEmissaoRG DATE,
    DataNascimento DATE NOT NULL,
    Nacionalidade VARCHAR(50) DEFAULT 'Brasileira',
    Telefone VARCHAR(15),
    TelefoneEmergencia VARCHAR(15),
    Email VARCHAR(100),
    Endereco VARCHAR(255),
    Cidade VARCHAR(100),
    Estado VARCHAR(2),
    CEP VARCHAR(10),
    
    -- Habilitação
    CarteiraHabilitacao VARCHAR(20) NOT NULL,
    CategoriaCNH VARCHAR(5) NOT NULL,
    DataEmissaoCNH DATE,
    DataValidadeHabilitacao DATE NOT NULL,
    DataPrimeiraHabilitacao DATE,
    OrgaoEmissorCNH VARCHAR(50),
    UFEmissaoCNH VARCHAR(2),
    NumeroRegistroCNH VARCHAR(20),
    NumeroEspelhoCNH VARCHAR(20),
    PossuiRestricoes BOOLEAN DEFAULT FALSE,
    RestricoesCNH TEXT,
    
    -- Análise e Validação
    StatusAnaliseCadastral ENUM('Aprovado', 'Pendente', 'Reprovado', 'Em Analise', 'Documentacao Incompleta') DEFAULT 'Pendente',
    DataAnaliseCadastral DATETIME,
    ResponsavelAnalise VARCHAR(100),
    MotivoReprovacao TEXT,
    ScoreCreditoCondutor INT,
    HistoricoInfracoes TEXT,
    PontosCarteira INT DEFAULT 0,
    
    -- Presença e Status
    PresencaRetirada BOOLEAN DEFAULT FALSE,
    DataPresencaRetirada DATETIME,
    LocalPresencaRetirada VARCHAR(100),
    AssinaturaCondutor VARCHAR(255),
    DocumentoApresentado BOOLEAN DEFAULT FALSE,
    CNHApresentada BOOLEAN DEFAULT FALSE,
    FotoCNH VARBINARY(MAX),
    FotoCondutor VARBINARY(MAX),
    
    -- Relacionamento e Responsabilidade
    Parentesco VARCHAR(50),
    RelacaoTitular VARCHAR(100),
    ResponsavelLegal BOOLEAN DEFAULT FALSE,
    AutorizacaoEspecial TEXT,
    
    -- Taxas e Cobranças
    TaxaAdicional DECIMAL(10, 2) DEFAULT 0,
    TaxaCobrada BOOLEAN DEFAULT FALSE,
    DataCobrancaTaxa DATE,
    
    -- Status e Controle
    StatusMotorista ENUM('Ativo', 'Inativo', 'Bloqueado', 'Suspenso') DEFAULT 'Ativo',
    MotivoInativacao TEXT,
    DataInativacao DATETIME,
    Observacoes TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (ID_Contrato) REFERENCES Contratos(ID_Contrato),
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente)
);

-- Tabela para checklists de vistoria de entrada e saída
CREATE TABLE ChecklistVistoria (
    ID_Vistoria INT PRIMARY KEY AUTO_INCREMENT,
    ID_Contrato INT NOT NULL,
    ID_Veiculo INT NOT NULL,
    NumeroVistoria VARCHAR(50) UNIQUE,
    TipoVistoria ENUM('Entrada', 'Retirada', 'Saida', 'Devolucao', 'Intermediaria') NOT NULL,
    DataVistoria DATETIME NOT NULL,
    ResponsavelVistoria VARCHAR(100),
    CargoResponsavel VARCHAR(50),
    ID_Usuario INT,
    
    -- Estado Geral do Veículo
    EstadoGeralVeiculo ENUM('Excelente', 'Bom', 'Regular', 'Ruim', 'Pessimo') DEFAULT 'Bom',
    KmVistoria DECIMAL(10, 2) NOT NULL,
    
    -- Combustível
    NivelCombustivel ENUM('Vazio', '1/4', '1/2', '3/4', 'Cheio') NOT NULL,
    PercentualCombustivel INT,
    TipoCombustivel VARCHAR(30),
    
    -- Limpeza
    StatusLimpeza ENUM('Limpo', 'Sujo', 'Muito Sujo') DEFAULT 'Limpo',
    LimpezaInterna ENUM('Aprovada', 'Reprovada') DEFAULT 'Aprovada',
    LimpezaExterna ENUM('Aprovada', 'Reprovada') DEFAULT 'Aprovada',
    NecessitaLavagem BOOLEAN DEFAULT FALSE,
    
    -- Carroceria e Pintura
    EstadoCarroceria TEXT,
    AvariasFrontais TEXT,
    AvariasTraseiras TEXT,
    AvariasLaterais TEXT,
    AmassadosBatidas TEXT,
    Arranhoes TEXT,
    EstadoPintura VARCHAR(50),
    
    -- Pneus e Rodas
    PneuDianteiroEsquerdo VARCHAR(50),
    PneuDianteiroEsquerdoDesgaste INT,
    PneuDianteiroEsquerdoCalibragem DECIMAL(4, 2),
    PneuDianteiroEsquerdoPressao DECIMAL(4, 2),
    PneuDianteiroEsquerdoEstado VARCHAR(50),
    PneuDianteiroEsquerdoAvarias TEXT,
    
    PneuDianteiroDireito VARCHAR(50),
    PneuDianteiroDireitoDesgaste INT,
    PneuDianteiroDireitoCalibragem DECIMAL(4, 2),
    PneuDianteiroDireitoPressao DECIMAL(4, 2),
    PneuDianteiroDireitoEstado VARCHAR(50),
    PneuDianteiroDireitoAvarias TEXT,
    
    PneuTraseiroEsquerdo VARCHAR(50),
    PneuTraseiroEsquerdoDesgaste INT,
    PneuTraseiroEsquerdoCalibragem DECIMAL(4, 2),
    PneuTraseiroEsquerdoPressao DECIMAL(4, 2),
    PneuTraseiroEsquerdoEstado VARCHAR(50),
    PneuTraseiroEsquerdoAvarias TEXT,
    
    PneuTraseiroDireito VARCHAR(50),
    PneuTraseiroDireitoDesgaste INT,
    PneuTraseiroDireitoCalibragem DECIMAL(4, 2),
    PneuTraseiroDireitoPressao DECIMAL(4, 2),
    PneuTraseiroDireitoEstado VARCHAR(50),
    PneuTraseiroDireitoAvarias TEXT,
    
    -- Interior do Veículo
    EstadoInterior TEXT,
    EstadoBancos VARCHAR(50),
    EstadoPainelControle VARCHAR(50),
    EstadoTapetes VARCHAR(50),
    EstadoPortaMalas VARCHAR(50),
    OdoresAnormais BOOLEAN DEFAULT FALSE,
    DescricaoOdores TEXT,
    
    -- Componentes e Acessórios Obrigatórios
    EstepeDisponivel BOOLEAN DEFAULT TRUE,
    EstadoEstepe VARCHAR(50),
    Macaco BOOLEAN DEFAULT TRUE,
    ChaveRoda BOOLEAN DEFAULT TRUE,
    Triangulo BOOLEAN DEFAULT TRUE,
    Extintor BOOLEAN DEFAULT TRUE,
    ValidadeExtintor DATE,
    DocumentosVeiculo BOOLEAN DEFAULT TRUE,
    ManualVeiculo BOOLEAN DEFAULT TRUE,
    ChaveReserva BOOLEAN DEFAULT FALSE,
    
    -- Luzes e Sinalização
    Farois BOOLEAN DEFAULT TRUE,
    FaroisAltos BOOLEAN DEFAULT TRUE,
    FaroisBaixos BOOLEAN DEFAULT TRUE,
    Lanternas BOOLEAN DEFAULT TRUE,
    SinalizadorasDianteiras BOOLEAN DEFAULT TRUE,
    SinalizadorasTraseiras BOOLEAN DEFAULT TRUE,
    LuzFreio BOOLEAN DEFAULT TRUE,
    LuzRe BOOLEAN DEFAULT TRUE,
    LuzPlaca BOOLEAN DEFAULT TRUE,
    
    -- Vidros e Espelhos
    ParabrisaDianteiro BOOLEAN DEFAULT TRUE,
    ParabrisaTraseiroBoolean BOOLEAN DEFAULT TRUE,
    VidrosDianteiros BOOLEAN DEFAULT TRUE,
    VidrosTraseiros BOOLEAN DEFAULT TRUE,
    RetrovisorInterno BOOLEAN DEFAULT TRUE,
    RetrovisorEsquerdo BOOLEAN DEFAULT TRUE,
    RetrovisorDireito BOOLEAN DEFAULT TRUE,
    TravamentosVidros BOOLEAN DEFAULT TRUE,
    
    -- Limpadores
    LimpadoresDianteiros BOOLEAN DEFAULT TRUE,
    LimpadoresTraseiros BOOLEAN DEFAULT TRUE,
    EstadoPalhetas VARCHAR(50),
    ReservatorioAguaLimpador BOOLEAN DEFAULT TRUE,
    
    -- Acessórios Presentes
    AcessoriosPresentes TEXT,
    ArCondicionado BOOLEAN DEFAULT FALSE,
    SistemaGPS BOOLEAN DEFAULT FALSE,
    SistemaSom BOOLEAN DEFAULT FALSE,
    AlarmeLavadeira BOOLEAN DEFAULT FALSE,
    CameradeRe BOOLEAN DEFAULT FALSE,
    SensorEstacionamento BOOLEAN DEFAULT FALSE,
    TapetesSobrepostos BOOLEAN DEFAULT FALSE,
    CapasBancos BOOLEAN DEFAULT FALSE,
    SuporteCelular BOOLEAN DEFAULT FALSE,
    CarregadorCelular BOOLEAN DEFAULT FALSE,
    CadeirinhaInfantil BOOLEAN DEFAULT FALSE,
    
    -- Avarias Gerais
    AvariasPrevias TEXT,
    AvariasEncontradas TEXT,
    DivergenciasEntradaSaida TEXT,
    
    -- Fotos da Vistoria
    FotosFrontal VARBINARY(MAX),
    FotosTraseira VARBINARY(MAX),
    FotosLateralEsquerda VARBINARY(MAX),
    FotosLateralDireita VARBINARY(MAX),
    FotosInterior VARBINARY(MAX),
    FotosPainel VARBINARY(MAX),
    FotosAvarias VARBINARY(MAX),
    FotosGerais VARBINARY(MAX),
    
    -- Observações e Assinaturas
    ObservacoesVistoria TEXT,
    RecomendacoesManutencao TEXT,
    AssinaturaCliente VARCHAR(255),
    AssinaturaResponsavel VARCHAR(255),
    DataAssinaturaCliente DATETIME,
    DataAssinaturaResponsavel DATETIME,
    VistoriaAprovada BOOLEAN DEFAULT TRUE,
    MotivoReprovacao TEXT,
    
    -- Controle
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (ID_Contrato) REFERENCES Contratos(ID_Contrato),
    FOREIGN KEY (ID_Veiculo) REFERENCES Veiculos(ID_Veiculo)
);

-- Tabela para multas e infrações
CREATE TABLE MultasInfracoes (
    ID_Multa INT PRIMARY KEY AUTO_INCREMENT,
    ID_Contrato INT NOT NULL,
    ID_Veiculo INT NOT NULL,
    ID_Cliente INT NOT NULL,
    NumeroAuto VARCHAR(50) UNIQUE,
    DataInfracao DATE NOT NULL,
    HoraInfracao TIME,
    LocalInfracao VARCHAR(255),
    TipoInfracao VARCHAR(100) NOT NULL,
    GravidadeInfracao ENUM('Leve', 'Media', 'Grave', 'Gravissima') NOT NULL,
    DescricaoInfracao TEXT,
    ValorMulta DECIMAL(10, 2) NOT NULL,
    PontosCarteira INT DEFAULT 0,
    StatusMulta ENUM('Pendente', 'Notificado', 'Pago', 'Contestado', 'Arquivado') DEFAULT 'Pendente',
    ResponsavelPagamento ENUM('Cliente', 'Locadora', 'Em Definicao') DEFAULT 'Em Definicao',
    DataPagamento DATE,
    DataVencimento DATE,
    ComprovanteMulta VARBINARY(MAX),
    ComprovanteNotificacao VARBINARY(MAX),
    ComprovantePagamento VARBINARY(MAX),
    Observacoes TEXT,
    FOREIGN KEY (ID_Contrato) REFERENCES Contratos(ID_Contrato),
    FOREIGN KEY (ID_Veiculo) REFERENCES Veiculos(ID_Veiculo),
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente)
);

-- Tabela para controle detalhado de parcelamento
CREATE TABLE Parcelas (
    ID_Parcela INT PRIMARY KEY AUTO_INCREMENT,
    ID_Pagamento INT NOT NULL,
    ID_Contrato INT NOT NULL,
    NumeroParcela INT NOT NULL,
    ValorParcela DECIMAL(10, 2) NOT NULL,
    DataVencimento DATE NOT NULL,
    DataPagamento DATE,
    StatusParcela ENUM('Pendente', 'Paga', 'Atrasada', 'Cancelada') DEFAULT 'Pendente',
    ValorPago DECIMAL(10, 2),
    JurosMora DECIMAL(10, 2) DEFAULT 0,
    MultaAtraso DECIMAL(10, 2) DEFAULT 0,
    Desconto DECIMAL(10, 2) DEFAULT 0,
    ComprovanteParcela VARCHAR(255),
    FormaPagamentoParcela VARCHAR(50),
    ObservacoesParcela TEXT,
    FOREIGN KEY (ID_Pagamento) REFERENCES Pagamentos(ID_Pagamento),
    FOREIGN KEY (ID_Contrato) REFERENCES Contratos(ID_Contrato)
);

-- Tabela para cadastro de fornecedores
CREATE TABLE Fornecedores (
    ID_Fornecedor INT PRIMARY KEY AUTO_INCREMENT,
    NomeFornecedor VARCHAR(200) NOT NULL,
    NomeFantasia VARCHAR(200),
    CNPJ VARCHAR(18) UNIQUE NOT NULL,
    InscricaoEstadual VARCHAR(20),
    InscricaoMunicipal VARCHAR(20),
    
    -- Tipo de Serviço/Produto
    TipoServico ENUM('Pecas', 'Manutencao', 'Limpeza', 'Combustivel', 'Seguro', 'Rastreamento', 'Guincho', 'Despachante', 'Vistoria', 'Outros') NOT NULL,
    CategoriaProdutos TEXT,
    ServicosOferecidos TEXT,
    EspecialidadesFornecedor TEXT,
    
    -- Endereço Completo
    Endereco VARCHAR(255) NOT NULL,
    Numero VARCHAR(10),
    Complemento VARCHAR(100),
    Bairro VARCHAR(100),
    Cidade VARCHAR(100) NOT NULL,
    Estado VARCHAR(2) NOT NULL,
    CEP VARCHAR(10) NOT NULL,
    PontoReferencia VARCHAR(200),
    
    -- Contatos
    Telefone VARCHAR(15) NOT NULL,
    TelefoneSecundario VARCHAR(15),
    TelefoneComercial VARCHAR(15),
    Celular VARCHAR(15),
    Email VARCHAR(100) NOT NULL,
    EmailFinanceiro VARCHAR(100),
    EmailCompras VARCHAR(100),
    SiteWeb VARCHAR(150),
    
    -- Contatos Responsáveis
    ContatoResponsavel VARCHAR(100),
    CargoResponsavel VARCHAR(100),
    TelefoneResponsavel VARCHAR(15),
    EmailResponsavel VARCHAR(100),
    ContatoFinanceiro VARCHAR(100),
    TelefoneFinanceiro VARCHAR(15),
    ContatoComercial VARCHAR(100),
    TelefoneComercial VARCHAR(15),
    
    -- Dados Bancários
    Banco VARCHAR(100),
    Agencia VARCHAR(10),
    ContaBancaria VARCHAR(20),
    TipoConta VARCHAR(20),
    ChavePIX VARCHAR(100),
    
    -- Condições Comerciais
    PrazoEntrega INT DEFAULT 0,
    PrazoEntregaDescricao VARCHAR(100),
    FormasPagamento TEXT,
    CondicoesPagamento TEXT,
    PrazoPagamento INT DEFAULT 0,
    DescontoVolume DECIMAL(5, 2) DEFAULT 0,
    ValorMinimoPedido DECIMAL(10, 2) DEFAULT 0,
    FreteGratis BOOLEAN DEFAULT FALSE,
    ValorFreteGratis DECIMAL(10, 2),
    
    -- Status da Parceria
    StatusParceria ENUM('Ativa', 'Inativa', 'Bloqueada', 'Suspensa', 'Em Analise', 'Potencial') DEFAULT 'Ativa',
    DataInicioParceria DATE,
    DataFimParceria DATE,
    MotivoInativacao TEXT,
    
    -- Avaliação e Desempenho
    AvaliacaoMedia DECIMAL(3, 2),
    QuantidadeServicos INT DEFAULT 0,
    ValorTotalCompras DECIMAL(12, 2) DEFAULT 0,
    UltimaCompra DATE,
    UltimoServico DATE,
    TempoMedioAtendimento INT,
    IndiceQualidade DECIMAL(3, 2),
    IndicePontualidade DECIMAL(3, 2),
    
    -- Certificações e Documentos
    CertificacoesQualidade TEXT,
    AlvaraFuncionamento VARCHAR(50),
    ValidadeAlvara DATE,
    LicencaAmbiental VARCHAR(50),
    ValidadeLicenca DATE,
    DocumentosRegularidade TEXT,
    
    -- Observações e Histórico
    ObservacoesFornecedor TEXT,
    HistoricoServicos TEXT,
    PontosFortes TEXT,
    PontosMelhoria TEXT,
    
    -- Controle
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tabela para cadastro de oficinas parceiras (expandida)
CREATE TABLE Oficinas (
    ID_Oficina INT PRIMARY KEY AUTO_INCREMENT,
    ID_Fornecedor INT,
    CodigoOficina VARCHAR(20) UNIQUE,
    NomeOficina VARCHAR(150) NOT NULL,
    NomeFantasia VARCHAR(150),
    CNPJ VARCHAR(18) UNIQUE NOT NULL,
    InscricaoEstadual VARCHAR(20),
    
    -- Tipo de Serviço
    TipoServico ENUM('Mecanica Geral', 'Eletrica', 'Funilaria', 'Pintura', 'Alinhamento', 'Balanceamento', 'Ar Condicionado', 'Suspensao', 'Freios', 'Injecao Eletronica', 'Multiplas') NOT NULL,
    EspecialidadesOficina TEXT,
    MarcasAtendidas TEXT,
    ServicosOferecidos TEXT,
    
    -- Endereço Completo
    Endereco VARCHAR(255) NOT NULL,
    Numero VARCHAR(10),
    Complemento VARCHAR(100),
    Bairro VARCHAR(100),
    Cidade VARCHAR(100) NOT NULL,
    Estado VARCHAR(2) NOT NULL,
    CEP VARCHAR(10) NOT NULL,
    
    -- Contatos
    Telefone VARCHAR(15) NOT NULL,
    TelefoneSecundario VARCHAR(15),
    TelefoneEmergencia VARCHAR(15),
    Email VARCHAR(100),
    SiteWeb VARCHAR(150),
    
    -- Responsáveis
    ContatoResponsavel VARCHAR(100),
    CargoResponsavel VARCHAR(100),
    TelefoneResponsavel VARCHAR(15),
    EmailResponsavel VARCHAR(100),
    
    -- Horário de Funcionamento
    HorarioFuncionamento TEXT,
    HorarioAbertura TIME,
    HorarioFechamento TIME,
    FuncionaFinalSemana BOOLEAN DEFAULT FALSE,
    FuncionaSabado BOOLEAN DEFAULT FALSE,
    FuncionaDomingo BOOLEAN DEFAULT FALSE,
    AtendimentoEmergencia24h BOOLEAN DEFAULT FALSE,
    
    -- Infraestrutura
    QuantidadeBoxes INT DEFAULT 1,
    CapacidadeAtendimento INT DEFAULT 1,
    PossuiGuincho BOOLEAN DEFAULT FALSE,
    RaioAtendimentoGuincho INT DEFAULT 0,
    PossuiCarroReserva BOOLEAN DEFAULT FALSE,
    QuantidadeCarrosReserva INT DEFAULT 0,
    PossuiLavagem BOOLEAN DEFAULT FALSE,
    PossuiEstacionamento BOOLEAN DEFAULT FALSE,
    
    -- Certificações e Qualificações
    CertificacoesQualidade TEXT,
    Credenciamentos TEXT,
    TecnicosCertificados INT DEFAULT 0,
    
    -- Condições Comerciais
    FormasPagamento TEXT,
    PrazoPagamento INT DEFAULT 0,
    DescontoLocadora DECIMAL(5, 2) DEFAULT 0,
    ValorHoraMaoObra DECIMAL(10, 2),
    PrazoMedioServico INT,
    GarantiaServicos INT DEFAULT 90,
    
    -- Status da Parceria
    StatusParceria ENUM('Ativa', 'Inativa', 'Bloqueada', 'Suspensa', 'Preferencial', 'Em Analise') DEFAULT 'Ativa',
    NivelParceria ENUM('Bronze', 'Prata', 'Ouro', 'Platina') DEFAULT 'Bronze',
    DataInicioParceria DATE,
    DataFimParceria DATE,
    ContratoVigente BOOLEAN DEFAULT FALSE,
    NumeroContrato VARCHAR(50),
    ValidadeContrato DATE,
    
    -- Avaliação e Desempenho
    AvaliacaoMedia DECIMAL(3, 2),
    QuantidadeServicosRealizados INT DEFAULT 0,
    ValorTotalServicos DECIMAL(12, 2) DEFAULT 0,
    UltimoServico DATE,
    TempoMedioAtendimento INT,
    IndiceQualidade DECIMAL(3, 2),
    IndicePontualidade DECIMAL(3, 2),
    IndiceRetrabalho DECIMAL(3, 2),
    
    -- Histórico de Serviços
    HistoricoServicos TEXT,
    PontosFortes TEXT,
    PontosMelhoria TEXT,
    Observacoes TEXT,
    
    -- Geolocalização
    Latitude DECIMAL(10, 8),
    Longitude DECIMAL(11, 8),
    DistanciaFilialPrincipal DECIMAL(10, 2),
    
    -- Controle
    StatusOficina ENUM('Ativa', 'Inativa', 'Bloqueada', 'Suspensa') DEFAULT 'Ativa',
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (ID_Fornecedor) REFERENCES Fornecedores(ID_Fornecedor)
);

-- Tabela para histórico de serviços dos fornecedores
CREATE TABLE HistoricoServicosFornecedores (
    ID_HistoricoServico INT PRIMARY KEY AUTO_INCREMENT,
    ID_Fornecedor INT NOT NULL,
    ID_Oficina INT,
    ID_Manutencao INT,
    TipoServico VARCHAR(100) NOT NULL,
    DescricaoServico TEXT,
    DataServico DATE NOT NULL,
    DataSolicitacao DATE,
    DataConclusao DATE,
    PrazoEstimado INT,
    PrazoRealizado INT,
    ValorOrcado DECIMAL(10, 2),
    ValorCobrado DECIMAL(10, 2),
    ValorPago DECIMAL(10, 2),
    FormaPagamento VARCHAR(50),
    StatusServico ENUM('Solicitado', 'Orcamento', 'Aprovado', 'Em Andamento', 'Concluido', 'Cancelado', 'Pendente Pagamento') DEFAULT 'Solicitado',
    QualidadeServico INT CHECK (QualidadeServico BETWEEN 1 AND 5),
    PontualidadeServico INT CHECK (PontualidadeServico BETWEEN 1 AND 5),
    AtendimentoServico INT CHECK (AtendimentoServico BETWEEN 1 AND 5),
    AvaliacaoGeral INT CHECK (AvaliacaoGeral BETWEEN 1 AND 5),
    RecomendaFornecedor BOOLEAN,
    OcorrenciasProblemas TEXT,
    Observacoes TEXT,
    ResponsavelAvaliacao VARCHAR(100),
    DataAvaliacao DATETIME,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Fornecedor) REFERENCES Fornecedores(ID_Fornecedor),
    FOREIGN KEY (ID_Oficina) REFERENCES Oficinas(ID_Oficina),
    FOREIGN KEY (ID_Manutencao) REFERENCES Manutencoes(ID_Manutencao)
);

-- Tabela para avaliações e feedbacks dos fornecedores
CREATE TABLE AvaliacoesFornecedores (
    ID_Avaliacao INT PRIMARY KEY AUTO_INCREMENT,
    ID_Fornecedor INT NOT NULL,
    ID_Oficina INT,
    ID_HistoricoServico INT,
    TipoAvaliacao ENUM('Servico', 'Produto', 'Atendimento', 'Entrega', 'Qualidade', 'Geral') NOT NULL,
    DataAvaliacao DATETIME NOT NULL,
    NotaGeral INT CHECK (NotaGeral BETWEEN 1 AND 5) NOT NULL,
    NotaQualidade INT CHECK (NotaQualidade BETWEEN 1 AND 5),
    NotaAtendimento INT CHECK (NotaAtendimento BETWEEN 1 AND 5),
    NotaPrazo INT CHECK (NotaPrazo BETWEEN 1 AND 5),
    NotaPreco INT CHECK (NotaPreco BETWEEN 1 AND 5),
    ComentarioAvaliacao TEXT,
    PontosPositivos TEXT,
    PontosNegativos TEXT,
    RecomendaFornecedor BOOLEAN DEFAULT TRUE,
    PermiteContato BOOLEAN DEFAULT TRUE,
    AvaliadoPor VARCHAR(100),
    CargoAvaliador VARCHAR(100),
    StatusAvaliacao ENUM('Publicada', 'Pendente', 'Arquivada') DEFAULT 'Publicada',
    RespostaFornecedor TEXT,
    DataResposta DATETIME,
    FOREIGN KEY (ID_Fornecedor) REFERENCES Fornecedores(ID_Fornecedor),
    FOREIGN KEY (ID_Oficina) REFERENCES Oficinas(ID_Oficina),
    FOREIGN KEY (ID_HistoricoServico) REFERENCES HistoricoServicosFornecedores(ID_HistoricoServico)
);

-- Tabela para cadastro de peças (expandida)
CREATE TABLE Pecas (
    ID_Peca INT PRIMARY KEY AUTO_INCREMENT,
    CodigoPeca VARCHAR(50) UNIQUE NOT NULL,
    NomePeca VARCHAR(150) NOT NULL,
    DescricaoPeca TEXT,
    CategoriaPeca VARCHAR(50) NOT NULL,
    SubCategoria VARCHAR(50),
    Fabricante VARCHAR(100),
    ModeloCompativel TEXT,
    MarcasCompativeis TEXT,
    UnidadeMedida VARCHAR(20) DEFAULT 'Unidade',
    
    -- Estoque
    QuantidadeEstoque INT DEFAULT 0,
    EstoqueMinimo INT DEFAULT 0,
    EstoqueMaximo INT DEFAULT 0,
    PontoReposicao INT DEFAULT 0,
    LocalizacaoEstoque VARCHAR(50),
    CorredorEstoque VARCHAR(20),
    PrateleiraEstoque VARCHAR(20),
    SetorEstoque VARCHAR(50),
    
    -- Custos e Preços
    PrecoCusto DECIMAL(10, 2),
    PrecoVenda DECIMAL(10, 2),
    MargemLucro DECIMAL(5, 2),
    CustoUnitario DECIMAL(10, 2) NOT NULL,
    CustoMedioUnitario DECIMAL(10, 2),
    ValorTotalEstoque DECIMAL(12, 2),
    
    -- Fornecedor
    ID_Fornecedor INT,
    CodigoFornecedorPeca VARCHAR(50),
    PrazoEntregaFornecedor INT,
    
    -- Controle de Entrada
    DataUltimaEntrada DATE,
    QuantidadeUltimaEntrada INT,
    DataProximaEntrada DATE,
    QuantidadePendente INT DEFAULT 0,
    NumeroNotaFiscal VARCHAR(50),
    
    -- Controle de Saída
    DataUltimaSaida DATE,
    QuantidadeUltimaSaida INT,
    QuantidadeReservada INT DEFAULT 0,
    
    -- Validade e Garantia
    PossuiValidade BOOLEAN DEFAULT FALSE,
    DataValidade DATE,
    PrazoGarantia INT,
    UnidadeGarantia VARCHAR(20),
    
    -- Status e Observações
    StatusPeca ENUM('Disponivel', 'Esgotada', 'Descontinuada', 'Em Pedido', 'Bloqueada', 'Quarentena') DEFAULT 'Disponivel',
    MotivoStatus TEXT,
    Criticidade ENUM('Baixa', 'Media', 'Alta', 'Critica') DEFAULT 'Media',
    PecaCritica BOOLEAN DEFAULT FALSE,
    Observacoes TEXT,
    
    -- Dimensões e Peso
    Peso DECIMAL(10, 3),
    Altura DECIMAL(10, 2),
    Largura DECIMAL(10, 2),
    Comprimento DECIMAL(10, 2),
    Volume DECIMAL(10, 3),
    
    -- Controle
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UsuarioCadastro VARCHAR(100),
    UsuarioUltimaAtualizacao VARCHAR(100),
    
    FOREIGN KEY (ID_Fornecedor) REFERENCES Fornecedores(ID_Fornecedor)
);

-- Tabela para movimentações de estoque de peças
CREATE TABLE MovimentacoesEstoque (
    ID_Movimentacao INT PRIMARY KEY AUTO_INCREMENT,
    ID_Peca INT NOT NULL,
    TipoMovimentacao ENUM('Entrada', 'Saida', 'Transferencia', 'Ajuste', 'Devolucao', 'Perda', 'Inventario') NOT NULL,
    DataMovimentacao DATETIME NOT NULL,
    Quantidade INT NOT NULL,
    QuantidadeAnterior INT,
    QuantidadePosterior INT,
    CustoUnitario DECIMAL(10, 2),
    ValorTotal DECIMAL(10, 2),
    LocalizacaoOrigem VARCHAR(50),
    LocalizacaoDestino VARCHAR(50),
    ID_FilialOrigem INT,
    ID_FilialDestino INT,
    ID_Manutencao INT,
    ID_Fornecedor INT,
    NumeroDocumento VARCHAR(50),
    NotaFiscal VARCHAR(50),
    Motivo VARCHAR(100),
    Observacoes TEXT,
    ResponsavelMovimentacao VARCHAR(100),
    ID_Usuario INT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Peca) REFERENCES Pecas(ID_Peca),
    FOREIGN KEY (ID_FilialOrigem) REFERENCES Filiais(ID_Filial),
    FOREIGN KEY (ID_FilialDestino) REFERENCES Filiais(ID_Filial),
    FOREIGN KEY (ID_Manutencao) REFERENCES Manutencoes(ID_Manutencao),
    FOREIGN KEY (ID_Fornecedor) REFERENCES Fornecedores(ID_Fornecedor)
);

-- Tabela para inventário de estoque
CREATE TABLE InventarioEstoque (
    ID_Inventario INT PRIMARY KEY AUTO_INCREMENT,
    NumeroInventario VARCHAR(50) UNIQUE NOT NULL,
    DataInventario DATE NOT NULL,
    DataInicio DATETIME NOT NULL,
    DataConclusao DATETIME,
    TipoInventario ENUM('Geral', 'Parcial', 'Rotativo', 'Ciclico') NOT NULL,
    StatusInventario ENUM('Planejado', 'Em Andamento', 'Concluido', 'Cancelado') DEFAULT 'Planejado',
    ID_Filial INT,
    SetorInventariado VARCHAR(100),
    ResponsavelInventario VARCHAR(100),
    ID_Usuario INT,
    QuantidadeItensContados INT DEFAULT 0,
    QuantidadeDivergencias INT DEFAULT 0,
    ValorTotalDivergencias DECIMAL(12, 2) DEFAULT 0,
    Observacoes TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Filial) REFERENCES Filiais(ID_Filial)
);

-- Tabela para itens do inventário
CREATE TABLE ItensInventario (
    ID_ItemInventario INT PRIMARY KEY AUTO_INCREMENT,
    ID_Inventario INT NOT NULL,
    ID_Peca INT NOT NULL,
    QuantidadeSistema INT NOT NULL,
    QuantidadeContada INT,
    Divergencia INT,
    TipoDivergencia ENUM('Sobra', 'Falta', 'Nenhuma') DEFAULT 'Nenhuma',
    ValorDivergencia DECIMAL(10, 2),
    Justificativa TEXT,
    AjusteRealizado BOOLEAN DEFAULT FALSE,
    DataContagem DATETIME,
    ContadorPor VARCHAR(100),
    Observacoes TEXT,
    FOREIGN KEY (ID_Inventario) REFERENCES InventarioEstoque(ID_Inventario),
    FOREIGN KEY (ID_Peca) REFERENCES Pecas(ID_Peca)
);

-- Tabela para usuários do sistema
CREATE TABLE Usuarios (
    ID_Usuario INT PRIMARY KEY AUTO_INCREMENT,
    NomeCompleto VARCHAR(200) NOT NULL,
    NomeUsuario VARCHAR(100) UNIQUE NOT NULL,
    Login VARCHAR(100) UNIQUE NOT NULL,
    Senha VARCHAR(255) NOT NULL,
    HashSenha VARCHAR(255),
    SaltSenha VARCHAR(100),
    
    -- Dados Pessoais
    CPF VARCHAR(14) UNIQUE NOT NULL,
    RG VARCHAR(20),
    Email VARCHAR(100) UNIQUE NOT NULL,
    EmailCorporativo VARCHAR(100),
    Telefone VARCHAR(15),
    TelefoneEmergencia VARCHAR(15),
    DataNascimento DATE,
    
    -- Cargo e Departamento
    Cargo VARCHAR(100) NOT NULL,
    Departamento VARCHAR(100),
    ID_Filial INT,
    ID_FuncionarioFilial INT,
    Setor VARCHAR(100),
    Superior VARCHAR(100),
    ID_Superior INT,
    
    -- Nível de Acesso
    NivelAcesso ENUM('Administrador', 'Gerente', 'Supervisor', 'Operador', 'Atendente', 'Consulta', 'Financeiro', 'Manutencao') NOT NULL,
    TipoUsuario ENUM('Interno', 'Externo', 'Sistema', 'API') DEFAULT 'Interno',
    PerfilAcesso VARCHAR(50),
    ID_Perfil INT,
    
    -- Controle de Acesso
    StatusUsuario ENUM('Ativo', 'Inativo', 'Bloqueado', 'Suspenso', 'Ferias', 'Aguardando Ativacao') DEFAULT 'Aguardando Ativacao',
    MotivoInativacao TEXT,
    DataInativacao DATETIME,
    
    -- Controle de Sessão
    UltimoAcesso DATETIME,
    UltimoIP VARCHAR(45),
    UltimoDispositivo VARCHAR(200),
    UltimoNavegador VARCHAR(100),
    TentativasLogin INT DEFAULT 0,
    DataUltimaTentativa DATETIME,
    DataBloqueio DATETIME,
    MotivoBloqueio TEXT,
    
    -- Senha e Segurança
    DataUltimaAlteracaoSenha DATETIME,
    SenhaTemporaria BOOLEAN DEFAULT FALSE,
    RequererTrocaSenha BOOLEAN DEFAULT TRUE,
    DataExpiracaoSenha DATE,
    PerguntaSeguranca TEXT,
    RespostaSeguranca VARCHAR(255),
    AutenticacaoDoisFatores BOOLEAN DEFAULT FALSE,
    TokenAutenticacao VARCHAR(255),
    
    -- Permissões Especiais
    AcessoTotal BOOLEAN DEFAULT FALSE,
    AcessoRelatorios BOOLEAN DEFAULT FALSE,
    AcessoFinanceiro BOOLEAN DEFAULT FALSE,
    PodeExcluir BOOLEAN DEFAULT FALSE,
    PodeAprovar BOOLEAN DEFAULT FALSE,
    PodeExportar BOOLEAN DEFAULT FALSE,
    
    -- Controle de Filiais
    AcessoTodasFiliais BOOLEAN DEFAULT FALSE,
    FiliaisPermitidas TEXT,
    
    -- Horário de Acesso
    HorarioInicioAcesso TIME,
    HorarioFimAcesso TIME,
    AcessoFinalSemana BOOLEAN DEFAULT TRUE,
    
    -- Observações
    Observacoes TEXT,
    HistoricoAlteracoes TEXT,
    
    -- Controle
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CadastradoPor VARCHAR(100),
    ID_UsuarioCadastro INT,
    
    FOREIGN KEY (ID_Filial) REFERENCES Filiais(ID_Filial),
    FOREIGN KEY (ID_FuncionarioFilial) REFERENCES FuncionariosFiliais(ID_Funcionario),
    FOREIGN KEY (ID_Superior) REFERENCES Usuarios(ID_Usuario)
);

-- Tabela para perfis de acesso
CREATE TABLE PerfisAcesso (
    ID_Perfil INT PRIMARY KEY AUTO_INCREMENT,
    NomePerfil VARCHAR(100) UNIQUE NOT NULL,
    DescricaoPerfil TEXT,
    NivelHierarquia INT DEFAULT 1,
    PerfilSistema BOOLEAN DEFAULT FALSE,
    PerfilAtivo BOOLEAN DEFAULT TRUE,
    Observacoes TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Tabela para permissões do sistema
CREATE TABLE Permissoes (
    ID_Permissao INT PRIMARY KEY AUTO_INCREMENT,
    NomePermissao VARCHAR(100) UNIQUE NOT NULL,
    DescricaoPermissao TEXT,
    Modulo VARCHAR(50) NOT NULL,
    Funcionalidade VARCHAR(100) NOT NULL,
    TipoPermissao ENUM('Leitura', 'Criacao', 'Edicao', 'Exclusao', 'Aprovacao', 'Exportacao', 'Importacao', 'Administracao') NOT NULL,
    CodigoPermissao VARCHAR(50) UNIQUE NOT NULL,
    PermissaoCritica BOOLEAN DEFAULT FALSE,
    PermissaoAtiva BOOLEAN DEFAULT TRUE,
    Observacoes TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela para relacionar perfis e permissões
CREATE TABLE PerfilPermissoes (
    ID_PerfilPermissao INT PRIMARY KEY AUTO_INCREMENT,
    ID_Perfil INT NOT NULL,
    ID_Permissao INT NOT NULL,
    PermissaoConcedida BOOLEAN DEFAULT TRUE,
    DataConcessao DATETIME DEFAULT CURRENT_TIMESTAMP,
    ConcessaoPor VARCHAR(100),
    ID_UsuarioConcessao INT,
    Observacoes TEXT,
    FOREIGN KEY (ID_Perfil) REFERENCES PerfisAcesso(ID_Perfil),
    FOREIGN KEY (ID_Permissao) REFERENCES Permissoes(ID_Permissao),
    UNIQUE KEY unique_perfil_permissao (ID_Perfil, ID_Permissao)
);

-- Tabela para permissões específicas de usuários
CREATE TABLE UsuarioPermissoes (
    ID_UsuarioPermissao INT PRIMARY KEY AUTO_INCREMENT,
    ID_Usuario INT NOT NULL,
    ID_Permissao INT NOT NULL,
    PermissaoConcedida BOOLEAN DEFAULT TRUE,
    DataConcessao DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataExpiracao DATETIME,
    ConcessaoPor VARCHAR(100),
    ID_UsuarioConcessao INT,
    MotivoConcessao TEXT,
    Observacoes TEXT,
    FOREIGN KEY (ID_Usuario) REFERENCES Usuarios(ID_Usuario),
    FOREIGN KEY (ID_Permissao) REFERENCES Permissoes(ID_Permissao),
    UNIQUE KEY unique_usuario_permissao (ID_Usuario, ID_Permissao)
);

-- Tabela para log de acessos
CREATE TABLE LogAcessos (
    ID_LogAcesso INT PRIMARY KEY AUTO_INCREMENT,
    ID_Usuario INT NOT NULL,
    DataHoraAcesso DATETIME NOT NULL,
    DataHoraSaida DATETIME,
    TipoAcesso ENUM('Login', 'Logout', 'Timeout', 'Erro', 'Bloqueio') NOT NULL,
    StatusAcesso ENUM('Sucesso', 'Falha', 'Bloqueado') NOT NULL,
    EnderecoIP VARCHAR(45),
    Dispositivo VARCHAR(200),
    NavegadorVersao VARCHAR(100),
    SistemaOperacional VARCHAR(100),
    Localizacao VARCHAR(100),
    MotivoFalha TEXT,
    DuracaoSessao INT,
    FOREIGN KEY (ID_Usuario) REFERENCES Usuarios(ID_Usuario)
);

-- Tabela para log de atividades do sistema
CREATE TABLE LogAtividades (
    ID_LogAtividade INT PRIMARY KEY AUTO_INCREMENT,
    ID_Usuario INT NOT NULL,
    DataHoraAtividade DATETIME NOT NULL,
    Modulo VARCHAR(50) NOT NULL,
    Funcionalidade VARCHAR(100) NOT NULL,
    TipoAcao ENUM('Criacao', 'Leitura', 'Edicao', 'Exclusao', 'Aprovacao', 'Cancelamento', 'Exportacao', 'Importacao') NOT NULL,
    DescricaoAtividade TEXT,
    TabelaAfetada VARCHAR(100),
    IDRegistroAfetado INT,
    DadosAnteriores TEXT,
    DadosNovos TEXT,
    EnderecoIP VARCHAR(45),
    Resultado ENUM('Sucesso', 'Falha', 'Parcial') DEFAULT 'Sucesso',
    MensagemErro TEXT,
    FOREIGN KEY (ID_Usuario) REFERENCES Usuarios(ID_Usuario)
);

-- Tabela para relacionar manutenções e peças utilizadas
CREATE TABLE ManutencaoPecas (
    ID_ManutencaoPeca INT PRIMARY KEY AUTO_INCREMENT,
    ID_Manutencao INT NOT NULL,
    ID_Peca INT NOT NULL,
    Quantidade INT NOT NULL DEFAULT 1,
    PrecoUnitario DECIMAL(10, 2) NOT NULL,
    PrecoTotal DECIMAL(10, 2) NOT NULL,
    Observacoes TEXT,
    FOREIGN KEY (ID_Manutencao) REFERENCES Manutencoes(ID_Manutencao),
    FOREIGN KEY (ID_Peca) REFERENCES Pecas(ID_Peca)
);

-- Tabela para cadastro de seguradoras
CREATE TABLE Seguradoras (
    ID_Seguradora INT PRIMARY KEY AUTO_INCREMENT,
    NomeSeguradora VARCHAR(150) NOT NULL,
    CNPJ VARCHAR(18) UNIQUE,
    Telefone VARCHAR(15),
    TelefoneEmergencia VARCHAR(15),
    Email VARCHAR(100),
    SiteWeb VARCHAR(150),
    Endereco VARCHAR(255),
    Cidade VARCHAR(100),
    Estado VARCHAR(2),
    CEP VARCHAR(10),
    ContatoResponsavel VARCHAR(100),
    TiposCobertura TEXT,
    PrazoAnalise INT,
    StatusSeguradora ENUM('Ativa', 'Inativa', 'Bloqueada') DEFAULT 'Ativa',
    AvaliacaoMedia DECIMAL(3, 2),
    ObservacoesSeguradora TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela para seguros e coberturas dos veículos
CREATE TABLE SegurosCobertura (
    ID_Protecao INT PRIMARY KEY AUTO_INCREMENT,
    ID_Veiculo INT NOT NULL,
    ID_Seguradora INT NOT NULL,
    ID_Contrato INT,
    TipoProtecao ENUM('Seguro Total', 'Seguro Parcial', 'Protecao Terceiros', 'Protecao Vidros', 'Protecao Roubo Furto', 'Protecao Colisao', 'Protecao Incendio', 'Assistencia 24h', 'Carro Reserva', 'Outras') NOT NULL,
    NomeProtecao VARCHAR(150),
    NumeroApolice VARCHAR(50) UNIQUE NOT NULL,
    DataInicio DATE NOT NULL,
    DataTermino DATE NOT NULL,
    DataVencimento DATE,
    ValorApolice DECIMAL(10, 2) NOT NULL,
    ValorPremio DECIMAL(10, 2),
    ValorFranquia DECIMAL(10, 2) DEFAULT 0,
    PercentualFranquia DECIMAL(5, 2),
    ItensCobertos TEXT NOT NULL,
    LimitesCobertura TEXT,
    LimiteIndenizacao DECIMAL(12, 2),
    LimiteDanosMateriais DECIMAL(10, 2),
    LimiteDanosCorporais DECIMAL(10, 2),
    LimiteDanosMorais DECIMAL(10, 2),
    CondicoesValidade TEXT,
    Restricoes TEXT,
    CarenciaAtivacao INT DEFAULT 0,
    CoberturaNacional BOOLEAN DEFAULT TRUE,
    CoberturaInternacional BOOLEAN DEFAULT FALSE,
    AssistenciaReboque BOOLEAN DEFAULT FALSE,
    AssistenciaVidros BOOLEAN DEFAULT FALSE,
    CarroReserva BOOLEAN DEFAULT FALSE,
    DiasCarroReserva INT DEFAULT 0,
    StatusProtecao ENUM('Ativa', 'Vencida', 'Cancelada', 'Suspensa', 'Em Analise') DEFAULT 'Ativa',
    MotivoInativacao TEXT,
    DataCancelamento DATE,
    ApoliceDigital VARBINARY(MAX),
    ContratoSeguro VARBINARY(MAX),
    DocumentosAdicionais TEXT,
    Observacoes TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    DataUltimaAtualizacao DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Veiculo) REFERENCES Veiculos(ID_Veiculo),
    FOREIGN KEY (ID_Seguradora) REFERENCES Seguradoras(ID_Seguradora),
    FOREIGN KEY (ID_Contrato) REFERENCES Contratos(ID_Contrato)
);

-- Tabela para coberturas específicas de cada apólice
CREATE TABLE CoberturasApolice (
    ID_CoberturaApolice INT PRIMARY KEY AUTO_INCREMENT,
    ID_Protecao INT NOT NULL,
    TipoCobertura VARCHAR(100) NOT NULL,
    DescricaoCobertura TEXT,
    ValorLimite DECIMAL(10, 2),
    Franquia DECIMAL(10, 2) DEFAULT 0,
    Observacoes TEXT,
    FOREIGN KEY (ID_Protecao) REFERENCES SegurosCobertura(ID_Protecao)
);

-- Tabela para sinistros relacionados aos seguros
CREATE TABLE SinistrosSeguro (
    ID_SinistroSeguro INT PRIMARY KEY AUTO_INCREMENT,
    ID_Protecao INT NOT NULL,
    ID_Ocorrencia INT,
    ID_Seguradora INT NOT NULL,
    NumeroSinistro VARCHAR(50) UNIQUE NOT NULL,
    DataSinistro DATE NOT NULL,
    DataAbertura DATE NOT NULL,
    TipoSinistro VARCHAR(100) NOT NULL,
    DescricaoSinistro TEXT NOT NULL,
    ValorReclamado DECIMAL(10, 2) NOT NULL,
    ValorAprovado DECIMAL(10, 2),
    ValorPago DECIMAL(10, 2),
    ValorFranquiaPago DECIMAL(10, 2),
    StatusSinistro ENUM('Aberto', 'Em Analise', 'Aprovado', 'Reprovado', 'Pago', 'Arquivado', 'Contestado') DEFAULT 'Aberto',
    DataAprovacao DATE,
    DataPagamento DATE,
    MotivoReprovacao TEXT,
    PericiaNecessaria BOOLEAN DEFAULT FALSE,
    DataPericia DATE,
    LaudoPericial VARBINARY(MAX),
    DocumentosSinistro TEXT,
    ResponsavelAnalise VARCHAR(100),
    Observacoes TEXT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Protecao) REFERENCES SegurosCobertura(ID_Protecao),
    FOREIGN KEY (ID_Ocorrencia) REFERENCES Ocorrencias(ID_Ocorrencia),
    FOREIGN KEY (ID_Seguradora) REFERENCES Seguradoras(ID_Seguradora)
);

-- Tabela para acompanhamento detalhado de sinistros
CREATE TABLE AcompanhamentoSinistros (
    ID_Acompanhamento INT PRIMARY KEY AUTO_INCREMENT,
    ID_Ocorrencia INT NOT NULL,
    DataAcompanhamento DATETIME NOT NULL,
    TipoAtualizacao VARCHAR(100),
    DescricaoAtualizacao TEXT NOT NULL,
    ResponsavelAtualizacao VARCHAR(100),
    StatusAnterior VARCHAR(50),
    StatusNovo VARCHAR(50),
    ValorAnterior DECIMAL(10, 2),
    ValorNovo DECIMAL(10, 2),
    DocumentosAnexados TEXT,
    Observacoes TEXT,
    FOREIGN KEY (ID_Ocorrencia) REFERENCES Ocorrencias(ID_Ocorrencia)
);

-- Tabela para documentos relacionados às ocorrências
CREATE TABLE DocumentosOcorrencias (
    ID_Documento INT PRIMARY KEY AUTO_INCREMENT,
    ID_Ocorrencia INT NOT NULL,
    TipoDocumento ENUM('Boletim Ocorrencia', 'Laudo Pericial', 'Foto', 'Video', 'Orcamento', 'Nota Fiscal', 'Parecer Seguro', 'Outro') NOT NULL,
    NomeDocumento VARCHAR(200) NOT NULL,
    CaminhoArquivo VARCHAR(255),
    URLDocumento VARCHAR(255),
    Descricao TEXT,
    DataUpload DATETIME DEFAULT CURRENT_TIMESTAMP,
    TamanhoArquivo BIGINT,
    FormatoArquivo VARCHAR(10),
    UploadPor VARCHAR(100),
    FOREIGN KEY (ID_Ocorrencia) REFERENCES Ocorrencias(ID_Ocorrencia)
);

-- Tabela para itens customizáveis de vistoria
CREATE TABLE ItensVistoria (
    ID_ItemVistoria INT PRIMARY KEY AUTO_INCREMENT,
    NomeItem VARCHAR(150) NOT NULL,
    CategoriaItem VARCHAR(50),
    DescricaoItem TEXT,
    TipoResposta ENUM('Boolean', 'Texto', 'Opcao Multipla', 'Numerico', 'Foto') NOT NULL,
    OpcoesResposta TEXT,
    Obrigatorio BOOLEAN DEFAULT FALSE,
    AtivoVistoria BOOLEAN DEFAULT TRUE,
    OrdemExibicao INT,
    DataCadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Tabela para respostas dos itens de vistoria
CREATE TABLE VistoriaItensRespostas (
    ID_Resposta INT PRIMARY KEY AUTO_INCREMENT,
    ID_Vistoria INT NOT NULL,
    ID_ItemVistoria INT NOT NULL,
    RespostaTexto TEXT,
    RespostaBoolean BOOLEAN,
    RespostaNumerico DECIMAL(10, 2),
    RespostaOpcao VARCHAR(100),
    RespostaFoto VARBINARY(MAX),
    ObservacaoResposta TEXT,
    FOREIGN KEY (ID_Vistoria) REFERENCES ChecklistVistoria(ID_Vistoria),
    FOREIGN KEY (ID_ItemVistoria) REFERENCES ItensVistoria(ID_ItemVistoria)
);

-- Tabela para histórico de condutores por contrato
CREATE TABLE HistoricoCondutores (
    ID_HistoricoCondutor INT PRIMARY KEY AUTO_INCREMENT,
    ID_Contrato INT NOT NULL,
    ID_MotoristaAdicional INT,
    ID_Cliente INT,
    NomeCondutor VARCHAR(200) NOT NULL,
    CPFCondutor VARCHAR(14) NOT NULL,
    CNHCondutor VARCHAR(20),
    DataInicioConducao DATETIME NOT NULL,
    DataFimConducao DATETIME,
    KmInicial DECIMAL(10, 2),
    KmFinal DECIMAL(10, 2),
    TempoConducao INT,
    LocalRetirada VARCHAR(100),
    LocalDevolucao VARCHAR(100),
    OcorrenciasDurante TEXT,
    AvaliacaoConducao INT CHECK (AvaliacaoConducao BETWEEN 1 AND 5),
    Observacoes TEXT,
    FOREIGN KEY (ID_Contrato) REFERENCES Contratos(ID_Contrato),
    FOREIGN KEY (ID_MotoristaAdicional) REFERENCES MotoristasAdicionais(ID_MotoristaAdicional),
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente)
);

-- Tabela para validações de CNH
CREATE TABLE ValidacoesCNH (
    ID_Validacao INT PRIMARY KEY AUTO_INCREMENT,
    ID_MotoristaAdicional INT,
    ID_Cliente INT,
    NumeroCNH VARCHAR(20) NOT NULL,
    TipoValidacao ENUM('Manual', 'DETRAN', 'Serpro', 'API Externa', 'Biometria') NOT NULL,
    DataValidacao DATETIME NOT NULL,
    StatusValidacao ENUM('Valida', 'Invalida', 'Vencida', 'Suspensa', 'Cassada', 'Erro Validacao') NOT NULL,
    CNHAtiva BOOLEAN DEFAULT TRUE,
    CNHVencida BOOLEAN DEFAULT FALSE,
    DataVencimento DATE,
    PossuiRestricoes BOOLEAN DEFAULT FALSE,
    RestricoesCNH TEXT,
    PontosCarteira INT DEFAULT 0,
    SuspensaoCNH BOOLEAN DEFAULT FALSE,
    MotivoSuspensao TEXT,
    DataSuspensao DATE,
    DataRetornoSuspensao DATE,
    ResponsavelValidacao VARCHAR(100),
    SistemaValidacao VARCHAR(50),
    CodigoRetorno VARCHAR(50),
    MensagemRetorno TEXT,
    DadosRetornoCompleto TEXT,
    Observacoes TEXT,
    FOREIGN KEY (ID_MotoristaAdicional) REFERENCES MotoristasAdicionais(ID_MotoristaAdicional),
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente)
);

-- Tabela para infrações dos condutores
CREATE TABLE InfracoesCondutores (
    ID_InfracaoCondutor INT PRIMARY KEY AUTO_INCREMENT,
    ID_MotoristaAdicional INT,
    ID_Cliente INT,
    NumeroCNH VARCHAR(20) NOT NULL,
    DataInfracao DATE NOT NULL,
    CodigoInfracao VARCHAR(20),
    DescricaoInfracao TEXT,
    GravidadeInfracao ENUM('Leve', 'Media', 'Grave', 'Gravissima') NOT NULL,
    PontosInfracao INT NOT NULL,
    ValorMulta DECIMAL(10, 2),
    LocalInfracao VARCHAR(255),
    StatusInfracao VARCHAR(50),
    FonteDados VARCHAR(100),
    DataConsulta DATETIME,
    FOREIGN KEY (ID_MotoristaAdicional) REFERENCES MotoristasAdicionais(ID_MotoristaAdicional),
    FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente)
);
