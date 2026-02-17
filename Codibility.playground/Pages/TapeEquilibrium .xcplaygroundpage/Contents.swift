//: [Previous](@previous)

import Foundation

public func solution(_ A : [Int]) -> Int {
  let sum = A.reduce(0, +)

  var p = 0
  var minimalDiff = Int.max
  var lsum = 0
  var rsum = sum

  while p + 1 < A.count {
    lsum += A[p]
    rsum -= A[p]

    minimalDiff = min(minimalDiff, abs(rsum - lsum))
    p += 1
  }

  return minimalDiff
}

solution([3, 1, 2, 4, 3])
