#!/usr/bin/julia
const inpstr = replace(read("day4.txt", String) |> chomp |> lowercase, "\r"=>"")
const rows = string.(chomp.(split(inpstr, '\n')))
process(row) = Dict{Int, Any}(filter(x -> x[2] != '?', enumerate(row) |> collect))

function minor(n::Int, d::Dict; debug=false)
    x = fill('Z', n) # Z is our placeholder for nothing
    #debug && @show d |> length
    for key in keys(d)
        modkey = mod1(key, n)
       # debug && @show modkey
        if x[modkey] == 'Z'
            x[modkey] = d[key]
        elseif x[modkey] == d[key]
        else
            #debug && println(x[modkey],  d[key])
            return false
        end
        #debug && println("x -> $x\n$modkey ", x[modkey])
    end
    true
end

function rowsolve(row::String; debug=false)::Int
    n = row |> length
    d = process(row)
    #debug && @show d

    for i in max(1, length(unique(values(d)))):n
        # bc pigeon hole principle
        #debug && @show minor(i, d)
        if minor(i, d)
            return i
        end
    end
    error("What the helly $row")
end

function part1(rows=rows, debug = false)
    sum(rowsolve.(rows; debug=debug))
end

println("The answer to part 1 is  ", part1())
println("The answer to part 2 is  ", replace(inpstr, "\n"=>"") |> rowsolve)
