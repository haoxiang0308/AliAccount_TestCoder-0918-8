Function CalcularIVA(importe As Double, tasaIVA As Double) As Double
    ' Esta función calcula el IVA a partir de un importe y una tasa de IVA
    CalcularIVA = importe * tasaIVA
End Function

Sub EjemploUso()
    ' Ejemplo de uso de la función CalcularIVA
    Dim importeBase As Double
    Dim tasa As Double
    Dim iva As Double
    
    importeBase = 100 ' Ejemplo de importe
    tasa = 0.19 ' Ejemplo de tasa de IVA (19%)
    
    iva = CalcularIVA(importeBase, tasa)
    
    Debug.Print "Importe base: " & importeBase
    Debug.Print "Tasa de IVA: " & tasa * 100 & "%"
    Debug.Print "IVA: " & iva
    Debug.Print "Total con IVA: " & importeBase + iva
End Sub