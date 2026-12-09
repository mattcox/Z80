//
//  Opcode.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 25/07/2024.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation

/// A opcode describing an instruction that can be performed by the Z80 CPU.
///
public struct Opcode {
/// A list of arguments that configure how the opcode is executed.
///
	public let arguments: [Argument]
	
/// The byte structure used by the opcode when serialising and
/// deserialising from memory.
///
	public let bytes: [Byte]

/// The number of cycles required to execute this instruction.
///
/// - Note: This is a string, as the number of cycles may vary depending
/// on conditions of the operation such as arguments or system state.
///
	public let cycles: String
	
/// How the CPU flags are modified when this instruction is performed.
///
	public let flags: [String: String]
	
/// Documentation describing how the opcode works, and what operation it
/// performs.
///
	public let help: Help
	
/// The base instruction performed by this opcode.
///
/// For example the opcode "ADD HL,DE" performs an `ADD` operation.
///
	public let instruction: String

/// The components of the mnemonic.
///
/// The mnemonic is split into components to allow for easier manipulation,
/// for example the opcode "ADD HL,DE" may be represented by "ADD", and
/// "HL, DE".
///
	public let mnemonicComponents: [Component]

/// The byte describing the opcode.
///
/// More bytes may be required for this opcode if it contains arguments, but
/// this is the base byte describing the opcode in its category.
///
	public let opcode: UInt8

/// The type of opcode.
///
/// Most opcodes are instructions, but in some cases extensions there may
/// be extensions to the instruction set.
///
	public let type: Opcode.Class

/// Indicates if the opcode is part of the official Z80 specification.
///
/// Some instructions are undocumented, but do exist in the physical
/// hardware.
///
	public let unofficial: Bool
}

extension Opcode {
/// An "unknown" opcode.
///
/// This is useful when building swift source code, and unknown opcodes need
/// to be handled. For example, when reading an unsupported byte combination
/// that doesn't map to a _real_ opcode.
///
/// - Parameters:
///   - includeDisplacement: Some opcodes have a displacement byte that
///   appears before the opcode. If this is true, the unknown opcode will
///   include an argument for storing displacement.
///
/// - Returns: The unknown opcode.
///
	static func unknown(includeDisplacement: Bool = false) -> Opcode {
		var arguments: [Argument] = []
		if includeDisplacement {
			arguments.append(
				Argument(
					id: UUID(),
					name: "displacement",
					help: Help("The offset to apply to the register specifying a memory location."),
					token: "d"
				)
			)
		}
		
		arguments.append(
			Argument(
				id: UUID(),
				name: "byte",
				help: Help("The unknown byte."),
				token: "n"
			)
		)
			
		return Opcode(
			arguments: arguments,
			bytes: arguments.map { .argument($0) },
			cycles: "4",
			flags: [:],
			help: Help(
				"An unknown instruction.",
				discussion: """
				This is mostly used when deserialising instructions from memory. The data for the instruction is maintained, even though the instruction itself does not map to a known operation.
				
				Unsupported instructions are treated as a `NOP` instruction.
				"""
			),
			instruction: "NOP",
			mnemonicComponents: [.string("unknown")],
			opcode: 0,
			type: .unknown,
			unofficial: true
		)
	}
}

