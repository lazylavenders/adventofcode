@time begin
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

function distance(a::Complex, b::Complex)
    return abs(a - b)
end

function part2()
    squares::Int = 0
    pts = Set(BOXES)
    for a in 1: length(BOXES) - 1
        A::Complex = BOXES[a]
        for B::Complex in BOXES[a + 1:end]
            A == B && continue
            for i in (+, -)
                z, y = i(A, (A - B)im), i(B, (A - B)im)
                if z in pts && y in pts
                    squares += 1
                end
            end
        end
    end
    return round(Int, squares / 4)
end

println("The answer for part 2 is ", part2()) end
