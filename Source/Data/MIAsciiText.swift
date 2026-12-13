/*
 * @file MIAsciiText.swift
 * @description Define MIAsciiText class
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

import Foundation

public struct MIAsciiCharacter
{
        public static let       MinAsciiCode:   UInt8   = 0
        public static let       MaxAsciiCode:   UInt8   = 127

        public static let       nullCode:       UInt8   = 0x00
        public static let       spaceCode:      UInt8   = 0x20
        public static let       questionCode:   UInt8   = 0x3f

        public var asciiCode: UInt8

        public init(character c: Character){
                self.asciiCode = MIAsciiCharacter.encode(c)
        }

        public init(asciiCode code: UInt8){
                self.asciiCode = code
        }

        public var character: Character { get {
                return MIAsciiCharacter.decode(code: asciiCode)
        }}

        public static func encode(_ c: Character) -> UInt8 {
                guard let code = c.asciiValue else {
                        return MIAsciiCharacter.questionCode
                }
                return code
        }

        public static func decode(code: UInt8) -> Character {
                if let scalar = UnicodeScalar(Int(code)) {
                        return Character(scalar)
                } else {
                        return "?"
                }
        }

        public static var space: MIAsciiCharacter { get {
                return MIAsciiCharacter(asciiCode: MIAsciiCharacter.spaceCode)
        }}
}

public class MIAsciiLine
{
        private var mLine:              Array<MIAsciiCharacter>

        public init(width value: Int){
                mLine = Array(repeating: MIAsciiCharacter.space, count: value)
        }

        public var width: Int { get { return mLine.count }}

        public func put(column col: Int, character c: MIAsciiCharacter) {
                mLine[col] = c
        }

        public func get(column col: Int) -> MIAsciiCharacter {
                return mLine[col]
        }

        public func resize(width newwidth: Int) {
                if newwidth > mLine.count {
                        let len   = newwidth - mLine.count
                        let space = MIAsciiCharacter.space
                        for _ in 0..<len {
                                mLine.append(space)
                        }
                } else if newwidth < mLine.count {
                        mLine.removeLast(mLine.count - newwidth)
                }
        }
}

public class MIAsciiText
{
        private var mLines:             Array<MIAsciiLine>

        public var width: Int { get {
                if mLines.count > 0 {
                        return mLines[0].width
                } else {
                        return 0
                }
        }}

        public var height: Int { get { return mLines.count }}

        public init(width: Int, height: Int) {
                mLines = []
                for _ in 0..<height {
                        mLines.append(MIAsciiLine(width: width))
                }
        }

        public func resize(width newwidth:Int, height newheight: Int) {
                if newheight > mLines.count {
                        resize(width: newwidth)
                        let delta = newheight - mLines.count // > 0
                        for _ in 0..<delta {
                                mLines.append(MIAsciiLine(width: newwidth))
                        }
                } else if newheight < mLines.count {
                        let delta = mLines.count - newheight // > 0
                        mLines.removeLast(delta)
                        resize(width: newwidth)
                } else { // newheight == mLines.count
                        resize(width: newwidth)
                }
        }

        private func resize(width newwidth:Int) {
                for line in mLines {
                        line.resize(width: newwidth)
                }
        }

        public func put(row: Int, column: Int, asciiCharacter c: MIAsciiCharacter) {
                mLines[row].put(column: column, character: c)
        }

        public func put(row: Int, column: Int, character c: Character) {
                mLines[row].put(column: column, character: MIAsciiCharacter(character: c))
        }

        public func get(row: Int, column: Int) -> MIAsciiCharacter {
                return mLines[row].get(column: column)
        }
}

