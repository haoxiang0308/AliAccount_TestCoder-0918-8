Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelWorksheet()
    ' This macro formats an Excel worksheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(68, 114, 196) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column (A) differently if needed
    With ws.Columns(1)
        .ColumnWidth = 20
        .HorizontalAlignment = xlLeft
    End With
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format numbers in the sheet (if any)
    ws.UsedRange.NumberFormat = "General"
    
    ' Format date columns if they exist (assuming possible date columns)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsDate(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Freeze the top row
    ws.Rows(2).Select
    ActiveWindow.FreezePanes = True
    ws.Range("A1").Select
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub