Function SumCells(rng As Range) As Double
    ' Function to calculate the sum of cells in a given range
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function