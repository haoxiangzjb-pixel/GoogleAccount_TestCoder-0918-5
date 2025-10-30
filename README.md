# Armazenamento de Dados de Planilha em Array VBA

Este projeto contém um exemplo de código VBA que demonstra como:

1. Carregar dados de uma planilha Excel para um array
2. Salvar esses dados em um arquivo com nome aleatório

## Arquivos

- `SaveSpreadsheetData.bas`: Código VBA com as funções necessárias
- `excel_example/`: Diretório onde os arquivos de saída serão salvos (quando executados no Excel)

## Como usar

1. Abra o Excel
2. Pressione `ALT + F11` para abrir o editor VBA
3. Crie um novo módulo (`Inserir > Módulo`)
4. Cole o conteúdo do arquivo `SaveSpreadsheetData.bas`
5. Execute a sub `ExemploUso()` para testar com dados de exemplo
6. Ou execute `SaveSpreadsheetDataToArray()` diretamente para salvar os dados da planilha ativa

## Funcionalidades

- Lê todos os dados da planilha ativa
- Armazena os dados em um array bidimensional
- Gera um nome de arquivo aleatório baseado na data/hora
- Salva os dados em formato de texto separado por tabulação
- Exibe mensagem de confirmação com o caminho do arquivo salvo

O nome do arquivo gerado seguirá o formato: `Dados_ddmmyyyy_hhmmss_nnnn.txt` onde:
- `ddmmyyyy` é a data (dia, mês, ano)
- `hhmmss` é a hora (hora, minuto, segundo)
- `nnnn` é um número aleatório de 4 dígitos