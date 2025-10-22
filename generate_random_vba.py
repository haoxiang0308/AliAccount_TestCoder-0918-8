import random
import string
import os

def generate_random_vba_filename():
    """Generate a random .vba filename"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_string}.vba"

def create_vba_macro_content():
    """Return the VBA macro content"""
    return '''Attribute VB_Name = "FormatMacro"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Format headers in row 1
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(55, 96, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Columns.AutoFit
    
    ' Add borders to used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format date columns if any (assuming possible date columns)
    Dim cell As Range
    For Each cell In UsedRange
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Set column widths for better readability
    Columns("A:D").ColumnWidth = 15
    
    MsgBox "Worksheet formatting completed!", vbInformation
End Sub'''

def main():
    # Generate a random .vba filename
    random_filename = generate_random_vba_filename()
    
    # Create the full path
    file_path = os.path.join("/workspace", random_filename)
    
    # Write the VBA macro content to the randomly named file
    with open(file_path, 'w') as f:
        f.write(create_vba_macro_content())
    
    print(f"VBA macro saved to: {file_path}")

if __name__ == "__main__":
    main()