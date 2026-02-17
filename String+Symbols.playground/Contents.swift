import UIKit
import Foundation

var termsOfUse = "I agree with the #Terms of Use of the CHANEL Fashion Community app."



struct Symbol {
  enum Kind { case mention, hashtag }

  let kind: Kind
  var string: String
}

extension Symbol {
  static func mention(_ string: String) -> Symbol {
    return Symbol(kind: .mention, string: string)
  }

  static func hashtag(_ string: String) -> Symbol {
    return Symbol(kind: .hashtag, string: string)
  }
}


extension String {
  func tokenize(using handlers: [Character : (String) -> Void]) {
    // We no longer have to maintain an array of symbols,
    // but we do need to keep track of both any currently
    // parsed symbol, as well as which handler its for.
    var parsingData: (symbol: String, handler: (String) -> Void)?

    func parse(_ character: Character) {
      if var data = parsingData {
        print(character)
        guard character.isLetter else {
          if !data.symbol.isEmpty {
            data.handler(data.symbol)
          }

          parsingData = nil
          return parse(character)
        }

        data.symbol.append(character)
        parsingData = data
      } else {
        // If we have a handler for a given character,
        // then we’ll parse it.
        guard let handler = handlers[character] else {
          return
        }

        parsingData = ("", handler)
      }
    }

    forEach(parse)

    if let lastData = parsingData, !lastData.symbol.isEmpty {
      lastData.handler(lastData.symbol)
    }
  }
}


extension String {
  var symbols: [Symbol] {
    var symbols = [Symbol]()

    tokenize(using: [
      "@": { symbols.append(.mention($0)) },
      "#": { symbols.append(.hashtag($0)) }
    ])

    return symbols
  }
}

print(termsOfUse.symbols)
