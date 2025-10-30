Sub SaveSpreadsheetDataToArray()
    ' Declaração de variáveis
    Dim dados As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim caminhoArquivo As String
    Dim nomeArquivo As String
    
    ' Obter as dimensões dos dados
    ultimaLinha = ActiveSheet.Cells(Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ActiveSheet.Cells(1, Columns.Count).End(xlToLeft).Column
    
    ' Carregar dados da planilha para o array
    dados = ActiveSheet.Range(ActiveSheet.Cells(1, 1), ActiveSheet.Cells(ultimaLinha, ultimaColuna)).Value
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salvar dados em arquivo de texto
    Dim fileNum As Integer
    fileNum = FreeFile
    
    Open caminhoArquivo For Output As #fileNum
    
    ' Escrever dados no arquivo
    For i = 1 To UBound(dados, 1)
        Dim linha As String
        linha = ""
        For j = 1 To UBound(dados, 2)
            If j = 1 Then
                linha = dados(i, j)
            Else
                linha = linha & vbTab & dados(i, j)
            End If
        Next j
        Print #fileNum, linha
    Next i
    
    Close #fileNum
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso em: " & caminhoArquivo
End Sub

Sub ExemploUso()
    ' Esta sub adiciona alguns dados de exemplo à planilha ativa e depois salva usando a função
    Dim i As Long, j As Long
    
    ' Limpar dados antigos
    ActiveSheet.Cells.Clear
    
    ' Adicionar cabeçalhos
    ActiveSheet.Cells(1, 1).Value = "Nome"
    ActiveSheet.Cells(1, 2).Value = "Idade"
    ActiveSheet.Cells(1, 3).Value = "Cidade"
    
    ' Adicionar dados de exemplo
    For i = 2 To 6
        ActiveSheet.Cells(i, 1).Value = "Pessoa" & (i - 1)
        ActiveSheet.Cells(i, 2).Value = 20 + (i * 3)
        ActiveSheet.Cells(i, 3).Value = "Cidade" & (i - 1)
    Next i
    
    ' Chamar a função para salvar os dados
    Call SaveSpreadsheetDataToArray
End Sub