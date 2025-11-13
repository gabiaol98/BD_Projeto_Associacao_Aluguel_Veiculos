USE BD_AssociacaoVeiculos;

-- Análise completa de contratos e receitas por filial
WITH ContratosPorFilial AS (
    SELECT 
        f.NomeFilial,
        f.Cidade,
        f.Estado,
        COUNT(DISTINCT c.ID_Contrato) AS TotalContratos,
        COUNT(DISTINCT CASE WHEN c.StatusContrato = 'Ativo' THEN c.ID_Contrato END) AS ContratosAtivos,
        COUNT(DISTINCT CASE WHEN c.StatusContrato = 'Concluido' THEN c.ID_Contrato END) AS ContratosConcluidos,
        SUM(c.ValorTotal) AS ReceitaTotal,
        AVG(c.ValorTotal) AS TicketMedio,
        AVG(c.QuantidadeDias) AS MediaDiasLocacao
    FROM Filiais f
    LEFT JOIN Contratos c ON c.ID_FilialRetirada = f.ID_Filial
    WHERE c.DataRetirada >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
    GROUP BY f.ID_Filial, f.NomeFilial, f.Cidade, f.Estado
),
VeiculosPorFilial AS (
    SELECT 
        f.ID_Filial,
        COUNT(v.ID_Veiculo) AS TotalVeiculos,
        SUM(CASE WHEN v.Status = 'Disponivel' THEN 1 ELSE 0 END) AS VeiculosDisponiveis,
        SUM(CASE WHEN v.Status = 'Alugado' THEN 1 ELSE 0 END) AS VeiculosAlugados,
        SUM(CASE WHEN v.Status = 'Manutencao' THEN 1 ELSE 0 END) AS VeiculosManutencao,
        ROUND(SUM(CASE WHEN v.Status = 'Alugado' THEN 1 ELSE 0 END) * 100.0 / COUNT(v.ID_Veiculo), 2) AS TaxaOcupacao
    FROM Filiais f
    LEFT JOIN Veiculos v ON v.ID_Filial = f.ID_Filial
    GROUP BY f.ID_Filial
),
PagamentosPorFilial AS (
    SELECT 
        c.ID_FilialRetirada,
        COUNT(p.ID_Pagamento) AS TotalPagamentos,
        SUM(CASE WHEN p.StatusPagamento = 'Aprovado' THEN p.ValorPago ELSE 0 END) AS ReceitaRecebida,
        SUM(CASE WHEN p.StatusPagamento IN ('Pendente', 'Processando') THEN p.ValorRestante ELSE 0 END) AS ReceitaPendente,
        AVG(CASE WHEN p.StatusPagamento = 'Aprovado' THEN p.ValorPago END) AS ValorMedioPagamento
    FROM Pagamentos p
    JOIN Contratos c ON c.ID_Contrato = p.ID_Contrato
    WHERE p.DataPagamento >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
    GROUP BY c.ID_FilialRetirada
)
SELECT 
    cp.NomeFilial,
    cp.Cidade,
    cp.Estado,
    cp.TotalContratos,
    cp.ContratosAtivos,
    cp.ContratosConcluidos,
    CONCAT('R$ ', FORMAT(cp.ReceitaTotal, 2)) AS ReceitaTotal,
    CONCAT('R$ ', FORMAT(cp.TicketMedio, 2)) AS TicketMedio,
    ROUND(cp.MediaDiasLocacao, 1) AS MediaDiasLocacao,
    vp.TotalVeiculos,
    vp.VeiculosDisponiveis,
    vp.VeiculosAlugados,
    vp.VeiculosManutencao,
    CONCAT(vp.TaxaOcupacao, '%') AS TaxaOcupacao,
    CONCAT('R$ ', FORMAT(pp.ReceitaRecebida, 2)) AS ReceitaRecebida,
    CONCAT('R$ ', FORMAT(pp.ReceitaPendente, 2)) AS ReceitaPendente,
    CONCAT('R$ ', FORMAT(pp.ValorMedioPagamento, 2)) AS ValorMedioPagamento,
    CASE 
        WHEN vp.TaxaOcupacao >= 80 THEN 'Excelente'
        WHEN vp.TaxaOcupacao >= 60 THEN 'Bom'
        WHEN vp.TaxaOcupacao >= 40 THEN 'Regular'
        ELSE 'Baixo'
    END AS StatusDesempenho
FROM ContratosPorFilial cp
LEFT JOIN VeiculosPorFilial vp ON vp.ID_Filial = (SELECT ID_Filial FROM Filiais WHERE NomeFilial = cp.NomeFilial)
LEFT JOIN PagamentosPorFilial pp ON pp.ID_FilialRetirada = (SELECT ID_Filial FROM Filiais WHERE NomeFilial = cp.NomeFilial)
ORDER BY cp.ReceitaTotal DESC; 