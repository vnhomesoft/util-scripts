REM  *****  BASIC  *****

Sub LookupAndCopy()

    Dim oDoc As Object
    Dim oSheetSource As Object
    Dim oSheetTarget As Object
    Dim sourceData()
    Dim sourceRow As Integer
    Dim targetRow As Integer
    Dim keyToFind As String
    Dim i As Integer
    
    'Row and column here are zero-based
    Const targetStartRow = 0
    Const targetEndRow = 999
    Const targetLookupCol = 0
    Const targetCol = 1
    Const targetRowsStep = 1
    Const sourceStartRow = 0


    oDoc = ThisComponent
    oSheetSource = oDoc.Sheets.getByName("Sheet2")  ' Sheet for reference
    oSheetTarget = oDoc.Sheets.getByName("Sheet1")  ' Sheet to update

    ' Load source data into array
    Dim maxSourceRows As Integer : maxSourceRows = 999
    ReDim sourceData(0 To maxSourceRows - 1, 0 To 1) ' Assuming 2 columns: key and value

    For sourceRow = 0 To maxSourceRows - 1
        sourceData(sourceRow, 0) = oSheetSource.getCellByPosition(0, sourceRow).String ' Key
        sourceData(sourceRow, 1) = oSheetSource.getCellByPosition(1, sourceRow).String ' Value
    Next sourceRow

    ' Loop through target sheet and lookup
    For targetRow = targetStartRow To targetEndRow Step targetRowsStep
        keyToFind = oSheetTarget.getCellByPosition(targetLookupCol, targetRow).String
        If keyToFind <> "" Then
            For i = sourceStartRow To maxSourceRows - 1
                If sourceData(i, 0) = keyToFind Then
                    oSheetTarget.getCellByPosition(targetCol, targetRow).String = sourceData(i, 1)
                    Exit For
                End If
            Next i
        End If
    Next targetRow
End Sub

        
Sub Main
	LookupAndCopy()
End Sub
