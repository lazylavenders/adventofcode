@time begin

const intinp = parse.(Int, readlines("day1.txt"))

const endres = sort(unique(intinp), by = x-> count(==(x), intinp))
const ans1 = prod(endres[end:-1:end-2])

#################################
## PART TWO ####################
###############################

const ans2 = prod(endres[1:3])

println("The answer to part 1 is $ans1
The answer to the part 2 is $ans2")
end