extension Opcode {
/// The mnemonic for the opcode.
///
	public var mnemonic: String {
		mnemonicComponents
			.map {
				switch $0 {
					case .instruction(let instruction):
						instruction
					case .string(let value):
						value
					case .argument(let argument):
						argument.token
				}
			}
			.joined()
	}
	
/// Builds a custom mnemonic, replacing arguments with a value computed by
/// the provided closure.
///
/// This can be useful when disassembling opcodes into disassembly, and
/// known values should be written into the disassembly.
///
/// - Parameters:
///   - replace: A closure that will be called to convert an argument into
///   another string that will be inserted into the mnemnonic.
///
/// - Returns: The mnemonic with the replaced arguments.
///
	public func mnemonic(replacingArgumentWith replace: (Argument) -> String) -> String {
		mnemonicComponents
			.map {
				switch $0 {
					case .instruction(let instruction):
						instruction
					case .string(let value):
						value
					case .argument(let argument):
						replace(argument)
				}
			}
			.joined()
	}
	
/// The mnemonic with unsupported characters replaced with safe characters.
///
/// This is useful when converting the mnemonic into swift code, as certain
/// characters in the opcode mnemonic are illegal characters in swift.
///
	internal var safeMnemonic: String {
		mnemonic
			.replacingOccurrences(of: " ", with: "_")
			.replacingOccurrences(of: ")", with: "")
			.replacingOccurrences(of: "(", with: "$")
			.replacingOccurrences(of: ",", with: "_")
			.replacingOccurrences(of: "+", with: "_")
			.replacingOccurrences(of: "’", with: "₁")
	}
}

extension Opcode {
/// The type of the opcode.
///
	public enum Class: Codable, Equatable, Sendable {
/// An extension providing additional instructions.
///
/// - Parameters:
///   - value: The name of the extension.
///
		case `extension`(_ value: String)
		
/// An instruction that performs an operation.
///
		case instruction
		
/// An unknown or unsupported instruction.
///
		case unknown
		
		private enum CodingKeys: CodingKey {
			case name
			case value
		}
		
		public init(from decoder: Decoder) throws {
			let container = try decoder.container(keyedBy: CodingKeys.self)
			switch try container.decode(String.self, forKey: .name) {
				case "extension":
					self = .extension(try container.decode(String.self, forKey: .value))
				case "instruction":
					self = .instruction
				case "unknown":
					self = .unknown
				default:
					throw OpcodeError.decodingFailed()
			}
		}
		
		public func encode(to encoder: Encoder) throws {
			var container = encoder.container(keyedBy: CodingKeys.self)
			switch self {
				case .extension(let value):
					try container.encode("extension", forKey: .name)
					try container.encode(value, forKey: .value)
				case .instruction:
					try container.encode("instruction", forKey: .name)
				case .unknown:
					try container.encode("unknown", forKey: .name)
			}
		}
	}
}

extension Opcode: Codable {
	private enum CodingKeys: CodingKey {
		case arguments
		case bytes
		case cycles
		case flags
		case help
		case instruction
		case mnemonic
		case opcode
		case type
		case unofficial
	}
	
// One entry of the JSON `bytes` list: the opcode itself, or one of the
// instruction's arguments.
//
	private enum ByteContainer: Codable {
		case opcode
		case argument(_ index: Int)

		private enum CodingKeys: CodingKey {
			case type
			case value
		}
		
		init(from decoder: Decoder) throws {
			let container = try decoder.container(keyedBy: CodingKeys.self)
			switch try container.decode(String.self, forKey: .type) {
				case "opcode":
					self = .opcode
				case "argument":
					self = .argument(try container.decode(Int.self, forKey: .value))
				default:
					throw OpcodeError.decodingFailed()
			}
		}
		
		func encode(to encoder: Encoder) throws {
			var container = encoder.container(keyedBy: CodingKeys.self)
			switch self {
				case .opcode:
					try container.encode("opcode", forKey: .type)
				case .argument(let index):
					try container.encode("argument", forKey: .type)
					try container.encode(index, forKey: .value)
			}
		}
	}
	
// One entry of the JSON `mnemonic` list: the instruction's name, literal
// text, or one of its arguments.
//
	private enum ComponentContainer: Codable {
		case instruction(_ name: String)
		case string(_ value: String)
		case argument(_ index: Int)

		private enum CodingKeys: CodingKey {
			case type
			case value
		}
		
