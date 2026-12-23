--- Exercises at the end of Chapter 2.
---
--- SPDX-License-Identifier: BSD-0-Clause
---
--- Q: What pattern matches non-space characters?
--- A: `[^[:space:]]` in the POSIX ERE parlance, but it seems that the author was
--- hinting at using `%a`!!
---
--- (That didn't work because apparently "words" don't include non-alphabetical
--- letters, so "C++" came out as "C" :/..)

--- Q: Using `string.gmatch()` and a generic for-loop, reverse the sentence, "C++
--- loves Lua." The output should be "Lua loves C++."

orig_str = "C++ loves Lua."
exp_str = "Lua loves C++."
backwards = {}

for word in string.gmatch(orig_str, "[%a%+]+") do
    table.insert(backwards, 1, word)
end
if false then
    s = ""
    for i, word in ipairs(backwards) do
        s = s .. backwards[i]
        if i == #backwards then
            s = s .. "."
        else
            s = s .. " "
        end
    end
else
    s = table.concat(backwards, " ") .. "."
end
assert(s == exp_str)

--- TODO: figure out if this can be optimized further into an O(n) solution
--- with an unknown number of words.

--- Q: Can you use `string.gsub` and achieve the same with one line of code?

s = string.gsub(orig_str, "([%a%+]+)%s+([%a%+]+)%s+([%a%+]+)", "%3 %2 %1")
assert(s == exp_str)

--- TODO: figure out if this can be done without knowing the number of patterns
--- beforehand.

--- vim: syntax=lua:expandtab:shiftwidth=4:softtabstop=4
