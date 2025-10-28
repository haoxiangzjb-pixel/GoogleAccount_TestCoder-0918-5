' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim lastCol As Long
    
    ' Set the active worksheet
    Set ws = ActiveSheet
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format header row (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Add borders to the used range
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol))
        .Borders.LineStyle = xlContinuous
        .Borders.Weight = xlThin
    End With
    
    ' Format alternate rows with light gray background
    Dim i As Long
    For i = 2 To lastRow Step 2
        ws.Range(ws.Cells(i, 1), ws.Cells(i, lastCol)).Interior.Color = RGB(240, 240, 240)
    Next i
    
    ' Format numbers in the used range to have 2 decimal places if they are numeric
    Dim cell As Range
    For Each cell In ws.Range(ws.Cells(2, 1), ws.Cells(lastRow, lastCol))
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            cell.NumberFormat = "0.00"
        End If
    Next cell
    
    ' Adjust row height
    ws.Rows.RowHeight = 15
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub