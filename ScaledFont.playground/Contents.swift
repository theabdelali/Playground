import UIKit

/// A utility type to help you use custom fonts with
/// dynamic type.
///
/// To use this type you must supply the name of a style
/// dictionary for the font when creating the `ScaledFont`.
/// The style dictionary should be stored as a property list
/// file in the main bundle.
///
/// The style dictionary contains an entry for each text
/// style. The available text styles are:
///
/// - `largeTitle`, `title`, `title2`, `title3`
/// -  `headline`, `subheadline`, `body`, `callout`
/// -  `footnote`, `caption`, `caption2`
///
/// The value of each entry is a dictionary with two keys:
///
/// + `fontName`: A `String` which is the font name.
/// + `fontSize`: A number which is the point size to use
///             at the `.large` (base) content size.
///
/// For example to use a 17 pt Noteworthy-Bold font
/// for the `.headline` style at the `.large` content size:
///
///     <dict>
///         <key>headline</key>
///         <dict>
///             <key>fontName</key>
///             <string>Noteworthy-Bold</string>
///             <key>fontSize</key>
///             <integer>17</integer>
///         </dict>
///     </dict>
///
/// You do not need to include an entry for every text style
/// but if you try to use a text style that is not included
/// in the dictionary it will fallback to the system preferred
/// font.
///
/// ## Using With UIKit
///
/// For `UIKit`, apply the scaled font to text labels, text fields or text
/// views:
///
/// ```swift
/// let scaledFont = ScaledFont(fontName: "Noteworthy")
/// label.font = scaledFont.font(forTextStyle: .headline)
/// label.adjustsFontForContentSizeCategory = true
/// ```
///
/// Remember to set the `adjustsFontFotContentSizeCategory` property
/// to have the font size adjust automatically when the user changes
/// their preferred content size.
///
/// ## Using With SwiftUI
///
/// For SwiftUI, add the scaled font to the environment of a view:
///
/// ```swift
/// ContentView()
/// .environment(\.scaledFont, scaledFont)
/// ```
///
/// Then apply the scaled font view modifier to any view containing
/// text in the view hierarchy:
///
/// ```swift
/// Text("Headline")
/// .scaledFont(.headline)
/// ```
///
@available(iOS 11.0, tvOS 11.0, watchOS 4.0, *)
public struct ScaledFont {
    internal enum StyleKey: String, Decodable {
        case largeTitle, title, title2, title3
        case headline, subheadline, body, callout
        case footnote, caption, caption2
    }

    internal struct FontDescription: Decodable {
        let fontSize: CGFloat
        let fontName: String
    }

    internal typealias StyleDictionary = [StyleKey.RawValue: FontDescription]
    internal var styleDictionary: StyleDictionary?

    /// Create a `ScaledFont`
    ///
    /// - Parameter fontName: Name of a plist file (without the extension)
    ///   that contains the style dictionary used to scale fonts for each
    ///   text style.
    /// - Parameter bundle: The `Bundle` that contains the style dictionary.
    ///   Default is the main bundle.
    public init(fontName: String, bundle: Bundle = .main) {
        if let url = bundle.url(forResource: fontName, withExtension: "plist"),
           let data = try? Data(contentsOf: url)
        {
            let decoder = PropertyListDecoder()
            styleDictionary = try? decoder.decode(StyleDictionary.self, from: data)
        }
    }

    /// Get the scaled font for the given text style using the
    /// style dictionary supplied at initialization.
    ///
    /// - Parameter textStyle: The `UIFont.TextStyle` for the
    ///   font.
    /// - Returns: A `UIFont` of the custom font that has been
    ///   scaled for the users currently selected preferred
    ///   text size.
    ///
    /// - Note: If the style dictionary does not have
    ///   a font for this text style the default preferred
    ///   font is returned.
    public func font(forTextStyle textStyle: UIFont.TextStyle) -> UIFont {
        guard let styleKey = StyleKey(textStyle),
              let fontDescription = styleDictionary?[styleKey.rawValue],
              let font = UIFont(name: fontDescription.fontName, size: fontDescription.fontSize)
        else {
            return UIFont.preferredFont(forTextStyle: textStyle)
        }

        let fontMetrics = UIFontMetrics(forTextStyle: textStyle)
        return fontMetrics.scaledFont(for: font)
    }
}

