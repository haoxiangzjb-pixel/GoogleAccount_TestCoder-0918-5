import random
import string
import os
from datetime import datetime

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    # Create a random name with 10 random characters
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"excel_formatter_{random_chars}_{timestamp}.vba"
    return filename

def main():
    # VBA macro content
    vba_content = """' VBA Macro to Format an Excel Sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns.AutoFit
    
    ' Format the first column as date if possible
    On Error Resume Next
    ws.Columns(1).NumberFormat = "mm/dd/yyyy"
    On Error GoTo 0
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows with light gray background
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray
    Next i
    
    ' Center align all data in the used range
    ws.UsedRange.HorizontalAlignment = xlCenter
    
    MsgBox "Excel sheet formatting completed successfully!"
End Sub"""

    # Generate a random filename
    random_filename = generate_random_vba_filename()
    
    # Write the VBA content to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(vba_content)
    
    print(f"VBA macro saved to: {random_filename}")

if __name__ == "__main__":
    main()