-- =====================================================
-- CONSULTAS COM CONDIÇÕES (WHERE, AND, OR)
-- BD_AssociacaoVeiculos - Sistema de Locação de Veículos
-- =====================================================

USE BD_AssociacaoVeiculos;

-- Usuários ativos
SELECT * FROM Usuarios 
WHERE StatusUsuario = 'Ativo';

-- Veículos fabricados a partir de 2020
SELECT * FROM Veiculos 
WHERE AnoFabricacao >= 2020;

-- Contratos de 2023
SELECT * FROM Contratos 
WHERE DataRetirada >= '2023-01-01' 
  AND DataRetirada <= '2023-12-31';

SELECT * FROM Clientes 
WHERE Cidade = 'São Paulo'; -- Conditional: Select clients from São Paulo

-- Veículos Toyota com aluguel abaixo de R$ 150
SELECT * FROM Veiculos 
WHERE Marca = 'Toyota' 
  AND ValorAluguelDiario < 150.00;

-- Contratos ativos
SELECT * FROM Contratos 
WHERE StatusContrato = 'Ativo';

-- Contratos ativos com valor acima de R$ 1.000
SELECT * FROM Contratos 
WHERE StatusContrato = 'Ativo' 
  AND ValorTotal > 1000.00;


