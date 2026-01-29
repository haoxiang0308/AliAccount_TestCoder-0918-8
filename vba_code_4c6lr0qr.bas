Option Explicit

' 使用For循环填充单元格
Sub FillCellsWithForLoop()
    Dim i As Integer
    Dim j As Integer
    Dim ws As Worksheet
    
    Set ws = ThisWorkbook.Worksheets("Sheet1")
    
    ' 清空工作表
    ws.Cells.Clear
    
    ' 使用嵌套For循环填充A1:C5区域
    For i = 1 To 5
        For j = 1 To 3
            ws.Cells(i, j).Value = "R" & i & "C" & j
            ws.Cells(i, j).Interior.Color = RGB(200, 230, 255)
        Next j
    Next i
    
    MsgBox "单元格填充完成！"
End Sub

' 使用Do While循环填充单元格
Sub FillCellsWithDoWhile()
    Dim row As Integer
    Dim col As Integer
    Dim ws As Worksheet
    
    Set ws = ThisWorkbook.Worksheets("Sheet1")
    
    row = 1
    col = 5
    
    ' 使用Do While循环
    Do While row <= 5
        ws.Cells(row, col).Value = "DoWhile Row " & row
        ws.Cells(row, col).Font.Bold = True
        row = row + 1
    Loop
    
    MsgBox "Do While循环填充完成！"
End Sub

' 使用For Each循环遍历单元格区域
Sub FillCellsWithForEach()
    Dim cell As Range
    Dim ws As Worksheet
    
    Set ws = ThisWorkbook.Worksheets("Sheet1")
    
    ' 使用For Each循环
    For Each cell In ws.Range("A10:A20")
        cell.Value = cell.Row
        cell.Offset(0, 1).Value = cell.Column
    Next cell
    
    MsgBox "For Each循环填充完成！"
End Sub

' 主程序：运行所有示例
Sub RunAllExamples()
    Call FillCellsWithForLoop
    Call FillCellsWithDoWhile
    Call FillCellsWithForEach
End Sub
