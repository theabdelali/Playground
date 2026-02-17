//: [Previous](@previous)

import Foundation

public func solution(_ A : [Int]) -> Int {

  let sumOfA = A.reduce(0, +)

  let defaultSum = (2 + A.count) * (A.count + 1) / 2

  return defaultSum - sumOfA
}

solution([1, 2, 3, 5])
