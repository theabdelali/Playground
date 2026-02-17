////: [Previous](@previous)
//
import Foundation

func isValid(_ s: String) -> Bool {
	let rule = ["(",")","[","]","{","}"]
	var stack = [String]()

	for c in s {
		if rule.firstIndex(of: String(c))! % 2 == 0 {
			stack.append(String(c))
		} else if !stack.isEmpty {
			if rule.firstIndex(of: String(c))! - rule.firstIndex(of: stack.last!)! == 1 {
				stack.removeLast()
			} else {
				return false
			}
		} else {
			return false
		}
	}

	return stack.isEmpty
}

isValid("(){}")