		init(from decoder: Decoder) throws {
			let container = try decoder.container(keyedBy: CodingKeys.self)
			switch try container.decode(String.self, forKey: .type) {
				case "instruction":
					self = .instruction(try container.decode(String.self, forKey: .value))
				case "string":
					self = .string(try container.decode(String.self, forKey: .value))
				case "argument":
					self = .argument(try container.decode(Int.self, forKey: .value))
				default:
					throw OpcodeError.decodingFailed()
			}
		}
		
		func encode(to encoder: Encoder) throws {
			var container = encoder.container(keyedBy: CodingKeys.self)
			switch self {
				case .instruction(let name):
					try container.encode("instruction", forKey: .type)
					try container.encode(name, forKey: .value)
				case .string(let value):
					try container.encode("string", forKey: .type)
					try container.encode(value, forKey: .value)
				case .argument(let argument):
					try container.encode("argument", forKey: .type)
					try container.encode(argument, forKey: .value)
			}
		}
	}

	public init(from decoder: Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)
		
		self.cycles = try container.decode(String.self, forKey: .cycles)
		self.flags = try container.decodeIfPresent([String : String].self, forKey: .flags) ?? [:]
		self.help = try container.decode(Help.self, forKey: .help)
		self.instruction = try container.decode(String.self, forKey: .instruction)
		self.opcode = try container.decode(UInt8.self, forKey: .opcode)
		self.type = try container.decode(Opcode.Class.self, forKey: .type)
		self.unofficial = try container.decode(Bool.self, forKey: .unofficial)
		
		let arguments = try container.decodeIfPresent([Argument].self, forKey: .arguments) ?? []
		self.arguments = arguments
		
		// Bytes are serialised in index form, and need mapping to decoded
		// arguments.
		//
		self.bytes = try container.decode([ByteContainer].self, forKey: .bytes).map {
			switch $0 {
				case .argument(let index):
					return .argument(arguments[index])
				case .opcode:
					return .opcode
			}
		}
		
		// The mnemonic is serialised in index form, and needs mapping to
		// decoded arguments.
		//
		self.mnemonicComponents = try container.decode([ComponentContainer].self, forKey: .mnemonic).map {
			switch $0 {
				case .argument(let index):
					return .argument(arguments[index])
				case .instruction(let name):
					return .instruction(name)
				case .string(let value):
					return .string(value)
			}
		}
	}
	
	public func encode(to encoder: Encoder) throws {
		var container = encoder.container(keyedBy: CodingKeys.self)
		if arguments.isEmpty == false {
			try container.encode(arguments, forKey: .arguments)
		}
		try container.encode(cycles, forKey: .cycles)
		try container.encode(flags, forKey: .flags)
		try container.encode(help, forKey: .help)
		try container.encode(instruction, forKey: .instruction)
		try container.encode(opcode, forKey: .opcode)
		try container.encode(type, forKey: .type)
		try container.encode(unofficial, forKey: .unofficial)
		
		// Bytes are serialised in index form, and need mapping from an argument
		// into an index.
		//
		let encodableBytes = try bytes.map {
			switch $0 {
				case .argument(let argument):
					guard let index = arguments.firstIndex(where: {
						$0.id == argument.id
					}) else {
						throw OpcodeError.encodingFailed()
					}
					return ByteContainer.argument(index)
				case .opcode:
					return ByteContainer.opcode
			}
		}
		
		try container.encode(encodableBytes, forKey: .bytes)
		
		// The mnemonic is serialised in index form, and needs mapping from
		// an argument into an index.
		//
		let encodableMnemonic = try mnemonicComponents.map {
			switch $0 {
				case .instruction(let instruction):
					return ComponentContainer.instruction(instruction)
				case .string(let value):
					return ComponentContainer.string(value)
				case .argument(let argument):
					guard let index = arguments.firstIndex(where: {
						$0.id == argument.id
					}) else {
						throw OpcodeError.encodingFailed()
					}
					return ComponentContainer.argument(index)
			}
		}
		
		try container.encode(encodableMnemonic, forKey: .mnemonic)
	}
}

extension Opcode: Sendable {
	
}
