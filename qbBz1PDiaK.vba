Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Set variables for the active sheet
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (assuming first row contains headers)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(54, 95, 145) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White font
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    ws.Columns.AutoFit
    
    ' Format the first column as an example
    With ws.Columns(1)
        .HorizontalAlignment = xlLeft
        .VerticalAlignment = xlTop
    End With
    
    ' Add borders to the used range
    With ws.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format any cells with numbers to have 2 decimal places
    Dim cell As Range
    For Each cell In ws.UsedRange
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If cell.Value <> Int(cell.Value) Then
                cell.NumberFormat = "#,##0.00"
            Else
                cell.NumberFormat = "#,##0"
            End If
        End If
    Next cell
    
    ' Adjust row heights to fit content
    ws.Rows.AutoFit
    
    MsgBox "Worksheet formatting completed successfully!", vbInformation
End Sub