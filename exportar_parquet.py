"""
Script para exportar resultados de consultas SQL para formato Parquet.
Parquet é um formato colunar otimizado para Big Data e análises.

Autor: Gabriela Lima
Data: 2025-11-13
Requisitos: pandas, pymysql, pyarrow
"""

import pandas as pd
import pymysql
import pyarrow.parquet as pq

# Configuração de conexão com MySQL
# ATENÇÃO: Em produção, use variáveis de ambiente para credenciais
conn = pymysql.connect(
    host='localhost',
    user='root',
    password='1234',  # Nunca commitar senhas reais!
    database='BD_AssociacaoVeiculos'
)

# Ler a consulta SQL
with open('c:/Users/gabri/OneDrive/Documentos/ConsultaFabricantesSQL/consulta_avancada.sql', 'r', encoding='utf-8') as f:
    query = f.read()
    # Remover o USE BD_AssociacaoVeiculos
    query = query.replace('USE BD_AssociacaoVeiculos;', '').strip()

# Executar consulta SQL e carregar resultado em DataFrame
print('Executando consulta SQL...')
df = pd.read_sql(query, conn)

# Exportar para múltiplos formatos
print('\nExportando arquivos...')

# Parquet: formato colunar otimizado para Big Data
df.to_parquet('resultado_consulta.parquet', engine='pyarrow', compression='snappy', index=False)
print('✓ Parquet: resultado_consulta.parquet')

# CSV: formato universal compatível com Excel
df.to_csv('resultado_consulta.csv', index=False, encoding='utf-8-sig')
print('✓ CSV: resultado_consulta.csv')

# Excel: formato para relatórios e apresentações
df.to_excel('resultado_consulta.xlsx', index=False, engine='openpyxl')
print('✓ Excel: resultado_consulta.xlsx')

# Fechar conexão
conn.close()

# Estatísticas finais
print(f'\n📊 Estatísticas:')
print(f'  • Total de registros: {len(df)}')
print(f'  • Colunas: {len(df.columns)}')
