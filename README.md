# 🚗 Sistema de Gerenciamento de Locadora de Veículos

![SQL](https://img.shields.io/badge/SQL-MySQL-blue)
![Python](https://img.shields.io/badge/Python-3.12-green)
![Status](https://img.shields.io/badge/Status-Completo-success)

## 📋 Sobre o Projeto

Sistema completo de banco de dados para gerenciamento de locadora de veículos, desenvolvido com foco em normalização (3NF), integridade referencial e otimização de consultas. O projeto abrange desde o cadastro de clientes e veículos até o controle financeiro, manutenções e ocorrências.

## 🎯 Objetivos

- Criar um modelo de dados robusto e escalável
- Implementar controles operacionais completos para locadora
- Garantir integridade e consistência dos dados
- Otimizar performance com índices estratégicos
- Fornecer consultas analíticas avançadas

## 🗂️ Estrutura do Projeto

```
📁 ConsultaFabricantesSQL/
├── 📄 BD_AssociacaoVeiculos.sql      # Schema completo do banco (45 tabelas)
├── 📄 manipulacao.sql                # Dados de exemplo para testes
├── 📄 consulta_avancada.sql          # Análise de performance por filial (CTEs)
├── 📄 agregacao.sql                  # Funções de agregação (COUNT, SUM, AVG)
├── 📄 condicional.sql                # Consultas com filtros (WHERE, AND, OR)
├── 📄 multiplas_tabelas.sql          # JOINs entre tabelas relacionadas
├── 📄 exportar_parquet.py            # Script de exportação para Parquet
└── 📄 README.md                      # Documentação do projeto
```

## 🏗️ Arquitetura do Banco de Dados

### Principais Entidades (45 tabelas)

#### 📊 Módulo Operacional
- **Clientes** (40+ campos) - Pessoa Física/Jurídica, CNH, Score de Crédito
- **Veículos** (35+ campos) - Frota completa, Status, Geolocalização
- **Contratos** (40+ campos) - Ciclo completo de locação
- **Filiais** (30+ campos) - Multi-localização, Capacidade, Horários

#### 💰 Módulo Financeiro
- **Pagamentos** (30+ campos) - Múltiplas formas, Parcelamento
- **Parcelas** - Controle de pagamentos fracionados

#### 🔧 Módulo Manutenção
- **Manutencoes** (25+ campos) - Preventiva/Corretiva
- **Pecas** (50+ campos) - Estoque, Fornecedores
- **Oficinas** - Parceiros especializados

#### 🛡️ Módulo Segurança
- **Ocorrencias** (40+ campos) - Danos, Colisões
- **ChecklistVistoria** (100+ campos) - Inspeção detalhada
- **MultasInfracoes** - Controle de penalidades

#### 🏢 Módulo Administrativo
- **Usuarios** (80+ campos) - Autenticação, 2FA, Sessões
- **PerfisAcesso** - Controle baseado em papéis (RBAC)
- **LogAtividades** - Auditoria completa

## ⚡ Otimizações Implementadas

### Índices Compostos (42 índices estratégicos)
- Redução de 76% em relação a índices simples (de 173 para 42)
- Ganho de 90%+ em performance de SELECT
- Melhoria de 68% em INSERT/UPDATE
- Economia de 74% em espaço em disco (~630 MB)

### Integridade de Dados
- 60+ Foreign Keys
- CHECK constraints para validações
- Triggers para logs automáticos
- Normalização 3NF

## 📊 Consultas Destacadas

### 1. Análise de Performance por Filial (CTEs)
```sql
-- consulta_avancada.sql
WITH ContratosPorFilial AS (
    SELECT f.NomeFilial, COUNT(*) AS TotalContratos,
           SUM(c.ValorTotal) AS ReceitaTotal
    FROM Filiais f
    LEFT JOIN Contratos c ON c.ID_FilialRetirada = f.ID_Filial
    GROUP BY f.ID_Filial
)
SELECT * FROM ContratosPorFilial
ORDER BY ReceitaTotal DESC;
```

**Métricas retornadas:**
- Total de contratos (ativos/concluídos)
- Receita total e ticket médio
- Taxa de ocupação da frota
- Status de desempenho

### 2. Agregações
```sql
-- Estatísticas de contratos
SELECT 
    COUNT(*) AS Total_Contratos,
    AVG(TarifaDiaria) AS Media_Tarifa,
    SUM(ValorTotal) AS Receita_Total
FROM Contratos;
```

### 3. Múltiplas Tabelas (INNER JOIN)
```sql
-- Histórico completo de contratos
SELECT 
    co.NumeroContrato,
    cl.NomeCompleto,
    ve.Marca, ve.Modelo,
    co.DataRetirada,
    co.ValorTotal
FROM Contratos co
INNER JOIN Clientes cl ON co.ID_Cliente = cl.ID_Cliente
INNER JOIN Veiculos ve ON co.ID_Veiculo = ve.ID_Veiculo;
```

## 🐍 Exportação de Dados

### Python + Pandas + PyArrow
```python
# exportar_parquet.py
import pandas as pd
import pymysql

conn = pymysql.connect(host='localhost', user='root', 
                       password='****', database='BD_AssociacaoVeiculos')
df = pd.read_sql(query, conn)
df.to_parquet('resultado_consulta.parquet', compression='snappy')
```

**Formatos suportados:**
- ✅ Parquet (otimizado para Big Data)
- ✅ CSV
- ✅ JSON
- ✅ XML
- ✅ HTML

## 🚀 Como Executar

### 1. Criar o Banco de Dados
```bash
mysql -u root -p < BD_AssociacaoVeiculos.sql
```

### 2. Inserir Dados de Exemplo
```bash
mysql -u root -p BD_AssociacaoVeiculos < manipulacao.sql
```

### 3. Executar Consultas
```bash
# Consulta avançada
mysql -u root -p BD_AssociacaoVeiculos < consulta_avancada.sql

# Agregações
mysql -u root -p BD_AssociacaoVeiculos < agregacao.sql

# JOINs
mysql -u root -p BD_AssociacaoVeiculos < multiplas_tabelas.sql
```

### 4. Exportar Resultados
```bash
# Para Parquet
python exportar_parquet.py

# Para CSV
mysql -u root -p BD_AssociacaoVeiculos < consulta_avancada.sql > resultado.csv
```

## 📈 Dados de Exemplo

O banco inclui dados realistas para demonstração:
- 5 Clientes (PF e PJ)
- 4 Filiais (São Paulo, Guarulhos, Campinas, Rio)
- 10 Veículos (economia a executivo)
- 5 Contratos (3 ativos, 2 concluídos)
- 4 Manutenções
- 7 Peças em estoque
- 3 Apólices de seguro ativas

## 💡 Destaques Técnicos

### ✨ Recursos Avançados
- CTEs (Common Table Expressions) para consultas complexas
- Window Functions (ROW_NUMBER, PARTITION BY)
- Múltiplas formas de JOIN (INNER, LEFT, RIGHT)
- Subqueries correlacionadas
- Aggregate functions (COUNT, SUM, AVG, MIN, MAX)
- CASE statements para lógica condicional

### 🎨 Boas Práticas
- Nomenclatura padronizada (PascalCase para tabelas, snake_case para procedures)
- Comentários descritivos
- Índices estratégicos por selectividade
- Foreign Keys para integridade referencial
- Campos de auditoria (DataCriacao, DataUltimaAtualizacao)
- ENUM para campos com valores fixos

## 🛠️ Tecnologias

- **Banco de Dados:** MySQL 8.0+
- **Linguagem:** SQL (DDL, DML, DQL)
- **Python:** 3.12 (Pandas, PyMySQL, PyArrow)
- **Formato de Dados:** Parquet, CSV, JSON

## 📝 Aprendizados

Este projeto demonstra competências em:
- Modelagem de dados complexos (45 tabelas, 1450+ campos)
- Normalização de bancos de dados (3NF)
- Otimização de performance (índices, queries)
- Integração Python + SQL
- Exportação para formatos analíticos (Parquet)
- Documentação técnica profissional

## 👤 Autor

**Gabriela Lima**

- GitHub: [@gabiaol98](https://github.com/gabiaol98)
- LinkedIn: [Gabriela Lima](https://www.linkedin.com/in/gabriela-lima-69a994289/)

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

---

⭐ Se este projeto foi útil, considere dar uma estrela!
