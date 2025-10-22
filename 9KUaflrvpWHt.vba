Attribute VB_Name = "FormatSheetMacro"
Sub FormatExcelSheet()
    ' Format an Excel sheet with various formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(79, 129, 189)  ' Blue background
        .Font.Color = RGB(255, 255, 255)     ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column (A) if it exists
    If ws.UsedRange.Columns.Count >= 1 Then
        ws.Columns(1).ColumnWidth = 20
    End If
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1  ' Black
    End With
    
    ' Format even rows with a light gray background
    Dim i As Long
    For i = 2 To ws.UsedRange.Rows.Count Step 2
        ws.Rows(i).Interior.Color = RGB(240, 240, 240)
    Next i
    
    ' Format the total row (last row) if it contains "Total"
    Dim lastRow As Long
    lastRow = ws.UsedRange.Rows.Count + ws.UsedRange.Row - 1
    If InStr(LCase(CStr(ws.Cells(lastRow, 1).Value)), "total") > 0 Then
        ws.Rows(lastRow).Font.Bold = True
        ws.Rows(lastRow).Interior.Color = RGB(198, 239, 206)  ' Light green
    End If
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub