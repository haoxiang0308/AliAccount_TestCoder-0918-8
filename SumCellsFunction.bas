' Функция для вычисления суммы ячеек в заданном диапазоне
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Перебираем каждую ячейку в диапазоне и суммируем значения
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Альтернативная более простая реализация с использованием WorksheetFunction
Function SumCellsSimple(rng As Range) As Double
    SumCellsSimple = Application.WorksheetFunction.Sum(rng)
End Function