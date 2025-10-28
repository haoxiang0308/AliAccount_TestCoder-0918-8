' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range of cells and returns their sum
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    ' Loop through each cell in the range and add its value to the total
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative simpler version using Excel's built-in SUM function
Function SimpleSum(rng As Range) As Double
    SimpleSum = Application.WorksheetFunction.Sum(rng)
End Function

' Subroutine to demonstrate usage of the function
Sub ExampleUsage()
    Dim result As Double
    result = SumCells(Range("A1:A10"))  ' Calculate sum of cells A1 to A10
    MsgBox "The sum is: " & result
End Sub