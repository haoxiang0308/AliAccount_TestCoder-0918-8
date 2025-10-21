Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' This macro formats an Excel sheet with common formatting options
    
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Add borders to used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format numbers in columns with currency or number formatting
    Dim rng As Range
    Dim cell As Range
    
    For Each rng In ws.UsedRange.Areas
        For Each cell In rng
            If IsNumeric(cell.Value) And cell.Value <> "" Then
                ' If number has decimal places, format as currency
                If InStr(CStr(cell.Value), ".") > 0 Then
                    cell.NumberFormat = "$#,##0.00"
                Else
                    cell.NumberFormat = "#,##0"
                End If
            End If
        Next cell
    Next rng
    
    ' Freeze the top row
    ws.Rows("2:2").Select
    ActiveWindow.FreezePanes = True
    ws.Cells(1, 1).Select ' Return to top-left cell
    
    MsgBox "Excel sheet formatting completed!", vbInformation
End Sub