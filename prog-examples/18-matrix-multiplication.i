type Matrix is array[3] array[3] integer

routine identity(): Matrix is
    var m: Matrix
    for i in 1..3 loop
        m[i][i] := 1
    end
    return m
end

routine multiply(a: Matrix, b: Matrix): Matrix is
    var c: Matrix
    for i in 1..3 loop
        for j in 1..3 loop
            var sum is 0
            for k in 1..3 loop
                sum := sum + a[i][k] * b[k][j]
            end
            c[i][j] := sum
        end
    end
    return c
end

routine power(m: Matrix, n: integer): Matrix is
    if n = 0 then
        return identity()
    end
    var half is power(m, n / 2)
    var squared is multiply(half, half)
    if n % 2 = 1 then
        return multiply(squared, m)
    end
    return squared
end

routine trace(m: Matrix): integer is
    var total is 0
    for i in 1..3 loop
        total := total + m[i][i]
    end
    return total
end

routine showProduct() is
    var a: Matrix
    var b: Matrix
    for i in 1..3 loop
        for j in 1..3 loop
            a[i][j] := (i - 1) * 3 + j
            b[i][j] := (3 - i) * 3 + (4 - j)
        end
    end
    var c is multiply(a, b)
    for i in 1..3 loop
        print c[i][1]
        print c[i][2]
        print c[i][3]
    end
    print trace(c)
end

routine tribonacci(n: integer) is
    var step: Matrix
    step[1][1] := 1
    step[1][2] := 1
    step[1][3] := 1
    step[2][1] := 1
    step[3][2] := 1
    var p is power(step, n)
    print p[3][3]
end
