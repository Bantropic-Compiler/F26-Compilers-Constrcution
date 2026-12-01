var upper is "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
var lower is "abcdefghijklmnopqrstuvwxyz"

routine toLower(c: char): char is
    for i in 1..upper.size loop
        if upper[i] = c then
            return lower[i]
        end
    end
    return c
end

routine isLetter(c: char): boolean is
    var low is toLower(c)
    for i in 1..lower.size loop
        if lower[i] = low then
            return true
        end
    end
    return false
end

routine isVowel(c: char): boolean is
    var low is toLower(c)
    return low = 'a' or low = 'e' or low = 'i' or low = 'o' or low = 'u'
end

routine flip(s: string): string is
    var result is ""
    for i in 1..s.size reverse loop
        result := result + s[i]
    end
    return result
end

routine letters(s: string): string is
    var result is ""
    for i in 1..s.size loop
        if isLetter(s[i]) then
            result := result + toLower(s[i])
        end
    end
    return result
end

routine isPalindrome(s: string): boolean is
    var clean is letters(s)
    return clean = flip(clean)
end

routine countVowels(s: string): integer is
    var count is 0
    for i in 1..s.size loop
        if isVowel(s[i]) then
            count := count + 1
        end
    end
    return count
end

routine countWords(s: string): integer is
    var words is 0
    var inWord is false
    for i in 1..s.size loop
        if isLetter(s[i]) then
            if not inWord then
                words := words + 1
                inWord := true
            end
        else
            inWord := false
        end
    end
    return words
end

routine longestWord(s: string): integer is
    var best is 0
    var current is 0
    for i in 1..s.size loop
        if isLetter(s[i]) then
            current := current + 1
            if current > best then
                best := current
            end
        else
            current := 0
        end
    end
    return best
end

routine analyze(text: string) is
    print flip(text)
    print countWords(text)
    print countVowels(text)
    print longestWord(text)
    print isPalindrome(text)
end
