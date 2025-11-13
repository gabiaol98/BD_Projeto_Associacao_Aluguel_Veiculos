"""
Script de Preparação e Limpeza de Dados
Sistema de Locadora de Veículos

Este script realiza:
- Limpeza de dados nulos/duplicados
- Validação de CPF/CNPJ
- Normalização de texto
- Tratamento de outliers
- Conversão de tipos

Autor: Gabriela Lima
Data: 2025-11-13
"""

import pandas as pd
import pymysql
import numpy as np
import re
from datetime import datetime


def validar_cpf(cpf):
    """
    Valida número de CPF.
    
    Args:
        cpf (str): CPF no formato XXX.XXX.XXX-XX
        
    Returns:
        bool: True se válido, False caso contrário
    """
    if pd.isna(cpf):
        return False
    
    # Remove caracteres não numéricos
    cpf = re.sub(r'[^0-9]', '', str(cpf))
    
    # Verifica se tem 11 dígitos
    if len(cpf) != 11:
        return False
    
    # Verifica se todos os dígitos são iguais (inválido)
    if cpf == cpf[0] * 11:
        return False
    
    # Validação dos dígitos verificadores
    for i in range(9, 11):
        valor = sum((int(cpf[num]) * ((i + 1) - num) for num in range(0, i)))
        digito = ((valor * 10) % 11) % 10
        if digito != int(cpf[i]):
            return False
    
    return True


def validar_cnpj(cnpj):
    """
    Valida número de CNPJ.
    
    Args:
        cnpj (str): CNPJ no formato XX.XXX.XXX/XXXX-XX
        
    Returns:
        bool: True se válido, False caso contrário
    """
    if pd.isna(cnpj):
        return False
    
    # Remove caracteres não numéricos
    cnpj = re.sub(r'[^0-9]', '', str(cnpj))
    
    # Verifica se tem 14 dígitos
    if len(cnpj) != 14:
        return False
    
    # Verifica se todos os dígitos são iguais (inválido)
    if cnpj == cnpj[0] * 14:
        return False
    
    return True


def limpar_clientes(df):
    """
    Limpa e valida dados de clientes.
    
    Args:
        df (DataFrame): DataFrame com dados de clientes
        
    Returns:
        DataFrame: DataFrame limpo
    """
    print("\n🔧 Limpando dados de Clientes...")
    
    # Remove duplicatas por CPF/CNPJ
    original_count = len(df)
    df = df.drop_duplicates(subset=['CPF', 'CNPJ'], keep='first')
    duplicados = original_count - len(df)
    print(f"  • Removidas {duplicados} duplicatas")
    
    # Normaliza nomes (Capitaliza)
    if 'NomeCompleto' in df.columns:
        df['NomeCompleto'] = df['NomeCompleto'].str.title()
    
    # Valida CPF
    if 'CPF' in df.columns:
        df['CPF_Valido'] = df['CPF'].apply(validar_cpf)
        invalidos_cpf = (~df['CPF_Valido'] & df['CPF'].notna()).sum()
        print(f"  • {invalidos_cpf} CPFs inválidos encontrados")
    
    # Valida CNPJ
    if 'CNPJ' in df.columns:
        df['CNPJ_Valido'] = df['CNPJ'].apply(validar_cnpj)
        invalidos_cnpj = (~df['CNPJ_Valido'] & df['CNPJ'].notna()).sum()
        print(f"  • {invalidos_cnpj} CNPJs inválidos encontrados")
    
    # Padroniza telefones (remove espaços e caracteres especiais)
    if 'Telefone' in df.columns:
        df['Telefone'] = df['Telefone'].str.replace(r'[^0-9]', '', regex=True)
    
    # Valida emails
    if 'Email' in df.columns:
        email_pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
        df['Email_Valido'] = df['Email'].str.match(email_pattern, na=False)
        invalidos_email = (~df['Email_Valido'] & df['Email'].notna()).sum()
        print(f"  • {invalidos_email} emails inválidos encontrados")
    
    print(f"  ✓ Total de registros: {len(df)}")
    return df


