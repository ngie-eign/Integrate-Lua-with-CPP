--- Import with `dofile("spot.lua") or call directly with lua interpreter.
---
--- A little bit of everything from Chapter 2.
---
--- Cool to see that Unicode renders properly out of the box in Lua :) (EVEN
--- BACK TO 5.1!!).
---
--- SPDX-License-Identifier: BSD-0-Clause

function count(i, j)
    local in_fr = {
        "un", "deux", "trois", "quatre", "cinq", "six", "sept", "huit", "neuf", "dix"
    }
    local in_jp = {
        "一", "二", "三", "四", "五", "六", "七", "八", "九", "十"
    }
    local in_sp = {
        "uno", "dos", "tres", "cuatro", "cinco", "seis", "siete", "ocho", "nueve", "diez"
    }
    print("Hey! Let's count from " .. i .. " to " .. j .. " in French/Japanese/Spanish!")
    while i <= j do
        --- Reminder: `print(..)` is like python's `print(..)` builtin,
        --- behavior-wise.
        print("| " .. i .. " | " .. in_fr[i] .. " | " .. in_jp[i] .. " | " .. in_sp[i] .. " | ")
        i = i + 1
    end
    assert(i == j + 1)
end
count(1, 10)

function who_drank_all_the_beer(bottles_of_beer_on_the_wall)
    local line, next_desc
    repeat
        --- Reminder: `print(..)` is like python's `print(..)` builtin,
        --- behavior-wise.

        if bottles_of_beer_on_the_wall == 1 then
            next_desc = "No more bottles of beer on the wall. :("
        elseif bottles_of_beer_on_the_wall == 2 then
            next_desc = "1 bottle of beer on the wall."
        else
            next_desc = bottles_of_beer_on_the_wall - 1
            next_desc = next_desc .. " bottles of beer on the wall."
        end
        line = bottles_of_beer_on_the_wall .. " bottles of beer on the wall. "
        line = line .. bottles_of_beer_on_the_wall .. " bottles of beer. "
        line = line .. "Take 1 down & pass it around. " .. next_desc
        print(line)

        bottles_of_beer_on_the_wall = bottles_of_beer_on_the_wall - 1
    until bottles_of_beer_on_the_wall == 0
    assert(bottles_of_beer_on_the_wall == 0)
end
who_drank_all_the_beer(5)

function sing_happy_days()
    local line = ""
    local days_of_the_week = {
        "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"
    }
    for index, day in pairs(days_of_the_week) do
        if index < #days_of_the_week then
            line = line .. day .. ", "
            if index and index % 2 == 0 then
                print(line .. "Happy days.")
                line = ""
            end
        else
            print(day .. ", what a day. Rockin' all week with you!")
        end
    end
end
sing_happy_days()

--- vim: syntax=lua:expandtab:shiftwidth=4:softtabstop=4
