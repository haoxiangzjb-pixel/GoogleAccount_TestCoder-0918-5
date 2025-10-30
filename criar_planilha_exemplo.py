#!/usr/bin/env python3
"""Script para criar uma planilha de exemplo para testar o código VBA."""
from openpyxl import Workbook
import random
import string

def criar_planilha_exemplo():
    """Cria uma planilha Excel com dados de exemplo."""
    # Criar uma nova workbook
    wb = Workbook()
    ws = wb.active
    ws.title = "Dados_Exemplo"
    
    # Adicionar cabeçalhos
    headers = ["ID", "Nome", "Idade", "Departamento", "Salário"]
    ws.append(headers)
    
    # Adicionar dados de exemplo
    for i in range(1, 11):  # 10 linhas de dados
        id_valor = i
        nome = ''.join(random.choices(string.ascii_letters, k=6)).title()
        idade = random.randint(22, 65)
        depto = random.choice(["RH", "TI", "Financeiro", "Marketing", "Vendas"])
        salario = round(random.uniform(2000, 10000), 2)
        
        ws.append([id_valor, nome, idade, depto, salario])
    
    # Salvar a planilha
    filename = "/workspace/planilha_exemplo.xlsx"
    wb.save(filename)
    print(f"Planilha de exemplo criada: {filename}")

if __name__ == "__main__":
    criar_planilha_exemplo()