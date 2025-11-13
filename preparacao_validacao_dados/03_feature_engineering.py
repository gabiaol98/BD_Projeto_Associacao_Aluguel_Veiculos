"""
Script de Transformação e Feature Engineering
Sistema de Locadora de Veículos

Este script realiza:
- Criação de novas features
- Encoding de variáveis categóricas
- Normalização/padronização
- Agregações e métricas calculadas
- Preparação para modelos de ML

Autor: Gabriela Lima
Data: 2025-11-13
"""

import pandas as pd
import numpy as np
from sklearn.preprocessing import StandardScaler, LabelEncoder, OneHotEncoder
from datetime import datetime
import warnings

warnings.filterwarnings('ignore')


def criar_features_temporais(df):
    """
    Cria features temporais a partir de colunas de data.
    
    Args:
        df (DataFrame): DataFrame com colunas de data
        
    Returns:
        DataFrame: DataFrame com novas features
    """
    print("\n📅 Criando features temporais...")
    
    date_columns = df.select_dtypes(include=['datetime64']).columns
    
    for col in date_columns:
        if df[col].notna().sum() > 0:
            # Extrai componentes
            df[f'{col}_Ano'] = df[col].dt.year
            df[f'{col}_Mes'] = df[col].dt.month
            df[f'{col}_Dia'] = df[col].dt.day
            df[f'{col}_DiaSemana'] = df[col].dt.dayofweek  # 0=Segunda, 6=Domingo
            df[f'{col}_Trimestre'] = df[col].dt.quarter
            df[f'{col}_FimDeSemana'] = df[col].dt.dayofweek.isin([5, 6]).astype(int)
            
            print(f"  ✓ {col}: 6 features criadas")
    
    return df


def criar_features_clientes(df):
    """
    Cria features específicas para clientes.
    
    Args:
        df (DataFrame): DataFrame de clientes
        
    Returns:
        DataFrame: DataFrame enriquecido
    """
    print("\n👤 Criando features de Clientes...")
    
    # Idade do cliente (se tem data de nascimento)
    if 'DataNascimento' in df.columns:
        df['DataNascimento'] = pd.to_datetime(df['DataNascimento'], errors='coerce')
        df['Idade'] = (datetime.now() - df['DataNascimento']).dt.days // 365
        print(f"  ✓ Idade calculada")
    
    # Categoria de idade
    if 'Idade' in df.columns:
        df['CategoriaIdade'] = pd.cut(df['Idade'], 
                                       bins=[0, 25, 35, 50, 65, 100],
                                       labels=['18-25', '26-35', '36-50', '51-65', '65+'])
        print(f"  ✓ Categoria de idade criada")
    
    # Score de crédito categorizado
    if 'ScoreCredito' in df.columns:
        df['CategoriaScore'] = pd.cut(df['ScoreCredito'],
                                       bins=[0, 500, 700, 850, 1000],
                                       labels=['Baixo', 'Médio', 'Bom', 'Excelente'])
        print(f"  ✓ Categoria de score criada")
    
    # Tipo de pessoa (binário)
    if 'TipoPessoa' in df.columns:
        df['EhPessoaJuridica'] = (df['TipoPessoa'] == 'Juridica').astype(int)
        print(f"  ✓ Flag pessoa jurídica criada")
    
    return df


