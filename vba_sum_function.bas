' Функция для вычисления суммы ячеек
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    
    total = 0
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Альтернативная функция для суммирования с проверкой на ошибки
Function SumRangeSafe(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    Dim cellValue As Variant
    
    total = 0
    For Each cell In rng
        cellValue = cell.Value
        If Not IsError(cellValue) And IsNumeric(cellValue) Then
            total = total + CDbl(cellValue)
        End If
    Next cell
    
    SumRangeSafe = total
End Function