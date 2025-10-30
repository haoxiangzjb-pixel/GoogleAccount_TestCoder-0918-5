Attribute VB_Name = "SaveSpreadsheetData"
Sub SaveSpreadsheetDataToArrayAndFile()
    ' Declaração de variáveis
    Dim dados As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim caminhoArquivo As String
    Dim nomeArquivo As String
    
    ' Obter a última linha e coluna com dados na planilha ativa
    With ActiveSheet
        ultimaLinha = .Cells(.Rows.Count, 1).End(xlUp).Row
        ultimaColuna = .Cells(1, .Columns.Count).End(xlToLeft).Column
    End With
    
    ' Redimensionar o array para acomodar os dados
    ReDim dados(1 To ultimaLinha, 1 To ultimaColuna)
    
    ' Preencher o array com dados da planilha
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dados(i, j) = ActiveSheet.Cells(i, j).Value
        Next j
    Next i
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "Dados_" & Format(Now, "ddmmyyyy_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
    caminhoArquivo = ThisWorkbook.Path & "\" & nomeArquivo
    
    ' Salvar os dados do array em um arquivo de texto
    Call SalvarArrayEmArquivo(dados, caminhoArquivo)
    
    ' Mensagem de confirmação
    MsgBox "Dados salvos com sucesso em: " & caminhoArquivo
End Sub

Sub SalvarArrayEmArquivo(ByRef dados As Variant, ByVal caminhoArquivo As String)
    Dim arquivo As Integer
    Dim i As Long, j As Long
    Dim linha As String
    
    ' Obter um número de arquivo disponível
    arquivo = FreeFile
    
    ' Abrir o arquivo para escrita
    Open caminhoArquivo For Output As #arquivo
    
    ' Escrever os dados do array no arquivo
    For i = LBound(dados, 1) To UBound(dados, 1)
        linha = ""
        For j = LBound(dados, 2) To UBound(dados, 2)
            If j = LBound(dados, 2) Then
                linha = dados(i, j)
            Else
                linha = linha & vbTab & dados(i, j)
            End If
        Next j
        Print #arquivo, linha
    Next i
    
    ' Fechar o arquivo
    Close #arquivo
End Sub

' Função auxiliar para gerar nome aleatório (alternativa)
Function GerarNomeAleatorio() As String
    Randomize
    GerarNomeAleatorio = "Dados_" & Format(Now, "yyyymmdd_hhmmss") & "_" & Int(Rnd() * 10000) & ".txt"
End Function