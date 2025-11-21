while let input = readLine(), let num = Int(input), num != 0 {
	let heights = readLine()!.split(separator: " ").map({ Int($0)! })

	var peaks = 0

	for (i, height) in heights.enumerated() {
		let prev = heights[(i - 1 + num) % num]
		let next = heights[(i + 1) % num]

		if prev < height && height > next {
			peaks += 1
		}
	}

	print(peaks)
}
