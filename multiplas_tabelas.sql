-- =====================================================
-- CONSULTAS COM MÚLTIPLAS TABELAS (JOIN)
-- BD_AssociacaoVeiculos - Sistema de Locação de Veículos
-- =====================================================

USE BD_AssociacaoVeiculos;

-- Tabelas disponíveis
-- SELECT * FROM Contratos;
-- SELECT * FROM Clientes;
-- SELECT * FROM Veiculos;
-- SELECT * FROM Usuarios;
-- SELECT * FROM Fornecedores;
-- SELECT * FROM Pagamentos;

-- Contratos com informações de clientes e veículos
SELECT 
    co.ID_Contrato,
    co.NumeroContrato,
    cl.NomeCompleto AS Nome_Cliente,
    ve.Marca,
    ve.Modelo AS Modelo_Veiculo,
    co.DataRetirada,
    co.DataDevolucaoPrevista,
    co.ValorTotal,
    co.StatusContrato
FROM Contratos co
INNER JOIN Clientes cl ON co.ID_Cliente = cl.ID_Cliente
INNER JOIN Veiculos ve ON co.ID_Veiculo = ve.ID_Veiculo
ORDER BY co.DataRetirada DESC;

-- Pagamentos com informações do contrato e cliente
SELECT 
    p.ID_Pagamento,
    p.NumeroTransacao,
    c.NumeroContrato,
    cl.NomeCompleto AS Nome_Cliente,
    p.ValorTotal,
    p.ValorPago,
    p.FormaPagamento,
    p.StatusPagamento,
    p.DataPagamento
FROM Pagamentos p
INNER JOIN Contratos c ON p.ID_Contrato = c.ID_Contrato
INNER JOIN Clientes cl ON c.ID_Cliente = cl.ID_Cliente
ORDER BY p.DataPagamento DESC;

-- Manutenções com informações de veículos e oficinas
SELECT 
    m.NumeroOS,
    v.Marca,
    v.Modelo,
    v.Placa,
    o.NomeOficina,
    m.TipoManutencao,
    m.DescricaoServico,
    m.CustoTotal,
    m.StatusManutencao,
    m.DataManutencao
FROM Manutencoes m
INNER JOIN Veiculos v ON m.ID_Veiculo = v.ID_Veiculo
LEFT JOIN Oficinas o ON m.ID_Oficina = o.ID_Oficina
ORDER BY m.DataManutencao DESC;