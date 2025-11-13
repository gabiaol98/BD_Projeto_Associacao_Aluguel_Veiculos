"""
Script de Análise Exploratória de Dados (EDA)
Sistema de Locadora de Veículos

Este script realiza:
- Estatísticas descritivas
- Análise de distribuições
- Identificação de outliers
- Correlações entre variáveis
- Visualizações gráficas

Autor: Gabriela Lima
Data: 2025-11-13
"""

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
from scipy import stats
import warnings

warnings.filterwarnings('ignore')

# Configuração de estilo
plt.style.use('seaborn-v0_8-darkgrid')
sns.set_palette("husl")


def analise_descritiva(df, nome_tabela):
    """
    Realiza análise descritiva dos dados.
    
    Args:
        df (DataFrame): DataFrame a ser analisado
        nome_tabela (str): Nome da tabela
    """
    print(f"\n{'='*60}")
    print(f"📊 ANÁLISE DESCRITIVA - {nome_tabela}")
    print(f"{'='*60}")
    
    # Estatísticas básicas
    print("\n📈 Estatísticas Numéricas:")
    numeric_cols = df.select_dtypes(include=[np.number]).columns
    if len(numeric_cols) > 0:
        print(df[numeric_cols].describe().round(2))
    
    # Contagem de categorias
    print("\n📋 Variáveis Categóricas:")
    categorical_cols = df.select_dtypes(include=['object', 'category']).columns
    for col in categorical_cols[:5]:  # Primeiras 5 colunas
        print(f"\n{col}:")
        print(df[col].value_counts().head())


def detectar_outliers(df, coluna):
    """
    Detecta outliers usando método IQR.
    
    Args:
        df (DataFrame): DataFrame
        coluna (str): Nome da coluna
        
    Returns:
        tuple: (índices dos outliers, limites inferior e superior)
    """
    Q1 = df[coluna].quantile(0.25)
    Q3 = df[coluna].quantile(0.75)
    IQR = Q3 - Q1
    
    lower_bound = Q1 - 1.5 * IQR
    upper_bound = Q3 + 1.5 * IQR
    
    outliers = df[(df[coluna] < lower_bound) | (df[coluna] > upper_bound)].index
    
    return outliers, lower_bound, upper_bound


def analise_outliers(df, nome_tabela):
    """
    Analisa outliers em variáveis numéricas.
    
    Args:
        df (DataFrame): DataFrame
        nome_tabela (str): Nome da tabela
    """
    print(f"\n🔍 ANÁLISE DE OUTLIERS - {nome_tabela}")
    print("=" * 60)
    
    numeric_cols = df.select_dtypes(include=[np.number]).columns
    
    for col in numeric_cols:
        if df[col].notna().sum() > 0:  # Se há dados não nulos
            outliers, lower, upper = detectar_outliers(df, col)
            pct_outliers = (len(outliers) / len(df)) * 100
            
            print(f"\n{col}:")
            print(f"  • Limites: [{lower:.2f}, {upper:.2f}]")
            print(f"  • Outliers: {len(outliers)} ({pct_outliers:.2f}%)")
            
            if len(outliers) > 0 and len(outliers) <= 5:
                print(f"  • Valores: {df.loc[outliers, col].tolist()}")


def analise_correlacao(df, nome_tabela):
    """
    Analisa correlação entre variáveis numéricas.
    
    Args:
        df (DataFrame): DataFrame
        nome_tabela (str): Nome da tabela
    """
    print(f"\n🔗 ANÁLISE DE CORRELAÇÃO - {nome_tabela}")
    print("=" * 60)
    
    numeric_cols = df.select_dtypes(include=[np.number]).columns
    
    if len(numeric_cols) >= 2:
        # Calcula matriz de correlação
        corr_matrix = df[numeric_cols].corr()
        
        # Encontra correlações fortes (> 0.7)
        strong_corr = []
        for i in range(len(corr_matrix.columns)):
            for j in range(i+1, len(corr_matrix.columns)):
                if abs(corr_matrix.iloc[i, j]) > 0.7:
                    strong_corr.append((
                        corr_matrix.columns[i],
                        corr_matrix.columns[j],
                        corr_matrix.iloc[i, j]
                    ))
        
        if strong_corr:
            print("\n⚠️ Correlações Fortes (|r| > 0.7):")
            for var1, var2, corr in strong_corr:
                print(f"  • {var1} ↔ {var2}: {corr:.3f}")
        else:
            print("\n✓ Nenhuma correlação forte detectada")
        
        # Cria heatmap
        plt.figure(figsize=(10, 8))
        sns.heatmap(corr_matrix, annot=True, cmap='coolwarm', center=0,
                   fmt='.2f', square=True, linewidths=1)
        plt.title(f'Matriz de Correlação - {nome_tabela}')
        plt.tight_layout()
        plt.savefig(f'preparacao_validacao_dados/correlacao_{nome_tabela.lower()}.png', dpi=300)
        plt.close()
        print(f"\n💾 Heatmap salvo: correlacao_{nome_tabela.lower()}.png")


