type Board is array[9] array[9] integer

var board: Board
var steps is 0

routine digitValue(c: char): integer is
    var digits is "0123456789"
    for i in 1..digits.size loop
        if digits[i] = c then
            return i - 1
        end
    end
    return 0
end

routine setRow(row: integer, text: string) is
    var col is 0
    for i in 1..text.size loop
        var c is text[i]
        if c = '.' then
            col := col + 1
            board[row][col] := 0
        else
            if c /= ' ' and c /= '|' then
                col := col + 1
                board[row][col] := digitValue(c)
            end
        end
    end
end

routine loadPuzzle() is
    setRow(1, "5 3 . | . 7 . | . . .")
    setRow(2, "6 . . | 1 9 5 | . . .")
    setRow(3, ". 9 8 | . . . | . 6 .")

    setRow(4, "8 . . | . 6 . | . . 3")
    setRow(5, "4 . . | 8 . 3 | . . 1")
    setRow(6, "7 . . | . 2 . | . . 6")

    setRow(7, ". 6 . | . . . | 2 8 .")
    setRow(8, ". . . | 4 1 9 | . . 5")
    setRow(9, ". . . | . 8 . | . 7 9")
end

routine loadHardPuzzle() is
    setRow(1, "8 . . | . . . | . . .")
    setRow(2, ". . 3 | 6 . . | . . .")
    setRow(3, ". 7 . | . 9 . | 2 . .")

    setRow(4, ". 5 . | . . 7 | . . .")
    setRow(5, ". . . | . 4 5 | 7 . .")
    setRow(6, ". . . | 1 . . | . 3 .")

    setRow(7, ". . 1 | . . . | . 6 8")
    setRow(8, ". . 8 | 5 . . | . 1 .")
    setRow(9, ". 9 . | . . . | 4 . .")
end

routine canPlace(row: integer, col: integer, digit: integer): boolean is
    for i in 1..9 loop
        if board[row][i] = digit then
            return false
        end
        if board[i][col] = digit then
            return false
        end
    end
    var startRow is (row - 1) / 3 * 3 + 1
    var startCol is (col - 1) / 3 * 3 + 1
    for i in 0..2 loop
        for j in 0..2 loop
            if board[startRow + i][startCol + j] = digit then
                return false
            end
        end
    end
    return true
end

routine solve(): boolean is
    steps := steps + 1
    for row in 1..9 loop
        for col in 1..9 loop
            if board[row][col] = 0 then
                for digit in 1..9 loop
                    if canPlace(row, col, digit) then
                        board[row][col] := digit
                        if solve() then
                            return true
                        end
                        board[row][col] := 0
                    end
                end
                return false
            end
        end
    end
    return true
end

routine isValidSolution(): boolean is
    for row in 1..9 loop
        for col in 1..9 loop
            var digit is board[row][col]
            board[row][col] := 0
            var ok is digit > 0 and canPlace(row, col, digit)
            board[row][col] := digit
            if not ok then
                return false
            end
        end
    end
    return true
end

routine rowText(row: integer): string is
    var digits is "0123456789"
    var text is ""
    for col in 1..9 loop
        text := text + digits[board[row][col] + 1]
        if col % 3 = 0 and col < 9 then
            text := text + " | "
        else
            if col < 9 then
                text := text + " "
            end
        end
    end
    return text
end

routine printBoard() is
    for row in 1..9 loop
        print rowText(row)
        if row % 3 = 0 and row < 9 then
            print "------+-------+------"
        end
    end
end

routine solveAndPrint() is
    steps := 0
    if solve() then
        printBoard()
        print isValidSolution()
        print steps
    else
        print "no solution"
    end
end

routine sudoku() is
    loadPuzzle()
    solveAndPrint()
end

routine sudokuHard() is
    loadHardPuzzle()
    solveAndPrint()
end
