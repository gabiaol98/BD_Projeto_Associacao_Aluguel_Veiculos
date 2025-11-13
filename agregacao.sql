-- =====================================================
-- CONSULTAS COM FUNÇÕES DE AGREGAÇÃO
-- BD_AssociacaoVeiculos - Sistema de Locação de Veículos
-- =====================================================

USE BD_AssociacaoVeiculos;

-- Contagem total de contratos
SELECT COUNT(*) AS Total_Contratos FROM Contratos;

-- Contagem total de clientes
SELECT COUNT(*) AS Total_Clientes FROM Clientes;

SELECT COUNT(*) AS Total_Veiculos FROM Veiculos; -- Aggregation: Count total vehicles

-- Menor tarifa diária
SELECT MIN(TarifaDiaria) AS Menor_Tarifa_Diaria FROM Contratos;

-- Maior tarifa diária
SELECT MAX(TarifaDiaria) AS Maior_Tarifa_Diaria FROM Contratos;

-- Média de tarifa diária
SELECT AVG(TarifaDiaria) AS Media_Tarifa_Diaria FROM Contratos;

SELECT SUM(ValorTotal) AS Soma_Valor_Total FROM Contratos 
WHERE StatusContrato = 'Ativo'; -- Aggregation: Sum total value of active contracts

-- Total de veículos por marca
SELECT Marca, COUNT(*) AS Total_Veiculos
FROM Veiculos
GROUP BY Marca
ORDER BY Total_Veiculos DESC
LIMIT 5;

-- Média de valor de aluguel por modelo
SELECT Modelo, AVG(ValorAluguelDiario) AS Media_Valor_Diario
FROM Veiculos
GROUP BY Modelo
ORDER BY Media_Valor_Diario DESC
LIMIT 5;

SELECT ID_Cliente,
         COUNT(*) AS Total_Contratos_Por_Cliente
FROM Contratos
GROUP BY ID_Cliente; -- Aggregation: Count contracts by client