def criar_features_veiculos(df):
    """
    Cria features específicas para veículos.
    
    Args:
        df (DataFrame): DataFrame de veículos
        
    Returns:
        DataFrame: DataFrame enriquecido
    """
    print("\n🚗 Criando features de Veículos...")
    
    # Idade do veículo
    if 'AnoFabricacao' in df.columns:
        ano_atual = datetime.now().year
        df['IdadeVeiculo'] = ano_atual - df['AnoFabricacao']
        print(f"  ✓ Idade do veículo calculada")
    
    # Categoria de idade do veículo
    if 'IdadeVeiculo' in df.columns:
        df['CategoriaIdadeVeiculo'] = pd.cut(df['IdadeVeiculo'],
                                              bins=[-1, 1, 3, 5, 10, 100],
                                              labels=['Novo', '1-3 anos', '3-5 anos', '5-10 anos', '10+ anos'])
        print(f"  ✓ Categoria de idade do veículo criada")
    
    # KM por ano
    if 'KmAtual' in df.columns and 'IdadeVeiculo' in df.columns:
        df['KmPorAno'] = df['KmAtual'] / df['IdadeVeiculo'].replace(0, 1)
        print(f"  ✓ KM por ano calculado")
    
    # Categoria de preço
    if 'ValorAluguelDiario' in df.columns:
        df['FaixaPreco'] = pd.cut(df['ValorAluguelDiario'],
                                   bins=[0, 100, 150, 200, 1000],
                                   labels=['Econômico', 'Intermediário', 'Premium', 'Luxo'])
        print(f"  ✓ Faixa de preço criada")
    
    # Flag de veículo disponível
    if 'Status' in df.columns:
        df['EstaDisponivel'] = (df['Status'] == 'Disponivel').astype(int)
        print(f"  ✓ Flag disponibilidade criada")
    
    return df


def criar_features_contratos(df):
    """
    Cria features específicas para contratos.
    
    Args:
        df (DataFrame): DataFrame de contratos
        
    Returns:
        DataFrame: DataFrame enriquecido
    """
    print("\n📋 Criando features de Contratos...")
    
    # Converte datas
    if 'DataRetirada' in df.columns:
        df['DataRetirada'] = pd.to_datetime(df['DataRetirada'], errors='coerce')
    if 'DataDevolucaoPrevista' in df.columns:
        df['DataDevolucaoPrevista'] = pd.to_datetime(df['DataDevolucaoPrevista'], errors='coerce')
    if 'DataDevolucaoReal' in df.columns:
        df['DataDevolucaoReal'] = pd.to_datetime(df['DataDevolucaoReal'], errors='coerce')
    
    # Duração do contrato (dias)
    if 'DataRetirada' in df.columns and 'DataDevolucaoPrevista' in df.columns:
        df['DuracaoContrato'] = (df['DataDevolucaoPrevista'] - df['DataRetirada']).dt.days
        print(f"  ✓ Duração do contrato calculada")
    
    # Atraso na devolução
    if 'DataDevolucaoReal' in df.columns and 'DataDevolucaoPrevista' in df.columns:
        df['DiasAtraso'] = (df['DataDevolucaoReal'] - df['DataDevolucaoPrevista']).dt.days
        df['DiasAtraso'] = df['DiasAtraso'].clip(lower=0)  # Apenas atrasos positivos
        df['HouveAtraso'] = (df['DiasAtraso'] > 0).astype(int)
        print(f"  ✓ Atraso calculado")
    
    # Valor médio por dia
    if 'ValorTotal' in df.columns and 'DuracaoContrato' in df.columns:
        df['ValorMedioDia'] = df['ValorTotal'] / df['DuracaoContrato'].replace(0, 1)
        print(f"  ✓ Valor médio por dia calculado")
    
    # KM percorrido
    if 'KmFinal' in df.columns and 'KmInicial' in df.columns:
        df['KmPercorrido'] = df['KmFinal'] - df['KmInicial']
        print(f"  ✓ KM percorrido calculado")
    
    # KM por dia
    if 'KmPercorrido' in df.columns and 'DuracaoContrato' in df.columns:
        df['KmPorDia'] = df['KmPercorrido'] / df['DuracaoContrato'].replace(0, 1)
        print(f"  ✓ KM por dia calculado")
    
    # Flag de contrato ativo
    if 'StatusContrato' in df.columns:
        df['ContratoAtivo'] = (df['StatusContrato'] == 'Ativo').astype(int)
        print(f"  ✓ Flag contrato ativo criada")
    
    # Categoria de duração
    if 'DuracaoContrato' in df.columns:
        df['CategoriaDuracao'] = pd.cut(df['DuracaoContrato'],
                                         bins=[0, 3, 7, 15, 30, 1000],
                                         labels=['Curta (1-3d)', 'Semanal (4-7d)', 
                                                'Quinzenal (8-15d)', 'Mensal (16-30d)', 
                                                'Longa (30+d)'])
        print(f"  ✓ Categoria de duração criada")
    
    return df


