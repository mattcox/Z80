//
//  Program.swift
//  Z80
//
//  Created by Matt Cox on 02/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
import Pack

/// A program that can be executed on the Z80 CPU.
///
public struct Program {
/// The program data.
///
	public let data: Data
	
/// Initialize the program from a data object.
///
	public init(data: Data) {
		self.data = data
	}
	
/// Initialize the program reading data from the provided URL.
///
/// - Parameters:
///   - contentsOf: The URL to read the program from.
///   - options: The reading options for reading the program from the URL.
///
	public init(contentsOf url: URL, options: Data.ReadingOptions = []) throws {
		self.data = try Data(contentsOf: url, options: options)
	}
}

extension Program: Disassembled {
	public var disassembled: String {
		get throws {
			var disassembled: [String] = []
			
			var unpacker: any Unpacker = BinaryPack(from: data)
			while true {
				do {
					let opcode = try Opcode(from: &unpacker)
					disassembled.append(try opcode.disassembled)
				}
			}
			
			return disassembled.joined(separator: "\n")
		}
	}
}
