//
//  Program.swift
//  Z80
//
//  Created by Matt Cox on 02/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation

/// Errors that can occur while parsing/disassembling a program.
public enum ProgramError: Error {
	case invalidOpcode(byte: UInt8, offset: Int)
	case unexpectedEndOfProgram(offset: Int, expectedByteCount: Int, remainingByteCount: Int)
	case invalidInstructionLength(offset: Int, length: Int)
}

extension ProgramError: Equatable {

}

extension ProgramError: Sendable {

}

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
///   - url: The URL to read the program from.
///   - options: The reading options for reading the program from the URL.
///
	public init(contentsOf url: URL, options: Data.ReadingOptions = []) throws {
		self.data = try Data(contentsOf: url, options: options)
	}
}

extension Program: Disassembled {
	public var disassembled: String {
		get throws {
			var output: [String] = []
			var offset = 0
			
			while offset < data.count {
				let instructionOffset = offset
				let remainingByteCount = data.count - instructionOffset
				let byteCount = min(4, remainingByteCount)
				
				var bytes = Array(data[instructionOffset..<(instructionOffset + byteCount)])
				if bytes.count < 4 {
					bytes.append(contentsOf: repeatElement(0, count: 4 - bytes.count))
				}
				
				var localOffset = 0
				let opcode = Opcode(from: Data(bytes), offset: &localOffset)
				if let byte = unknownByte(in: opcode) {
					throw ProgramError.invalidOpcode(byte: byte, offset: instructionOffset)
				}
				
				let size = opcode.size
				guard size > 0 else {
					throw ProgramError.invalidInstructionLength(offset: instructionOffset, length: size)
				}
				
				guard size <= remainingByteCount else {
					throw ProgramError.unexpectedEndOfProgram(
						offset: instructionOffset,
						expectedByteCount: size,
						remainingByteCount: remainingByteCount
					)
				}
				
				output.append(try opcode.disassembled)
				offset += size
			}
			
			return output.joined(separator: "\n")
		}
	}
}

private func unknownByte(in opcode: Opcode) -> UInt8? {
	switch opcode {
		case .unknown(let byte):
			return byte
		case .CB(let prefixed):
			return unknownByte(in: prefixed)
		case .DD(let prefixed):
			return unknownByte(in: prefixed)
		case .ED(let prefixed):
			return unknownByte(in: prefixed)
		case .FD(let prefixed):
			return unknownByte(in: prefixed)
		default:
			return nil
	}
}

private func unknownByte(in opcode: BitOpcode) -> UInt8? {
	if case .unknown(let byte) = opcode {
		return byte
	}
	return nil
}

private func unknownByte(in opcode: ExtendedOpcode) -> UInt8? {
	if case .unknown(let byte) = opcode {
		return byte
	}
	return nil
}

private func unknownByte(in opcode: IXOpcode) -> UInt8? {
	switch opcode {
		case .unknown:
			return nil
		case .CB(let prefixed):
			return unknownByte(in: prefixed)
		default:
			return nil
	}
}

private func unknownByte(in opcode: IYOpcode) -> UInt8? {
	switch opcode {
		case .unknown:
			return nil
		case .CB(let prefixed):
			return unknownByte(in: prefixed)
		default:
			return nil
	}
}

private func unknownByte(in opcode: IXBitOpcode) -> UInt8? {
	if case .unknown(displacement: _, byte: let byte) = opcode {
		return byte
	}
	return nil
}

private func unknownByte(in opcode: IYBitOpcode) -> UInt8? {
	if case .unknown(displacement: _, byte: let byte) = opcode {
		return byte
	}
	return nil
}
