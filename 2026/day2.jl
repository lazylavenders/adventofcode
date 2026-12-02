const inputstr = read("day2.txt", String)
const defstr   = "roygbvroygbv"

function day1(istr)
	p = 1
	for i in istr
		p += findfirst(i, defstr[p % 6 + 1 : end])
	end
	return p - 1	
end

function day2(istr)
	wstr = sort(istr|>collect, by = x -> findfirst(x, "rvbgyo")) |> join
	uniquestr = wstr |> unique |> join
	return day1(uniquestr) + 6 * sum((count.(uniquestr |> collect, wstr) .- 1))
end

println("The answer for part 1 is ", day1(inputstr),
	"\nThe answer for part 2 is ", day2(inputstr))
