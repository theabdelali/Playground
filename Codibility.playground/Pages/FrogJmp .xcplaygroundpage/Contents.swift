//: [Previous](@previous)

import Foundation

public func solution(_ X : Int, _ Y : Int, _ D : Int) -> Int {

  let distance = abs(Y - X)
  var j = distance / D

  if distance % D > 0 {
    j += 1
  }

  return j
}

solution(10, 85, 30)
