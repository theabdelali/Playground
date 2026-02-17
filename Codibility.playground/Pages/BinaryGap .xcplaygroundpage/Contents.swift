//: [Previous](@previous)

import Foundation

//public func solution(_ N : Int) -> Int {
//  var bitPositions: [Int] = [] // Positions of all `1` bits in `n`
//  let nInBinary = String(N, radix:2) //
//
//  for (index, char) in nInBinary.enumerated() where char == "1" {
//    bitPositions.append(index)
//  }
//
//  guard bitPositions.count >= 2 else { return 0 }
//
//  var longestGap: Int = 0
//  for i in 0...bitPositions.count - 2 {
//    let gap = bitPositions[i + 1] - bitPositions[i] - 1
//    longestGap = max(gap, longestGap)
//  }
//
//  return longestGap
//}
//
//solution(1041)


UInt8.max
