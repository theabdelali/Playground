//: [Previous](@previous)

import Foundation

public func solution(_ A : [String]) -> Int {
	let counts: [String: Int] = A.reduce(into: [:]) { counts, word in
		counts[word, default: 0] += 1
	}
	return counts.values.max() ?? 0
}

solution(["FOO", "FOO", "BAR", "FOOBAR"])


public func solution(_ N : Int) -> Int {
	// write your code in Swift 4.2.1 (Linux)
	var allPosibilities = [Int]()
	let nStr = String(abs(N))

	for i in 0...nStr.count {
		var copy = nStr
		copy.insert("5", at: copy.index(copy.startIndex, offsetBy: i))
		allPosibilities.append(Int(copy)!)
	}

	return N < 0
		? allPosibilities.min()! * -1
		: allPosibilities.max()!
}

solution(-999)


public func solution(_ A : [Int]) -> Int {
	// write your code in Swift 4.2.1 (Linux)
	var swapCounter = 0
	var i = 0
	var copy = A
	var sum = 0

	while i < A.count {
		let tmp = copy[i]

		if sum + tmp <= 0 {
			let item = copy.remove(at: i)
			copy.append(item)
			swapCounter += 1
		} else {
			i += 1
			sum += tmp
		}
	}

	return swapCounter
}

solution([10, -6, -2, -3, 2, 6])