def encoding_categorico(df, method='label'):
    """
    Realiza encoding de variáveis categóricas.
    
    Args:
        df (DataFrame): DataFrame
        method (str): 'label' ou 'onehot'
        
    Returns:
        DataFrame: DataFrame com encoding aplicado
    """
    print(f"\n🏷️ Aplicando {method.upper()} encoding...")
    
    categorical_cols = df.select_dtypes(include=['object', 'category']).columns
    
    if method == 'label':
        le = LabelEncoder()
        for col in categorical_cols:
            if df[col].notna().sum() > 0:
                # Preenche valores nulos temporariamente
                df[col] = df[col].fillna('MISSING')
                df[f'{col}_Encoded'] = le.fit_transform(df[col])
                print(f"  ✓ {col}: {len(le.classes_)} categorias")
    
    elif method == 'onehot':
        for col in categorical_cols:
            if df[col].notna().sum() > 0 and df[col].nunique() <= 10:
                # One-hot encoding apenas para colunas com até 10 categorias
                dummies = pd.get_dummies(df[col], prefix=col, drop_first=True)
                df = pd.concat([df, dummies], axis=1)
                print(f"  ✓ {col}: {len(dummies.columns)} dummies criadas")
    
    return df


def normalizar_dados(df, exclude_cols=None):
    """
    Normaliza variáveis numéricas usando StandardScaler.
    
    Args:
        df (DataFrame): DataFrame
        exclude_cols (list): Colunas a excluir da normalização
        
    Returns:
        tuple: (DataFrame normalizado, scaler)
    """
    print("\n📏 Normalizando dados...")
    
    if exclude_cols is None:
        exclude_cols = []
    
    numeric_cols = df.select_dtypes(include=[np.number]).columns
    cols_to_scale = [col for col in numeric_cols if col not in exclude_cols]
    
    if len(cols_to_scale) > 0:
        scaler = StandardScaler()
        df_scaled = df.copy()
        df_scaled[cols_to_scale] = scaler.fit_transform(df[cols_to_scale].fillna(0))
        
        print(f"  ✓ {len(cols_to_scale)} colunas normalizadas")
        return df_scaled, scaler
    
    return df, None


def criar_agregacoes(df_contratos, df_clientes):
    """
    Cria features agregadas por cliente.
    
    Args:
        df_contratos (DataFrame): DataFrame de contratos
        df_clientes (DataFrame): DataFrame de clientes
        
    Returns:
        DataFrame: DataFrame de clientes com agregações
    """
    print("\n🔢 Criando agregações por cliente...")
    
    # Agregações de contratos por cliente
    agg_dict = {
        'ID_Contrato': 'count',
        'ValorTotal': ['sum', 'mean', 'max'],
        'DuracaoContrato': 'mean',
        'DiasAtraso': 'sum'
    }
    
    if all(col in df_contratos.columns for col in agg_dict.keys()):
        cliente_stats = df_contratos.groupby('ID_Cliente').agg(agg_dict)
        cliente_stats.columns = ['_'.join(col).strip() for col in cliente_stats.columns.values]
        cliente_stats.columns = [
            'TotalContratos', 'ReceitaTotal', 'TicketMedio', 'MaiorContrato',
            'DuracaoMedia', 'TotalDiasAtraso'
        ]
        
        # Merge com clientes
        df_clientes = df_clientes.merge(cliente_stats, 
                                         left_on='ID_Cliente', 
                                         right_index=True, 
                                         how='left')
        
        print(f"  ✓ {len(cliente_stats.columns)} métricas agregadas criadas")
    
    return df_clientes


