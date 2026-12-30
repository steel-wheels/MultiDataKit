/*
 * @file MIArray.swift
 * @description Extend array class
 * @par Copyright
 *   Copyright (C) 2025 Steel Wheels Project
 */

import Foundation

extension Array
{
        public func chunked(by chunkSize: Int) -> [[Element]] {
                guard chunkSize > 0 else { return [] }
                return stride(from: 0, to: count, by: chunkSize).map {
                        Array(self[$0..<Swift.min($0 + chunkSize, count)])
                }
        }
}

