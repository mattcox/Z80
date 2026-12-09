//
//  ProgramTests.swift
//  Z80DisassemblyTests
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import Pack
import Testing
@testable import Z80Disassembly

@Suite("Program disassembly")
struct ProgramTests {
	@Test("Disassembler returns full output for valid bytes")
	func disassemblerReturnsFullOutputForValidBytes() throws {
		let program = Program(data: Data([0x00, 0x00]))
		let output = try program.disassembled

		#expect(output == "NOP\nNOP")
	}

	@Test("Disassembler throws on truncated instruction")
	func disassemblerThrowsOnTruncatedInstruction() throws {
		let program = Program(data: Data([0x01, 0x34]))
		var receivedUnexpectedEndOfProgram = false

		do {
			_ = try program.disassembled
			Issue.record("Expected disassembler to throw")
		}
		catch let error as ProgramError {
			switch error {
				case .unexpectedEndOfProgram:
					receivedUnexpectedEndOfProgram = true
				default:
					Issue.record("Expected unexpectedEndOfProgram, got \(error)")
			}
		}
		catch {
			Issue.record("Unexpected error: \(error)")
		}

		#expect(receivedUnexpectedEndOfProgram)
	}

	@Test("Disassembler throws invalidOpcode for unknown ED-prefixed opcode")
	func disassemblerThrowsInvalidOpcodeForUnknownEDPrefixedOpcode() throws {
		let program = Program(data: Data([0xED, 0x00]))
		var receivedInvalidOpcode = false

		do {
			_ = try program.disassembled
			Issue.record("Expected disassembler to throw")
		}
		catch let error as ProgramError {
			switch error {
				case .invalidOpcode(let byte, let offset):
					receivedInvalidOpcode = true
					#expect(byte == 0x00)
					#expect(offset == 0)
				default:
					Issue.record("Expected invalidOpcode, got \(error)")
			}
		}
		catch {
			Issue.record("Unexpected error: \(error)")
		}

		#expect(receivedInvalidOpcode)
	}

	@Test("Operands are written as upper-case hex with an h suffix, after any prefix bytes")
	func operandsAreWrittenAsHex() throws {
		let program = Program(data: Data([
			0x3E, 0x0A,             // LD A,0Ah
			0x21, 0x34, 0x12,       // LD HL,1234h
			0x18, 0xFE,             // JR -2
			0xDD, 0x34, 0x80,       // INC (IX-128)
			0xFD, 0xCB, 0x05, 0x46, // BIT 0,(IY+5)
		]))

		let output = try program.disassembled
		#expect(output == """
			LD A,0Ah
			LD HL,1234h
			JR FEh
			DD INC (IX+80h)
			FD CB BIT 0,(IY+05h)
			""")
	}

	@Test("Disassembles a slice that doesn't start at index zero")
	func disassemblesSlice() throws {
		let bytes = Data([0xFF, 0x00, 0x3E, 0x01])
		let program = Program(data: bytes[1...])

		let output = try program.disassembled
		#expect(output == "NOP\nLD A,01h")
	}

	@Test("Hex keeps at least two digits and shows signed values at their own width")
	func hexFormatting() {
		#expect(hex(UInt8(0x05)) == "05h")
		#expect(hex(UInt8(0xAB)) == "ABh")
		#expect(hex(UInt16(0x0005)) == "05h")
		#expect(hex(UInt16(0xBEEF)) == "BEEFh")
		#expect(hex(Int8(-1)) == "FFh")
		#expect(hex(Int8(5)) == "05h")
	}

	@Test("Opcode bytes, size and Pack round trip match the decoded instruction")
	func bytesAndPackRoundTrip() throws {
		let encodings: [[UInt8]] = [
			[0x00],
			[0x01, 0x34, 0x12],
			[0xCB, 0x7E],
			[0xED, 0xB0],
			[0xDD, 0x36, 0xFE, 0x42],
			[0xFD, 0xCB, 0x05, 0x86],
		]

		for encoding in encodings {
			let padded = encoding + Array(repeating: 0, count: 4 - encoding.count)
			var offset = 0
			let opcode = Opcode(
				from: OpcodeWindow(padded[0], padded[1], padded[2], padded[3]),
				offset: &offset
			)

			#expect(opcode.bytes == encoding)
			#expect(opcode.size == encoding.count)
			#expect(offset == encoding.count)

			let packer = BinaryPack()
			var packerReference: Packer = packer
			try opcode.pack(to: &packerReference)
			let packed = try packer.data
			#expect([UInt8](packed) == encoding)

			var unpacker: Unpacker = BinaryPack(from: packed)
			let unpacked = try Opcode(from: &unpacker)
			#expect(unpacked.bytes == encoding)
		}
	}
}
