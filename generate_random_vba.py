import random
import string
import os

def generate_random_vba_file():
    # VBA macro content
    vba_content = """' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Format alternating row colors
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format numbers in the sheet
    ws.UsedRange.NumberFormat = "General"
    
    MsgBox "Excel sheet has been formatted successfully!", vbInformation
End Sub"""

    # Generate a random filename with .vba extension
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.vba'
    
    # Write the content to the randomly named file
    with open(random_name, 'w') as file:
        file.write(vba_content)
    
    print(f"VBA macro saved to: {random_name}")
    return random_name

if __name__ == "__main__":
    generate_random_vba_file()