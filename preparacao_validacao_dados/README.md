# 📊 Preparação e Validação de Dados

Scripts Python para preparação, limpeza, validação e transformação de dados do sistema de locadora de veículos.

## 📁 Estrutura

```
preparacao_validacao_dados/
├── 01_limpeza_dados.py          # Limpeza e validação inicial
├── 02_analise_exploratoria.py   # EDA e visualizações
├── 03_feature_engineering.py    # Criação de features
└── README.md                     # Esta documentação
```

## 🔧 Scripts

### 1. Limpeza de Dados (`01_limpeza_dados.py`)

**Funcionalidades:**
- ✅ Validação de CPF/CNPJ
- ✅ Remoção de duplicatas
- ✅ Normalização de texto (capitalização)
- ✅ Validação de emails
- ✅ Padronização de telefones
- ✅ Validação de placas de veículos
- ✅ Validação de datas e valores
- ✅ Detecção de outliers
- ✅ Relatório de qualidade dos dados

**Execução:**
```bash
python 01_limpeza_dados.py
```

**Saídas:**
- `clientes_limpo.csv` / `clientes_limpo.parquet`
- `veiculos_limpo.csv` / `veiculos_limpo.parquet`
- `contratos_limpo.csv` / `contratos_limpo.parquet`

---

### 2. Análise Exploratória (`02_analise_exploratoria.py`)

**Funcionalidades:**
- 📊 Estatísticas descritivas (média, mediana, desvio padrão)
- 🔍 Análise de outliers (método IQR)
- 🔗 Matriz de correlação com heatmap
- 📐 Teste de normalidade (Shapiro-Wilk)
- 📈 Histogramas de distribuição
- 📦 Boxplots para visualização de outliers

**Execução:**
```bash
python 02_analise_exploratoria.py
```

**Saídas:**
- `correlacao_clientes.png`
- `correlacao_veiculos.png`
- `correlacao_contratos.png`
- `distribuicoes_*.png`
- `boxplots_*.png`

---

### 3. Feature Engineering (`03_feature_engineering.py`)

**Funcionalidades:**

#### Features Temporais
- Ano, mês, dia, dia da semana
- Trimestre
- Flag de fim de semana

#### Features de Clientes
- Idade calculada
- Categoria de idade (18-25, 26-35, etc.)
- Categoria de score de crédito
- Flag pessoa jurídica

#### Features de Veículos
- Idade do veículo
- Categoria de idade do veículo
- KM por ano
- Faixa de preço (Econômico, Premium, Luxo)
- Flag de disponibilidade

#### Features de Contratos
- Duração do contrato
- Dias de atraso
- Valor médio por dia
- KM percorrido e KM por dia
- Categoria de duração

#### Agregações
- Total de contratos por cliente
- Receita total e ticket médio
- Duração média de contratos
- Total de dias de atraso

#### Encoding
- Label Encoding para variáveis categóricas
- One-Hot Encoding (opcional)

**Execução:**
```bash
python 03_feature_engineering.py
```

**Saídas:**
- `clientes_features.csv`
- `veiculos_features.csv`
- `contratos_features.csv`
- `*_ml_ready.parquet` (prontos para ML)

---

## 📦 Requisitos

```bash
pip install pandas numpy matplotlib seaborn scipy scikit-learn pymysql pyarrow
```

Ou instale via Anaconda:
```bash
conda install pandas numpy matplotlib seaborn scipy scikit-learn pymysql pyarrow
```

---

## 🚀 Pipeline Completo

Execute os scripts em sequência:

```bash
# 1. Limpeza e validação
python 01_limpeza_dados.py

# 2. Análise exploratória
python 02_analise_exploratoria.py

# 3. Feature engineering
python 03_feature_engineering.py
```

---

## 📊 Exemplos de Uso

### Validação de CPF

```python
from preparacao_validacao_dados import validar_cpf

cpf = "123.456.789-00"
if validar_cpf(cpf):
    print("CPF válido!")
```

### Carregar Dados Limpos

```python
import pandas as pd

df = pd.read_parquet('preparacao_validacao_dados/clientes_limpo.parquet')
print(df.head())
```

### Visualizar Correlações

```python
from PIL import Image
import matplotlib.pyplot as plt

img = Image.open('preparacao_validacao_dados/correlacao_contratos.png')
plt.imshow(img)
plt.axis('off')
plt.show()
```

---

## 📈 Métricas de Qualidade

Os scripts geram relatórios automáticos com:
- ✅ Total de registros processados
- ✅ Valores nulos por coluna
- ✅ Percentual de valores inválidos
- ✅ Duplicatas removidas
- ✅ Outliers detectados
- ✅ Features criadas

---

## 🎯 Casos de Uso

### 1. Preparação para Machine Learning
- Dados limpos e normalizados
- Features engenheiradas
- Encoding de variáveis categóricas
- Pronto para treinar modelos

### 2. Análise de Negócio
- Identificação de padrões
- Correlações entre variáveis
- Outliers que precisam atenção

### 3. Qualidade de Dados
- Validação de CPF/CNPJ
- Detecção de inconsistências
- Relatórios de qualidade

---

## 🛠️ Tecnologias

- **Pandas**: Manipulação de dados
- **NumPy**: Operações numéricas
- **Matplotlib/Seaborn**: Visualizações
- **Scikit-learn**: Normalização e encoding
- **SciPy**: Testes estatísticos
- **PyMySQL**: Conexão com banco de dados

---

## 📝 Notas

- Certifique-se de que o banco de dados está populado antes de executar
- Ajuste a senha do MySQL nos scripts se necessário
- Os arquivos de saída são salvos na mesma pasta
- Visualizações são salvas em alta resolução (300 DPI)

---

## 👤 Autor

**Gabriela Lima**

---

⭐ Se estes scripts foram úteis, considere dar uma estrela no repositório!
