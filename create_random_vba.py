#!/usr/bin/env python3
import random
import string
import os

def generate_random_vba_file():
    # Generate a random name for the VBA file
    random_name = "format_macro_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".vba"
    
    # VBA macro code that formats an Excel sheet
    vba_code = '''Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format alternate rows
    Dim i As Integer
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format date columns (if any)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Center all text
    ws.UsedRange.HorizontalAlignment = xlCenter
    
    MsgBox "Excel sheet formatted successfully!"
End Sub'''

    # Write the VBA code to the randomly named file
    with open(random_name, 'w') as f:
        f.write(vba_code)
    
    print(f"VBA macro saved to: {random_name}")
    return random_name

if __name__ == "__main__":
    generate_random_vba_file()