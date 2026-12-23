function question_1()
    return "%S+"
end

function question_2()
    local str = "C++ loves Lua."
    local words = {}
    for word in string.gmatch(str, "[^%s%.]+") do
        table.insert(words, 1, word)
    end
    return table.concat(words, " ") .. "."
end
assert(question_2() == "Lua loves C++.")

function question_3()
    return string.reverse(string.gsub("C++ loves Lua.", "%S+", string.reverse))
end
--- This fails the assertion.
--- * ".Lua loves C++" is what's returned with `[^%s%.]+`.
--- * "Lua. loves C++" is what's returned with `%S+`.
assert(question_3() == "Lua loves C++.")
