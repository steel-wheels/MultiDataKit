/*
 * @file MICharacter.swift
 * @description Extend Character class
 * @par Copyright
 *   Copyright (C) 2024 Steel Wheels Project
 */

import Foundation

public extension Character
{
        static let singleQuotation: Character   = "`"
        static let quotation: Character         = "\""
        static let backslash: Character         = "\\"
        static let null: Character              = "\0"

        /* https://gist.github.com/ConnerWill/d4b6c776b509add763e17f9f113fd25b */
        static let ETX          = Character("\u{03}")
        static let EOT          = Character("\u{04}")
        static let BEL          = Character("\u{07}")
        static let BS           = Character(UnicodeScalar(0x08))
        static let HT           = Character(UnicodeScalar(0x09))        // horizontal tab
        static let LF           = Character(UnicodeScalar(0x0a))
        static let VT           = Character("\u{0b}")
        static let FF           = Character("\u{0c}")
        static let CR           = Character(UnicodeScalar(0xd))
        static let ESC          = Character("\u{1b}")
        static let DEL          = Character("\u{7f}")

        var isFirstIdentifier: Bool { get {
               return self.isLetter || (self == "_")
        }}

        var isMiddleIdentifier: Bool { get {
                return self.isLetter || (self == "_") || self.isNumber
        }}

        var isSpace: Bool { get {
                return (self == " ") || (self == "\t")
        }}

        var isNewline: Bool { get {
                let result: Bool
                switch self {
                case .LF, .CR:
                        result = true
                default:
                        switch self.asciiValue {
                        case 0xa, 0xd:  result = true
                        default:        result = false
                        }
                }
                return result
        }}

        /* reference: http://www.asciitable.com */
        static func asciiCodeName(code value: Int) -> String? {
                let result: String?
                if 0x20 <= value && value <= 0x7E {
                        /* Printable code */
                        if let uval = UnicodeScalar(value) {
                                result = "\(uval)"
                        } else {
                                result = nil
                        }
                } else if value == 0x7f {
                        result = "DEL"
                } else if 0x00 <= value && value <= 0x1f {
                        /* Control code */
                        switch value {
                        case 0x00:        result = "NUL"                // Null
                        case 0x01:        result = "SOH"                // Start of heading
                        case 0x02:        result = "STX"                // Start of text
                        case 0x03:        result = "ETX"                // End of text
                        case 0x04:        result = "EOT"                // End of transmission
                        case 0x05:        result = "ENQ"                // Enquiry
                        case 0x06:        result = "ACK"                // Acknowledge
                        case 0x07:        result = "BEL"                // Bell
                        case 0x08:        result = "BS"                // Backspace
                        case 0x09:        result = "TAB"                // Holizontal tab
                        case 0x0a:        result = "LF"                // Line feed
                        case 0x0b:        result = "VT"                // Vertical tab
                        case 0x0c:        result = "FF"                // Form feed
                        case 0x0d:        result = "CR"                // Carriage return
                        case 0x0e:        result = "SO"                // Shift out
                        case 0x0f:        result = "SI"                // Shift in
                        case 0x10:        result = "DLE"                // Data line escape
                        case 0x11:        result = "DC1"                // Device control 1
                        case 0x12:        result = "DC2"                // Device control 2
                        case 0x13:        result = "DC3"                // Device control 3
                        case 0x14:        result = "DC4"                // Device control 4
                        case 0x15:        result = "NAK"                // Negative acknowledge
                        case 0x16:        result = "SYN"                // Synchronous idle
                        case 0x17:        result = "ETB"                // End of trans block
                        case 0x18:        result = "CAN"                // Cancel
                        case 0x19:        result = "EM"                // End of medium
                        case 0x1a:        result = "SUB"                // Substitute
                        case 0x1b:        result = "ESC"                // Escape
                        case 0x1c:        result = "FS"                // File separator
                        case 0x1d:        result = "GS"                // Group separator
                        case 0x1e:        result = "RS"                // Record separator
                        case 0x1f:        result = "US"                // Unit separator
                        default:        result = nil
                        }
                } else {
                        result = nil
                }
                return result
        }
}

