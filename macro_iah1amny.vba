Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    ' Set the active worksheet
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (assuming headers are in row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189) ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White font
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column as an example
    ws.Columns(1).ColumnWidth = 20
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format alternate rows with a light color
    Dim lastRow As Long
    Dim i As Long
    lastRow = ws.UsedRange.Rows.Count
    
    For i = 2 To lastRow Step 2
        ws.Rows(i).Interior.Color = RGB(242, 242, 242) ' Light gray
    Next i
    
    ' Format date columns if any (assuming dates might be in columns with "Date" in header)
    Dim j As Long
    For j = 1 To ws.UsedRange.Columns.Count
        If InStr(1, UCase(ws.Cells(1, j).Value), "DATE") > 0 Then
            ws.Columns(j).NumberFormat = "mm/dd/yyyy"
        End If
    Next j
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation
End Sub