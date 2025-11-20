while let input = readLine(), let num = Int(input), num != 0 {
	let nums = readLine()!.split(separator: " ").map({ Int($0)! })

	var numMap = [Int: Int]()

	for num in nums {
		numMap[num, default: 0] += 1
	}

	let mostFrequent = numMap.sorted(by: { $0.value > $1.value }).first!.key
	print(mostFrequent)
}
