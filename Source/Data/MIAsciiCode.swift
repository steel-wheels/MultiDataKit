/*
 * @file MIAsciiCode.swift
 * @description Define MIAsciiCode
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

import Foundation

public class MIAsciiCode
{
        public static let       null            = 0x00
        public static let       space           = 0x40

        public static func from(character c: Character) -> Int? {
                guard let scalar = c.unicodeScalars.first, c.unicodeScalars.count == 1 else {
                        return nil
                }
                return Int(scalar.value)
        }

        public static func from(asciiCode code: Int) -> Character? {
                if let scalar = UnicodeScalar(code) {
                        return Character(scalar)
                } else {
                        return nil
                }
        }
}