def limpar_veiculos(df):
    """
    Limpa e valida dados de veículos.
    
    Args:
        df (DataFrame): DataFrame com dados de veículos
        
    Returns:
        DataFrame: DataFrame limpo
    """
    print("\n🚗 Limpando dados de Veículos...")
    
    # Remove duplicatas por placa
    original_count = len(df)
    if 'Placa' in df.columns:
        df = df.drop_duplicates(subset=['Placa'], keep='first')
        duplicados = original_count - len(df)
        print(f"  • Removidas {duplicados} duplicatas")
    
    # Padroniza placas (maiúscula, remove espaços)
    if 'Placa' in df.columns:
        df['Placa'] = df['Placa'].str.upper().str.replace(' ', '')
    
    # Valida ano de fabricação
    if 'AnoFabricacao' in df.columns:
        ano_atual = datetime.now().year
        df['Ano_Valido'] = (df['AnoFabricacao'] >= 1900) & (df['AnoFabricacao'] <= ano_atual + 1)
        invalidos_ano = (~df['Ano_Valido']).sum()
        print(f"  • {invalidos_ano} anos de fabricação inválidos")
    
    # Remove valores negativos de KM
    if 'KmAtual' in df.columns:
        km_negativos = (df['KmAtual'] < 0).sum()
        df.loc[df['KmAtual'] < 0, 'KmAtual'] = 0
        print(f"  • {km_negativos} valores negativos de KM corrigidos")
    
    # Valida valores de aluguel (não podem ser negativos ou zero)
    if 'ValorAluguelDiario' in df.columns:
        invalidos_valor = (df['ValorAluguelDiario'] <= 0).sum()
        print(f"  • {invalidos_valor} valores de aluguel inválidos encontrados")
    
    print(f"  ✓ Total de veículos: {len(df)}")
    return df


def limpar_contratos(df):
    """
    Limpa e valida dados de contratos.
    
    Args:
        df (DataFrame): DataFrame com dados de contratos
        
    Returns:
        DataFrame: DataFrame limpo
    """
    print("\n📋 Limpando dados de Contratos...")
    
    # Converte datas para datetime
    date_columns = ['DataRetirada', 'DataDevolucaoPrevista', 'DataDevolucaoReal']
    for col in date_columns:
        if col in df.columns:
            df[col] = pd.to_datetime(df[col], errors='coerce')
    
    # Valida datas (devolução não pode ser antes da retirada)
    if 'DataRetirada' in df.columns and 'DataDevolucaoPrevista' in df.columns:
        df['Datas_Validas'] = df['DataDevolucaoPrevista'] >= df['DataRetirada']
        invalidos_data = (~df['Datas_Validas']).sum()
        print(f"  • {invalidos_data} contratos com datas inválidas")
    
    # Calcula dias de locação
    if 'DataRetirada' in df.columns and 'DataDevolucaoReal' in df.columns:
        df['DiasLocacao'] = (df['DataDevolucaoReal'] - df['DataRetirada']).dt.days
        df.loc[df['DiasLocacao'] < 0, 'DiasLocacao'] = None
    
    # Valida valores (não podem ser negativos)
    value_columns = ['ValorTotal', 'TarifaDiaria', 'Caucao']
    for col in value_columns:
        if col in df.columns:
            invalidos = (df[col] < 0).sum()
            if invalidos > 0:
                print(f"  • {invalidos} valores negativos em {col}")
                df.loc[df[col] < 0, col] = None
    
    # Detecta outliers em valores
    if 'ValorTotal' in df.columns:
        Q1 = df['ValorTotal'].quantile(0.25)
        Q3 = df['ValorTotal'].quantile(0.75)
        IQR = Q3 - Q1
        outliers = ((df['ValorTotal'] < (Q1 - 1.5 * IQR)) | 
                   (df['ValorTotal'] > (Q3 + 1.5 * IQR))).sum()
        print(f"  • {outliers} outliers detectados em ValorTotal")
    
    print(f"  ✓ Total de contratos: {len(df)}")
    return df