def main():
    """Função principal"""
    print("=" * 60)
    print("🔧 TRANSFORMAÇÃO E FEATURE ENGINEERING")
    print("Sistema de Locadora de Veículos")
    print("=" * 60)
    
    # Carregar dados limpos
    print("\n📥 Carregando dados limpos...")
    
    try:
        df_clientes = pd.read_csv('preparacao_validacao_dados/clientes_limpo.csv')
        df_veiculos = pd.read_csv('preparacao_validacao_dados/veiculos_limpo.csv')
        df_contratos = pd.read_csv('preparacao_validacao_dados/contratos_limpo.csv')
        print("  ✓ Dados carregados")
    except FileNotFoundError:
        print("\n⚠️ Arquivos não encontrados!")
        print("Execute primeiro: 01_limpeza_dados.py")
        return
    
    # Criar features
    df_clientes = criar_features_clientes(df_clientes)
    df_clientes = criar_features_temporais(df_clientes)
    
    df_veiculos = criar_features_veiculos(df_veiculos)
    
    df_contratos = criar_features_contratos(df_contratos)
    df_contratos = criar_features_temporais(df_contratos)
    
    # Agregações
    if 'ID_Cliente' in df_contratos.columns and 'ID_Cliente' in df_clientes.columns:
        df_clientes = criar_agregacoes(df_contratos, df_clientes)
    
    # Encoding
    df_clientes_encoded = encoding_categorico(df_clientes.copy(), method='label')
    df_veiculos_encoded = encoding_categorico(df_veiculos.copy(), method='label')
    df_contratos_encoded = encoding_categorico(df_contratos.copy(), method='label')
    
    # Exportar dados transformados
    print("\n💾 Exportando dados transformados...")
    
    df_clientes.to_csv('preparacao_validacao_dados/clientes_features.csv', index=False, encoding='utf-8-sig')
    df_veiculos.to_csv('preparacao_validacao_dados/veiculos_features.csv', index=False, encoding='utf-8-sig')
    df_contratos.to_csv('preparacao_validacao_dados/contratos_features.csv', index=False, encoding='utf-8-sig')
    print("  ✓ Arquivos CSV exportados")
    
    df_clientes_encoded.to_parquet('preparacao_validacao_dados/clientes_ml_ready.parquet')
    df_veiculos_encoded.to_parquet('preparacao_validacao_dados/veiculos_ml_ready.parquet')
    df_contratos_encoded.to_parquet('preparacao_validacao_dados/contratos_ml_ready.parquet')
    print("  ✓ Arquivos Parquet (ML-ready) exportados")
    
    # Relatório de features criadas
    print("\n📊 RELATÓRIO DE FEATURES")
    print("=" * 60)
    print(f"Clientes:")
    print(f"  • Colunas originais: {len(pd.read_csv('preparacao_validacao_dados/clientes_limpo.csv').columns)}")
    print(f"  • Colunas finais: {len(df_clientes.columns)}")
    print(f"  • Features criadas: {len(df_clientes.columns) - len(pd.read_csv('preparacao_validacao_dados/clientes_limpo.csv').columns)}")
    
    print(f"\nVeículos:")
    print(f"  • Colunas originais: {len(pd.read_csv('preparacao_validacao_dados/veiculos_limpo.csv').columns)}")
    print(f"  • Colunas finais: {len(df_veiculos.columns)}")
    print(f"  • Features criadas: {len(df_veiculos.columns) - len(pd.read_csv('preparacao_validacao_dados/veiculos_limpo.csv').columns)}")
    
    print(f"\nContratos:")
    print(f"  • Colunas originais: {len(pd.read_csv('preparacao_validacao_dados/contratos_limpo.csv').columns)}")
    print(f"  • Colunas finais: {len(df_contratos.columns)}")
    print(f"  • Features criadas: {len(df_contratos.columns) - len(pd.read_csv('preparacao_validacao_dados/contratos_limpo.csv').columns)}")
    
    print("\n✅ Transformação concluída com sucesso!")


if __name__ == "__main__":
    main()
