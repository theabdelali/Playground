//: [Previous](@previous)

import Foundation

func productExceptSelf(_ nums: [Int]) -> [Int] {

	var result: [Int] = [Int](repeating: 1, count: nums.count)

	for i in nums.indices.dropFirst() {
		result[i] = result[i - 1] * nums[i - 1]
	}

	var tmp = nums[nums.count - 1]
	for i in nums.indices.dropLast().reversed() {
		result[i] *= tmp
		tmp *= nums[i]
	}

	return result
}

productExceptSelf([1, 2, 3, 4])
