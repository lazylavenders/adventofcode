const inpstr = read("day3.txt", String) |> chomp
const mat = split.(split(inpstr, '\n'), "")
const n = mat |> length |> floor
±(a, b) = a+b, a-b
function boxes(mat)::Vector{Complex}
    huh = Complex[]
    for x in eachindex(mat)
        for y in eachindex(mat[x])
            if mat[x][y] == "#"
                push!(huh, Complex(x, y))
            end
        end
    end
    return huh
end
const BOXES = boxes(mat)
function getopps(index::Complex, data::Vector{Complex})::Vector{Complex}
    return intersect(
        index .+ (1+1im) * collect(range(1,n::Int - max(index.re, index.im)::Int)),
        data
    )
end

function part1(; BOXES = BOXES)::Int
    squares::Int = 0
    for a in eachindex(BOXES)
        for b in getopps(BOXES[a], BOXES[a:end])
            if Complex(BOXES[a].re, b.im) in BOXES && Complex(b.re, BOXES[a].im) in BOXES
                squares += 1
            end
        end
    end
    return squares
end
println("The answer for part 1 is ", part1())
