//: [Previous](@previous)

import Foundation

public func solution(_ A : inout [Int], _ K : Int) -> [Int] {
  var copy = A

  if A.count == 0 {
    return A
  }

  for _ in 0..<K {
    copy.insert(copy.removeLast(), at: 0)
  }

  return copy
}

var array = [3, 8, 9, 7, 6]
solution(&array, 3)
