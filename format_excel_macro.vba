Attribute VB_Name = "FormatExcelMacro"
Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' This macro applies formatting to the active Excel sheet.
    '

    ' Set the font name and size for the entire sheet
    Cells.Font.Name = "Calibri"
    Cells.Font.Size = 11

    ' Auto-fit all columns
    Columns.AutoFit

    ' Format the header row (Row 1) if it exists
    With Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(217, 225, 242) ' Light blue background
        .HorizontalAlignment = xlCenter
    End With

    ' Add borders to the used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 0 ' Black
    End With

    ' Format numbers in columns B and C (if they exist) as currency
    On Error Resume Next
    Columns("B:C").NumberFormat = "$#,##0.00"
    On Error GoTo 0

    MsgBox "Formatting Complete!", vbInformation, "Macro Finished"

End Sub