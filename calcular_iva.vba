Function CalcularIVA(importe As Double, Optional tasaIVA As Double = 0.19) As Double
    ' Calcula el IVA aplicando la tasa al importe
    CalcularIVA = importe * tasaIVA
End Function

Sub EjemploUso()
    ' Ejemplo de uso de la función CalcularIVA
    Dim importeBase As Double
    Dim ivaCalculado As Double
    
    importeBase = 1000 ' Ejemplo de importe
    ivaCalculado = CalcularIVA(importeBase)
    
    Debug.Print "Importe base: " & importeBase
    Debug.Print "IVA calculado: " & ivaCalculado
    Debug.Print "Total con IVA: " & (importeBase + ivaCalculado)
End Sub