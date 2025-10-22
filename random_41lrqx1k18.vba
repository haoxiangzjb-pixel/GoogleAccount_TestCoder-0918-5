Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White font
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns (if any) - assuming column with "Date" in header
    Dim col As Integer
    For col = 1 To ws.UsedRange.Columns.Count
        If InStr(LCase(Cells(1, col).Value), "date") > 0 Then
            Columns(col).NumberFormat = "mm/dd/yyyy"
        End If
    Next col
    
    ' Format currency columns (if any) - assuming column with "amount", "price", "cost", or "total" in header
    For col = 1 To ws.UsedRange.Columns.Count
        Dim headerText As String
        headerText = LCase(Cells(1, col).Value)
        If InStr(headerText, "amount") > 0 Or InStr(headerText, "price") > 0 Or _
           InStr(headerText, "cost") > 0 Or InStr(headerText, "total") > 0 Then
            Columns(col).NumberFormat = "$#,##0.00"
        End If
    Next col
    
    MsgBox "Excel sheet formatted successfully!", vbInformation
End Sub