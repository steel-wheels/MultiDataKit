/*
 * @file MIErrorCode.swift
 * @description Define MIErrorCode type
 * @par Copyright
 *   Copyright (C) 2026 Steel Wheels Project
 */

import Foundation
import Darwin

public enum MIErrorCode {
        case unknownError
        case allocationError
        case fileError
        case invalidParameter
        case processError
        case noTTY

        public var code: Int32 {
                let result: Int32
                switch self {
                case .unknownError:             result = -1
                case .allocationError:          result = EFAULT
                case .fileError:                result = EBADF
                case .invalidParameter:         result = EINVAL
                case .processError:             result = ESRCH
                case .noTTY:                    result = ENOTTY
                }
                return result
        }

        public var description: String { get {
                let result: String
                switch self {
                case .unknownError:             result = "unknown error"
                case .allocationError:          result = "allocation failure"
                case .fileError:                result = "bad file"
                case .invalidParameter:         result = "invalid param"
                case .processError:             result = "no such process"
                case .noTTY:                    result = "no TTY"
                }
                return result
        }}

        public static func encode(_ val: Int32) -> MIErrorCode? {
                let result: MIErrorCode?
                switch val {
                case 0:         result = nil
                case EFAULT:    result = .allocationError
                case EBADF:     result = .fileError
                case EINVAL:    result = .invalidParameter
                case ENOTTY:    result = .noTTY
                case ESRCH:     result = .processError
                default:        result = .unknownError
                }
                return result
        }
}

