var source is ""
var position is 1
var failed is false

routine parseExpression(): real

routine digitValue(c: char): integer is
    var digits is "0123456789"
    for i in 1..digits.size loop
        if digits[i] = c then
            return i - 1
        end
    end
    return -1
end

routine atEnd(): boolean is
    return position > source.size
end

routine skipSpaces() is
    while position <= source.size loop
        if source[position] /= ' ' then
            break
        end
        position := position + 1
    end
end

routine nextIs(c: char): boolean is
    skipSpaces()
    if atEnd() then
        return false
    end
    return source[position] = c
end

routine parseNumber(): real is
    var whole is 0.0
    var count is 0
    while position <= source.size loop
        var digit is digitValue(source[position])
        if digit < 0 then
            break
        end
        whole := whole * 10.0 + digit
        count := count + 1
        position := position + 1
    end
    if count = 0 then
        failed := true
        return 0.0
    end
    if position <= source.size then
        if source[position] = '.' then
            position := position + 1
            var fraction is 0.0
            var scale is 1.0
            var fractionDigits is 0
            while position <= source.size loop
                var digit is digitValue(source[position])
                if digit < 0 then
                    break
                end
                fraction := fraction * 10.0 + digit
                scale := scale * 10.0
                fractionDigits := fractionDigits + 1
                position := position + 1
            end
            if fractionDigits = 0 then
                failed := true
            end
            return whole + fraction / scale
        end
    end
    return whole
end

routine parseFactor(): real is
    if nextIs('(') then
        position := position + 1
        var inner is parseExpression()
        if nextIs(')') then
            position := position + 1
        else
            failed := true
        end
        return inner
    end
    if nextIs('-') then
        position := position + 1
        return 0.0 - parseFactor()
    end
    skipSpaces()
    return parseNumber()
end

routine parseTerm(): real is
    var value is parseFactor()
    while not failed loop
        if nextIs('*') then
            position := position + 1
            value := value * parseFactor()
        else
            if nextIs('/') then
                position := position + 1
                var divisor is parseFactor()
                if divisor = 0.0 then
                    failed := true
                else
                    value := value / divisor
                end
            else
                break
            end
        end
    end
    return value
end

routine parseExpression(): real is
    var value is parseTerm()
    while not failed loop
        if nextIs('+') then
            position := position + 1
            value := value + parseTerm()
        else
            if nextIs('-') then
                position := position + 1
                value := value - parseTerm()
            else
                break
            end
        end
    end
    return value
end

routine evaluate(text: string): real is
    source := text
    position := 1
    failed := false
    var value is parseExpression()
    skipSpaces()
    if not atEnd() then
        failed := true
    end
    return value
end

routine calc(text: string) is
    var value is evaluate(text)
    if failed then
        print "error"
    else
        print value
    end
end

routine demo() is
    calc("1 + 2 * 3")
    calc("(1 + 2.5) * 3")
    calc("2 * (3.25 + 4) * 5 - 6 / 4")
    calc("-(4.5 - 10) / 2")
    calc("0.1 + 0.2")
    calc("10 / (5 - 5)")
    calc("3. + 1")
    calc("2 +")
end
