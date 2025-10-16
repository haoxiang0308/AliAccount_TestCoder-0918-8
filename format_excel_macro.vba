' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Dim lastRow As Long
    Dim lastCol As Long
    
    ' Set the active worksheet
    Set ws = ActiveSheet
    
    ' Auto-fit all columns
    ws.Cells.EntireColumn.AutoFit
    
    ' Format header row (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 204) ' Blue background
        .Font.Color = RGB(255, 255, 255)    ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Format the entire table with borders
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    With ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
    End With
    
    ' Format numeric columns (highlight negative values in red)
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value < 0 Then
            cell.Interior.Color = RGB(255, 200, 200) ' Light red background
        End If
    Next cell
    
    ' Add a title to the sheet
    ws.Range("A1").Select
    ws.Range("A1").Activate
    
    MsgBox "Excel sheet formatting completed!", vbInformation, "Format Complete"
End Sub

' Optional: Auto-run the macro when the workbook opens
Private Sub Workbook_Open()
    ' Uncomment the next line if you want the formatting to run automatically when the workbook opens
    ' Call FormatExcelSheet
End Sub