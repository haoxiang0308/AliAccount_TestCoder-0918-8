Sub FormatExcelSheet()
    '
    ' FormatExcelSheet Macro
    ' Formats the active Excel sheet with a title, headers, and basic styling.
    '

    ' Disable screen updating for better performance
    Application.ScreenUpdating = False

    ' Clear any existing formatting on the used range
    Cells.Select
    Selection.ClearFormats
    Selection.Font.Name = "Calibri"
    Selection.Font.Size = 11

    ' Insert and format the title in cell A1
    Range("A1").Value = "Monthly Sales Report"
    With Range("A1")
        .Font.Name = "Arial"
        .Font.Size = 16
        .Font.Bold = True
        .HorizontalAlignment = xlCenter
        .VerticalAlignment = xlCenter
    End With

    ' Insert sample headers in row 3
    Range("A3").Value = "Product"
    Range("B3").Value = "Q1 Sales"
    Range("C3").Value = "Q2 Sales"
    Range("D3").Value = "Q3 Sales"

    ' Format the header row (row 3)
    With Range("A3:D3")
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .Borders.LineStyle = xlContinuous
    End With

    ' Insert sample data in rows 4 and 5
    Range("A4").Value = "Product A"
    Range("B4").Value = 15000
    Range("C4").Value = 18000
    Range("D4").Value = 21000

    Range("A5").Value = "Product B"
    Range("B5").Value = 12000
    Range("C5").Value = 14500
    Range("D5").Value = 16000

    ' Format the data range (A4:D5)
    With Range("A4:D5")
        .Borders.LineStyle = xlContinuous
        .NumberFormat = "#,##0.00" ' Format numbers with commas and 2 decimals
    End With

    ' Auto-fit column widths
    Columns("A:D").AutoFit

    ' Re-enable screen updating
    Application.ScreenUpdating = True

    MsgBox "Excel sheet formatted successfully!", vbInformation, "Macro Complete"

End Sub