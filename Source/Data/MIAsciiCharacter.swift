/*
 * @file MIAsciiCode.swift
 * @description Define MIAsciiCode character
 * @par Copyright
 *   Copyright (C) 2025 Steel Wheels Project
 */

import Foundation

public struct MIAsciiCharacter {
        public var code:                UInt8

        public static let       MinAsciiCode:   UInt8   = 0
        public static let       MaxAsciiCode:   UInt8   = 127

        public static let null:                UInt8 = 0
        public static let soh:                 UInt8 = 1
        public static let stx:                 UInt8 = 2
        public static let etx:                 UInt8 = 3
        public static let eot:                 UInt8 = 4
        public static let enq:                 UInt8 = 5
        public static let ack:                 UInt8 = 6
        public static let bel:                 UInt8 = 7
        public static let bs:                  UInt8 = 8
        public static let ht:                  UInt8 = 9
        public static let lf:                  UInt8 = 10
        public static let vt:                  UInt8 = 11
        public static let ff:                  UInt8 = 12
        public static let cr:                  UInt8 = 13
        public static let so:                  UInt8 = 14
        public static let si:                  UInt8 = 15
        public static let dle:                 UInt8 = 16
        public static let dc1:                 UInt8 = 17
        public static let dc2:                 UInt8 = 18
        public static let dc3:                 UInt8 = 19
        public static let dc4:                 UInt8 = 20
        public static let nak:                 UInt8 = 21
        public static let syn:                 UInt8 = 22
        public static let etb:                 UInt8 = 23
        public static let can:                 UInt8 = 24
        public static let em:                  UInt8 = 25
        public static let sub:                 UInt8 = 26
        public static let esc:                 UInt8 = 27
        public static let fs:                  UInt8 = 28
        public static let gs:                  UInt8 = 29
        public static let rs:                  UInt8 = 30
        public static let us:                  UInt8 = 31

        public static let space:               UInt8 = 32
        public static let exclamation:         UInt8 = 33
        public static let doubleQuote:         UInt8 = 34
        public static let hash:                UInt8 = 35
        public static let dollar:              UInt8 = 36
        public static let percent:             UInt8 = 37
        public static let ampersand:           UInt8 = 38
        public static let singleQuote:         UInt8 = 39
        public static let leftParenthesis:     UInt8 = 40
        public static let rightParenthesis:    UInt8 = 41
        public static let asterisk:            UInt8 = 42
        public static let plus:                UInt8 = 43
        public static let comma:               UInt8 = 44
        public static let minus:               UInt8 = 45
        public static let period:              UInt8 = 46
        public static let slash:               UInt8 = 47

        public static let digit0:              UInt8 = 48
        public static let digit1:              UInt8 = 49
        public static let digit2:              UInt8 = 50
        public static let digit3:              UInt8 = 51
        public static let digit4:              UInt8 = 52
        public static let digit5:              UInt8 = 53
        public static let digit6:              UInt8 = 54
        public static let digit7:              UInt8 = 55
        public static let digit8:              UInt8 = 56
        public static let digit9:              UInt8 = 57

        public static let colon:               UInt8 = 58
        public static let semicolon:           UInt8 = 59
        public static let lessThan:            UInt8 = 60
        public static let equal:               UInt8 = 61
        public static let greaterThan:         UInt8 = 62
        public static let question:            UInt8 = 63
        public static let atSign:              UInt8 = 64

        public static let upperA:              UInt8 = 65
        public static let upperB:              UInt8 = 66
        public static let upperC:              UInt8 = 67
        public static let upperD:              UInt8 = 68
        public static let upperE:              UInt8 = 69
        public static let upperF:              UInt8 = 70
        public static let upperG:              UInt8 = 71
        public static let upperH:              UInt8 = 72
        public static let upperI:              UInt8 = 73
        public static let upperJ:              UInt8 = 74
        public static let upperK:              UInt8 = 75
        public static let upperL:              UInt8 = 76
        public static let upperM:              UInt8 = 77
        public static let upperN:              UInt8 = 78
        public static let upperO:              UInt8 = 79
        public static let upperP:              UInt8 = 80
        public static let upperQ:              UInt8 = 81
        public static let upperR:              UInt8 = 82
        public static let upperS:              UInt8 = 83
        public static let upperT:              UInt8 = 84
        public static let upperU:              UInt8 = 85
        public static let upperV:              UInt8 = 86
        public static let upperW:              UInt8 = 87
        public static let upperX:              UInt8 = 88
        public static let upperY:              UInt8 = 89
        public static let upperZ:              UInt8 = 90

        public static let leftBracket:         UInt8 = 91
        public static let backslash:           UInt8 = 92
        public static let rightBracket:        UInt8 = 93
        public static let caret:               UInt8 = 94
        public static let underscore:          UInt8 = 95
        public static let backtick:            UInt8 = 96

        public static let lowerA:              UInt8 = 97
        public static let lowerB:              UInt8 = 98
        public static let lowerC:              UInt8 = 99
        public static let lowerD:              UInt8 = 100
        public static let lowerE:              UInt8 = 101
        public static let lowerF:              UInt8 = 102
        public static let lowerG:              UInt8 = 103
        public static let lowerH:              UInt8 = 104
        public static let lowerI:              UInt8 = 105
        public static let lowerJ:              UInt8 = 106
        public static let lowerK:              UInt8 = 107
        public static let lowerL:              UInt8 = 108
        public static let lowerM:              UInt8 = 109
        public static let lowerN:              UInt8 = 110
        public static let lowerO:              UInt8 = 111
        public static let lowerP:              UInt8 = 112
        public static let lowerQ:              UInt8 = 113
        public static let lowerR:              UInt8 = 114
        public static let lowerS:              UInt8 = 115
        public static let lowerT:              UInt8 = 116
        public static let lowerU:              UInt8 = 117
        public static let lowerV:              UInt8 = 118
        public static let lowerW:              UInt8 = 119
        public static let lowerX:              UInt8 = 120
        public static let lowerY:              UInt8 = 121
        public static let lowerZ:              UInt8 = 122

        public static let leftBrace:           UInt8 = 123
        public static let verticalBar:         UInt8 = 124
        public static let rightBrace:          UInt8 = 125
        public static let tilde:               UInt8 = 126

        public static let del:                 UInt8 = 127

        public init(code: UInt8) {
                self.code = code
        }

        public init(character c: Character) {
                self.code = MIAsciiCharacter.encode(character: c)
        }

        public var character: Character {
                get { return MIAsciiCharacter.decode(code: self.code) }
        }

        public static func encode(character c: Character) -> UInt8 {
                if let code = c.asciiValue {
                        return code
                } else {
                        return MIAsciiCharacter.question
                }
        }

        public static func decode(code: UInt8) -> Character {
                if let scalar = UnicodeScalar(Int(code)) {
                        return Character(scalar)
                } else {
                        return "?"
                }
        }
}

