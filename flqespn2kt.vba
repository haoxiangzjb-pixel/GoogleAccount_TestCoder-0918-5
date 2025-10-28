Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(55, 96, 145) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the entire table with borders
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows with a light gray background
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Format numbers in columns that contain numeric data
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If InStr(cell.Value, ".") > 0 Then
                ' Format as currency if it looks like a monetary value
                If cell.Value > 1000 Then
                    cell.NumberFormat = "$#,##0.00"
                Else
                    cell.NumberFormat = "0.00"
                End If
            End If
        End If
    Next cell
    
    ' Add a title to the sheet
    ws.Range("A1").Select
    ws.Range("A1").Value = "FORMATTED DATA"
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub