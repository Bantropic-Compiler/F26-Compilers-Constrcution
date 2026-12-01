type Student is record
    var id: integer
    var score: integer
    var grade: char
end

type Group is array[8] Student

routine nextRandom(seed: integer): integer is
    return (seed * 75 + 74) % 65537
end

routine gradeFor(score: integer): char is
    if score >= 90 then
        return 'A'
    end
    if score >= 75 then
        return 'B'
    end
    if score >= 60 then
        return 'C'
    end
    return 'F'
end

routine makeGroup(seed: integer): Group is
    var group: Group
    var state is seed
    for i in 1..8 loop
        state := nextRandom(state)
        var s: Student
        s.id := 100 + i
        s.score := state % 61 + 40
        s.grade := gradeFor(s.score)
        group[i] := s
    end
    return group
end

routine sortByScore(group: Group) is
    for i in 2..8 loop
        var key is group[i]
        var j is i - 1
        while j >= 1 loop
            if group[j].score <= key.score then
                break
            end
            group[j + 1] := group[j]
            j := j - 1
        end
        group[j + 1] := key
    end
end

routine findScore(group: Group, target: integer): integer is
    var low is 1
    var high is 8
    while low <= high loop
        var mid is (low + high) / 2
        if group[mid].score = target then
            return mid
        end
        if group[mid].score < target then
            low := mid + 1
        else
            high := mid - 1
        end
    end
    return 0
end

routine countGrade(group: Group, grade: char): integer is
    var count is 0
    for s in group loop
        if s.grade = grade then
            count := count + 1
        end
    end
    return count
end

routine rank(seed: integer, target: integer) is
    var group is makeGroup(seed)
    sortByScore(group)
    for s in group loop
        print s.id
        print s.score
        print s.grade
    end
    var position is findScore(group, target)
    if position = 0 then
        print "not found"
    else
        print group[position].id
    end
    print countGrade(group, 'A')
end