@available(iOS 11.0, tvOS 11.0, watchOS 4.0, *)
extension ScaledFont.StyleKey {
    internal init?(_ textStyle: UIFont.TextStyle) {
        switch textStyle {
        case .largeTitle: self = .largeTitle
        case .title1: self = .title
        case .title2: self = .title2
        case .title3: self = .title3
        case .headline: self = .headline
        case .subheadline: self = .subheadline
        case .body: self = .body
        case .callout: self = .callout
        case .footnote: self = .footnote
        case .caption1: self = .caption
        case .caption2: self = .caption2
        default: return nil
        }
    }
}

import XCTest

final class ScaledFontTests: XCTestCase {
    func testStyleDictionary() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        XCTAssertNotNil(scaledFont.styleDictionary)
    }

    func testLargeTitleStyle() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .largeTitle)
        XCTAssertEqual(title.fontName, "Noteworthy-Light")
        XCTAssertEqual(title.pointSize, 34)
    }

    func testTitle1Style() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .title1)
        XCTAssertEqual(title.fontName, "Noteworthy-Light")
        XCTAssertEqual(title.pointSize, 28)
    }

    func testTitle2Style() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .title2)
        XCTAssertEqual(title.fontName, "Noteworthy-Light")
        XCTAssertEqual(title.pointSize, 22)
    }

    func testTitle3Style() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .title3)
        XCTAssertEqual(title.fontName, "Noteworthy-Light")
        XCTAssertEqual(title.pointSize, 20)
    }

    func testHeadlineStyle() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .headline)
        XCTAssertEqual(title.fontName, "Noteworthy-Bold")
        XCTAssertEqual(title.pointSize, 17)
    }

    func testSubheadlineStyle() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .subheadline)
        XCTAssertEqual(title.fontName, "Noteworthy-Light")
        XCTAssertEqual(title.pointSize, 15)
    }

    func testBodyStyle() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .body)
        XCTAssertEqual(title.fontName, "Noteworthy-Light")
        XCTAssertEqual(title.pointSize, 17)
    }

    func testCalloutStyle() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .callout)
        XCTAssertEqual(title.fontName, "Noteworthy-Light")
        XCTAssertEqual(title.pointSize, 16)
    }

    func testFootnoteStyle() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .footnote)
        XCTAssertEqual(title.fontName, "Noteworthy-Light")
        XCTAssertEqual(title.pointSize, 13)
    }

    func testCaption1Style() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .caption1)
        XCTAssertEqual(title.fontName, "Noteworthy-Light")
        XCTAssertEqual(title.pointSize, 12)
    }

    func testCaption2Style() {
        let fontName = "Noteworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .caption2)
        XCTAssertEqual(title.fontName, "Noteworthy-Light")
        XCTAssertEqual(title.pointSize, 11)
    }

    func testFallbackWhenHeadlineStyleMissing() {
        let fontName = "Notworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .headline)
        XCTAssertEqual(title.familyName, ".AppleSystemUIFont")
    }

    func testTitleStyleWhenHeadlineStyleMissing() {
        let fontName = "Notworthy"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .title1)
        XCTAssertEqual(title.fontName, "Noteworthy-Light")
        XCTAssertEqual(title.pointSize, 28)
    }

    func testFallbackWhenDictionaryInvalid() {
        let fontName = "InvalidBodyStyle"
        let scaledFont = ScaledFont(fontName: fontName, bundle: .module)
        let title = scaledFont.font(forTextStyle: .title1)
        XCTAssertEqual(title.familyName, ".AppleSystemUIFont")
    }
}
