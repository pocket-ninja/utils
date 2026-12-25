//
//  Copyright © 2020 sroik. All rights reserved.
//

import Testing
import SnapshotTesting
import UIKit
@testable import PocketUtils

@MainActor
@Suite(.snapshots(record: .missing, diffTool: .ksdiff))
struct UIColorExtensionsTests {
    
    let imageView = UIImageView(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
    
    init() {
        imageView.contentMode = .center
        imageView.backgroundColor = .white
    }
    
    @Test func testImage() {
        let image = UIColor.white.image
        #expect(image.size == CGSize(width: 1, height: 1))
    }

    @Test func testIsEqual() {
        #expect(UIColor.black.isEqual(to: UIColor(white: 0, alpha: 1)))
        #expect(!UIColor.black.isEqual(to: nil))

        let c1 = UIColor(white: 0, alpha: 1)
        let c2 = UIColor(white: 0.1, alpha: 1)
        #expect(!c1.isEqual(to: c2))
        #expect(c1.isEqual(to: c2, withThreshold: 0.2))
    }

    @Test func testInitWithInvalidHex() {
        #expect(UIColor(hex: "") == nil)
        #expect(UIColor(hex: "#") == nil)
        #expect(UIColor(hex: "#wrong_format") == nil)
        #expect(UIColor(hex: "#FFFFFFFFF") == nil)
        #expect(UIColor(hex: "#0000") == nil)
        #expect(UIColor(hex: "#FFF") == nil)
        #expect(UIColor(hex: "ZZZZZZ") == nil)
        #expect(UIColor(hex: "#FF00GG") == nil)
        #expect(UIColor(hex: "0x1234") == nil)
        #expect(UIColor(hex: "+FFFFFF") == nil)
        #expect(UIColor(hex: "-FFFFFF") == nil)
        #expect(UIColor(hex: "1234567G") == nil)
    }
    
    @Test func testInitWithHex6() {
        #expect(UIColor(hex: "#FFFFFF")!.isEqual(to: .white))
        #expect(UIColor(hex: "000000")!.isEqual(to: .black))
        #expect(UIColor(hex: "#FF0000")!.isEqual(to: .red))
        #expect(UIColor(hex: "00ff00")!.isEqual(to: .green))
        #expect(UIColor(hex: "  #0000Ff \n")!.isEqual(to: .blue))
        #expect(UIColor(hex: "#123456")!.isEqual(to: UIColor(red: 0x12 / 255.0, green: 0x34 / 255.0, blue: 0x56 / 255.0, alpha: 1)))
    }

    @Test func testInitWithHex8() {
        let color = UIColor(red: 0, green: 0, blue: 0, alpha: 26/255)
        #expect(UIColor(hex: "#0000001A")!.isEqual(to: color))
        #expect(UIColor(hex: "12345678")!.isEqual(to: UIColor(red: 0x12 / 255.0, green: 0x34 / 255.0, blue: 0x56 / 255.0, alpha: 0x78 / 255.0)))
        #expect(UIColor(hex: "#abcdef00")!.isEqual(to: UIColor(red: 0xAB / 255.0, green: 0xCD / 255.0, blue: 0xEF / 255.0, alpha: 0)))
        #expect(UIColor(hex: "#123456FF")!.isEqual(to: UIColor(hex: "#123456")))
    }

    @Test func testIsLight() {
        #expect(UIColor.white.isLight)
        #expect(UIColor.lightGray.isLight)
        #expect(!UIColor.black.isLight)
        #expect(!UIColor.darkGray.isLight)
    }

    @Test func testInitWithRGBAString() {
        #expect(UIColor(string: "") == nil)
        #expect(UIColor(string: "0.5 0.5 0.5 shit") == nil)
        #expect(UIColor(string: "0 0 0")!.isEqual(to: .black))
        #expect(UIColor(string: "1 1 1 1")!.isEqual(to: .white))
        #expect(UIColor(string: "1 - 1 - 1", separator: "-")!.isEqual(to: .white))
        #expect(UIColor(string: "0.1 0.2 0.3 0.4")!.isEqual(to: UIColor(red: 0.1, green: 0.2, blue: 0.3, alpha: 0.4)))
    }

    @Test func testHex6StringWithoutAlpha() {
        #expect(UIColor.black.hex == "000000")
        #expect(UIColor.white.hex == "FFFFFF")
        #expect(UIColor.red.hex == "FF0000")
        #expect(UIColor.green.hex == "00FF00")
        #expect(UIColor.blue.hex == "0000FF")
    }
    
    @Test func testHex8StringWithAlpha() {
        #expect(UIColor.black.withAlphaComponent(26/255).hex == "0000001A")
        #expect(UIColor.white.withAlphaComponent(26/255).hex == "FFFFFF1A")
    }

    @Test func testHexClampingAndRounding() {
        let outOfRange = UIColor(red: 1.5, green: -0.5, blue: 0.5, alpha: 1.2)
        #expect(outOfRange.hex == "FF0080")

        let negativeAlpha = UIColor(red: 0.5, green: 0.5, blue: 0.5, alpha: -0.2)
        #expect(negativeAlpha.hex == "80808000")

        for value in 0...255 {
            let component = CGFloat(value) / 255.0
            let expectedByte = String(format: "%02X", value)
            let color = UIColor(red: component, green: component, blue: component, alpha: 1)
            #expect(color.hex == "\(expectedByte)\(expectedByte)\(expectedByte)")

            if value < 255 {
                let alphaColor = UIColor(red: 0, green: 0, blue: 0, alpha: component)
                #expect(alphaColor.hex == "000000\(expectedByte)")
            }
        }
    }

    @Test func testHexRoundTrip() {
        let cases: [(input: String, expected: String)] = [
            ("#000000", "000000"),
            ("#FFFFFF", "FFFFFF"),
            ("#FF0000", "FF0000"),
            ("#00FF00", "00FF00"),
            ("#0000FF", "0000FF"),
            ("123456", "123456"),
            ("#abcdef", "ABCDEF"),
            ("  #0a1B2c  ", "0A1B2C"),
            ("#12345600", "12345600"),
            ("#12345678", "12345678"),
            ("#123456FE", "123456FE"),
            ("#123456FF", "123456"),
        ]

        for (input, expected) in cases {
            let color = UIColor(hex: input)
            #expect(color != nil)
            #expect(color?.hex == expected)
            if let color {
                #expect(UIColor(hex: color.hex)?.isEqual(to: color) == true)
            }
        }
    }

    @Test func testBitmapPixel() {
        let color = UIColor(red: 0x12 / 255.0, green: 0x34 / 255.0, blue: 0x56 / 255.0, alpha: 0x78 / 255.0)
        let pixel = color.bitmapPixel
        #expect(pixel == BitmapPixel(a: 0x78, r: 0x12, g: 0x34, b: 0x56))
        #expect(UIColor(pixel: pixel).isEqual(to: color))

        let outOfRange = UIColor(red: 1.5, green: -0.5, blue: 0.5, alpha: 2.0)
        #expect(outOfRange.bitmapPixel == BitmapPixel(a: 255, r: 255, g: 0, b: 128))

        for value in 0...255 {
            let byte = UInt8(value)
            let original = BitmapPixel(a: byte, r: byte, g: byte, b: byte)
            #expect(UIColor(pixel: original).bitmapPixel == original)
        }
    }

    @Test func testRGBAString() {
        let colors: [UIColor] = [.white, .red, .blue, .yellow]
        for c in colors {
            #expect(UIColor(string: c.rgbaString)?.isEqual(to: c) == true)
        }
    }

    @Test func testHSBATuple() {
        let color = UIColor(red: 1, green: 0, blue: 0, alpha: 0.7)
        let expected: UIColor.HSBATuple = (0, 1, 1, 0.7)
        #expect(color.hsba == expected)
    }

    @Test func testMix() {
        let c1 = UIColor(red: 1, green: 0.5, blue: 0, alpha: 1)
        let c2 = UIColor(red: 0, green: 0.5, blue: 1, alpha: 1)
        #expect(c1.mixed(with: c2, proportion: 0) == c2)
        #expect(c1.mixed(with: c2, proportion: 1) == c1)
        #expect(c1.mixed(with: c2, proportion: 0.5) == UIColor(red: 0.5, green: 0.5, blue: 0.5, alpha: 1))

        #expect(c1.lightened(intensity: 0.6) == UIColor(red: 1, green: 0.7, blue: 0.4, alpha: 1))
        #expect(c1.darkened(intensity: 0.5) == UIColor(red: 0.5, green: 0.25, blue: 0, alpha: 1))
    }
    
    @Test func testImageWithRoundedCorners() {
        imageView.image = UIColor.red.image(size: CGSize(width: 50, height: 50), cornerRadius: 20)
        assertSnapshot(of: imageView, as: .image)
    }
}
