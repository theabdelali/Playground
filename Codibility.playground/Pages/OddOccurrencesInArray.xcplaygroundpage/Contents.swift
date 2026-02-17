//: [Previous](@previous)

import Foundation

public func solution(_ A : [Int]) -> Int {
  var z = 0

  for i in A {
    z ^= i // XOR can detect overlapping
  }

  return z
}

solution([9, 3, 9, 3, 9, 7, 9])