def gerar_visualizacoes(df, nome_tabela):
    """
    Gera visualizações dos dados.
    
    Args:
        df (DataFrame): DataFrame
        nome_tabela (str): Nome da tabela
    """
    print(f"\n📊 GERANDO VISUALIZAÇÕES - {nome_tabela}")
    print("=" * 60)
    
    numeric_cols = df.select_dtypes(include=[np.number]).columns
    
    # Histogramas
    if len(numeric_cols) > 0:
        n_cols = min(len(numeric_cols), 4)
        n_rows = (len(numeric_cols) + n_cols - 1) // n_cols
        
        fig, axes = plt.subplots(n_rows, n_cols, figsize=(15, n_rows * 4))
        axes = axes.flatten() if n_rows > 1 else [axes] if n_cols == 1 else axes
        
        for idx, col in enumerate(numeric_cols):
            if df[col].notna().sum() > 0:
                axes[idx].hist(df[col].dropna(), bins=30, edgecolor='black', alpha=0.7)
                axes[idx].set_title(f'Distribuição - {col}')
                axes[idx].set_xlabel(col)
                axes[idx].set_ylabel('Frequência')
                axes[idx].grid(True, alpha=0.3)
        
        # Remove subplots vazios
        for idx in range(len(numeric_cols), len(axes)):
            fig.delaxes(axes[idx])
        
        plt.tight_layout()
        plt.savefig(f'preparacao_validacao_dados/distribuicoes_{nome_tabela.lower()}.png', dpi=300)
        plt.close()
        print(f"  ✓ Histogramas salvos: distribuicoes_{nome_tabela.lower()}.png")
    
    # Boxplots para outliers
    if len(numeric_cols) > 0:
        n_cols = min(len(numeric_cols), 4)
        n_rows = (len(numeric_cols) + n_cols - 1) // n_cols
        
        fig, axes = plt.subplots(n_rows, n_cols, figsize=(15, n_rows * 4))
        axes = axes.flatten() if n_rows > 1 else [axes] if n_cols == 1 else axes
        
        for idx, col in enumerate(numeric_cols):
            if df[col].notna().sum() > 0:
                axes[idx].boxplot(df[col].dropna(), vert=True)
                axes[idx].set_title(f'Boxplot - {col}')
                axes[idx].set_ylabel(col)
                axes[idx].grid(True, alpha=0.3)
        
        # Remove subplots vazios
        for idx in range(len(numeric_cols), len(axes)):
            fig.delaxes(axes[idx])
        
        plt.tight_layout()
        plt.savefig(f'preparacao_validacao_dados/boxplots_{nome_tabela.lower()}.png', dpi=300)
        plt.close()
        print(f"  ✓ Boxplots salvos: boxplots_{nome_tabela.lower()}.png")


def teste_normalidade(df, coluna):
    """
    Testa normalidade de uma variável usando Shapiro-Wilk.
    
    Args:
        df (DataFrame): DataFrame
        coluna (str): Nome da coluna
        
    Returns:
        tuple: (estatística, p-valor, é_normal)
    """
    data = df[coluna].dropna()
    
    if len(data) < 3:
        return None, None, False
    
    # Limita a 5000 amostras para performance
    if len(data) > 5000:
        data = data.sample(5000)
    
    statistic, p_value = stats.shapiro(data)
    is_normal = p_value > 0.05
    
    return statistic, p_value, is_normal


def analise_normalidade(df, nome_tabela):
    """
    Analisa normalidade das variáveis numéricas.
    
    Args:
        df (DataFrame): DataFrame
        nome_tabela (str): Nome da tabela
    """
    print(f"\n📐 TESTE DE NORMALIDADE - {nome_tabela}")
    print("=" * 60)
    print("Teste de Shapiro-Wilk (H0: dados seguem distribuição normal)")
    
    numeric_cols = df.select_dtypes(include=[np.number]).columns
    
    for col in numeric_cols:
        if df[col].notna().sum() > 2:
            stat, p_value, is_normal = teste_normalidade(df, col)
            
            if stat is not None:
                resultado = "✓ Normal" if is_normal else "✗ Não-normal"
                print(f"\n{col}:")
                print(f"  • Estatística: {stat:.4f}")
                print(f"  • P-valor: {p_value:.4f}")
                print(f"  • Resultado: {resultado}")


def main():
    """Função principal"""
    print("=" * 60)
    print("📊 ANÁLISE EXPLORATÓRIA DE DADOS (EDA)")
    print("Sistema de Locadora de Veículos")
    print("=" * 60)
    
    # Carregar dados limpos
    print("\n📥 Carregando dados limpos...")
    
    try:
        df_clientes = pd.read_csv('preparacao_validacao_dados/clientes_limpo.csv')
        print(f"  ✓ Clientes: {len(df_clientes)} registros")
        
        df_veiculos = pd.read_csv('preparacao_validacao_dados/veiculos_limpo.csv')
        print(f"  ✓ Veículos: {len(df_veiculos)} registros")
        
        df_contratos = pd.read_csv('preparacao_validacao_dados/contratos_limpo.csv')
        print(f"  ✓ Contratos: {len(df_contratos)} registros")
        
    except FileNotFoundError:
        print("\n⚠️ Arquivos não encontrados!")
        print("Execute primeiro: 01_limpeza_dados.py")
        return
    
    # Análises para cada tabela
    for df, nome in [(df_clientes, 'Clientes'), 
                      (df_veiculos, 'Veiculos'),
                      (df_contratos, 'Contratos')]:
        
        analise_descritiva(df, nome)
        analise_outliers(df, nome)
        analise_correlacao(df, nome)
        analise_normalidade(df, nome)
        gerar_visualizacoes(df, nome)
    
    print("\n✅ Análise exploratória concluída!")
    print("📁 Visualizações salvas em: preparacao_validacao_dados/")


if __name__ == "__main__":
    main()
