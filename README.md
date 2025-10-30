# Uso do Array em VBA para Armazenar Dados de Planilha

Este projeto contém um exemplo de código VBA que demonstra como:

1. Usar um array para armazenar dados de uma planilha Excel
2. Salvar esses dados em um arquivo com nome aleatório

## Arquivos incluídos:

- `SaveSpreadsheetData.bas` - Código VBA principal com as funções necessárias
- `planilha_exemplo.xlsx` - Planilha de exemplo para testar o código

## Como usar:

1. Abra o Excel e pressione `ALT + F11` para abrir o Editor do VBA
2. No menu `Inserir`, selecione `Módulo`
3. Cole o conteúdo do arquivo `SaveSpreadsheetData.bas` no módulo
4. Abra a planilha que contém os dados que deseja salvar
5. Execute a sub-rotina `SaveSpreadsheetDataToArrayAndFile()`

## Funcionalidades:

- Lê todos os dados da planilha ativa (da célula A1 até a última célula com dados)
- Armazena os dados em um array bidimensional
- Gera um nome de arquivo aleatório baseado na data/hora atual e um número aleatório
- Salva os dados do array em um arquivo de texto (.txt) separado por tabulações
- Exibe uma mensagem de confirmação com o caminho do arquivo salvo

## Observações:

- O nome do arquivo gerado seguirá o padrão: `Dados_ddmmyyyy_hhmmss_numeroaleatorio.txt`
- Os dados são salvos no mesmo diretório do arquivo Excel ativo
- O código lida com qualquer número de linhas e colunas na planilha