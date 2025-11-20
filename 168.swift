while let input = readLine(), let num = Int(input), num != 0 {
	let pieces = Set(readLine()!.split(separator: " ").map({ Int($0)! }))

	var missing: Int?

	for i in 1...num {
		if !pieces.contains(i) {
			missing = i
			break
		}
	}

	print(missing!)
}