def gerar_relatorio_qualidade(df, nome_tabela):
    """
    Gera relatório de qualidade dos dados.
    
    Args:
        df (DataFrame): DataFrame a ser analisado
        nome_tabela (str): Nome da tabela
    """
    print(f"\n📊 Relatório de Qualidade - {nome_tabela}")
    print("=" * 60)
    
    # Informações básicas
    print(f"Total de registros: {len(df)}")
    print(f"Total de colunas: {len(df.columns)}")
    print(f"Memória utilizada: {df.memory_usage(deep=True).sum() / 1024 / 1024:.2f} MB")
    
    # Valores nulos
    print("\n🔍 Valores Nulos:")
    nulos = df.isnull().sum()
    nulos_pct = (nulos / len(df) * 100).round(2)
    nulos_df = pd.DataFrame({
        'Coluna': nulos.index,
        'Nulos': nulos.values,
        'Percentual': nulos_pct.values
    })
    nulos_df = nulos_df[nulos_df['Nulos'] > 0].sort_values('Nulos', ascending=False)
    
    if len(nulos_df) > 0:
        print(nulos_df.to_string(index=False))
    else:
        print("  ✓ Nenhum valor nulo encontrado!")
    
    # Tipos de dados
    print("\n📝 Tipos de Dados:")
    tipos = df.dtypes.value_counts()
    for tipo, count in tipos.items():
        print(f"  • {tipo}: {count} colunas")


def main():
    """Função principal"""
    print("=" * 60)
    print("🔧 PREPARAÇÃO E VALIDAÇÃO DE DADOS")
    print("Sistema de Locadora de Veículos")
    print("=" * 60)
    
    # Conectar ao banco
    print("\n📡 Conectando ao banco de dados...")
    conn = pymysql.connect(
        host='localhost',
        user='root',
        password='1234',
        database='BD_AssociacaoVeiculos'
    )
    print("  ✓ Conectado!")
    
    # Carregar dados
    print("\n📥 Carregando dados...")
    
    # Clientes
    df_clientes = pd.read_sql("SELECT * FROM Clientes", conn)
    print(f"  ✓ Clientes: {len(df_clientes)} registros")
    
    # Veículos
    df_veiculos = pd.read_sql("SELECT * FROM Veiculos", conn)
    print(f"  ✓ Veículos: {len(df_veiculos)} registros")
    
    # Contratos
    df_contratos = pd.read_sql("SELECT * FROM Contratos", conn)
    print(f"  ✓ Contratos: {len(df_contratos)} registros")
    
    conn.close()
    
    # Limpar dados
    df_clientes_limpo = limpar_clientes(df_clientes)
    df_veiculos_limpo = limpar_veiculos(df_veiculos)
    df_contratos_limpo = limpar_contratos(df_contratos)
    
    # Gerar relatórios
    gerar_relatorio_qualidade(df_clientes_limpo, "Clientes")
    gerar_relatorio_qualidade(df_veiculos_limpo, "Veículos")
    gerar_relatorio_qualidade(df_contratos_limpo, "Contratos")
    
    # Exportar dados limpos
    print("\n💾 Exportando dados limpos...")
    df_clientes_limpo.to_csv('preparacao_validacao_dados/clientes_limpo.csv', index=False, encoding='utf-8-sig')
    df_veiculos_limpo.to_csv('preparacao_validacao_dados/veiculos_limpo.csv', index=False, encoding='utf-8-sig')
    df_contratos_limpo.to_csv('preparacao_validacao_dados/contratos_limpo.csv', index=False, encoding='utf-8-sig')
    print("  ✓ Arquivos CSV exportados")
    
    df_clientes_limpo.to_parquet('preparacao_validacao_dados/clientes_limpo.parquet')
    df_veiculos_limpo.to_parquet('preparacao_validacao_dados/veiculos_limpo.parquet')
    df_contratos_limpo.to_parquet('preparacao_validacao_dados/contratos_limpo.parquet')
    print("  ✓ Arquivos Parquet exportados")
    
    print("\n✅ Processo concluído com sucesso!")


if __name__ == "__main__":
    main()
