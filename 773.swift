while true {
	let input = readLine()!.split(separator: " ")
	let totalCapacity = Int(input[0])!
	let typesCount = Int(input[1])!

	if totalCapacity == 0 && typesCount == 0 {
		break
	}

	let maxPerType = readLine()!.split(separator: " ").map({ Int($0)! })
	let availablePerType = readLine()!.split(separator: " ").map({ Int($0)! })

	let totalAvailable = availablePerType.reduce(0, +)
	let allWithinLimit = zip(maxPerType, availablePerType).allSatisfy { $0 >= $1 }

	let result = totalAvailable <= totalCapacity && allWithinLimit

	print(result ? "SI" : "NO")
}
