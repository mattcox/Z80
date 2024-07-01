//
//  ExtendedInstruction.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
import Pack

public enum ExtendedInstruction {
/// Input from port C into B.
///
/// **Mnemonic**: `IN B,(C)`
///
/// **Cycles**: ?
///
	case IN_B_$C

/// Output B to port C.
///
/// **Mnemonic**: `OUT (C),B`
///
/// **Cycles**: ?
///
	case OUT_$C_B

/// Subtract BC from HL with borrow.
///
/// **Mnemonic**: `SBC HL,BC`
///
/// **Cycles**: ?
///
	case SBC_HL_BC

/// Store BC in memory at address nn.
///
/// **Mnemonic**: `LD (nn),BC`
///
/// **Cycles**: ?
///
	case LD_$nn_BC(_ address: UInt16)

/// Negate A.
///
/// **Mnemonic**: `NEG`
///
/// **Cycles**: ?
///
	case NEG

/// Return from interrupt.
///
/// **Mnemonic**: `RETN`
///
/// **Cycles**: ?
///
	case RETN

/// Set interrupt mode 0.
///
/// **Mnemonic**: `IM 0`
///
/// **Cycles**: ?
///
	case IM_0

/// Load A into I.
///
/// **Mnemonic**: `LD I,A`
///
/// **Cycles**: ?
///
	case LD_I_A

/// Input from port C into C.
///
/// **Mnemonic**: `IN C,(C)`
///
/// **Cycles**: ?
///
	case IN_C_$C

/// Output C to port C.
///
/// **Mnemonic**: `OUT (C),C`
///
/// **Cycles**: ?
///
	case OUT_$C_C

/// Add BC to HL with carry.
///
/// **Mnemonic**: `ADC HL,BC`
///
/// **Cycles**: ?
///
	case ADC_HL_BC

/// Load BC from memory at address nn.
///
/// **Mnemonic**: `LD BC,(nn)`
///
/// **Cycles**: ?
///
	case LD_BC_$nn(_ address: UInt16)

/// Return from interrupt.
///
/// **Mnemonic**: `RETI`
///
/// **Cycles**: ?
///
	case RETI

/// Load A into R.
///
/// **Mnemonic**: `LD R,A`
///
/// **Cycles**: ?
///
	case LD_R_A

/// Input from port C into D.
///
/// **Mnemonic**: `IN D,(C)`
///
/// **Cycles**: ?
///
	case IN_D_$C

/// Output D to port C.
///
/// **Mnemonic**: `OUT (C),D`
///
/// **Cycles**: ?
///
	case OUT_$C_D

/// Subtract DE from HL with borrow.
///
/// **Mnemonic**: `SBC HL,DE`
///
/// **Cycles**: ?
///
	case SBC_HL_DE

/// Store DE in memory at address nn.
///
/// **Mnemonic**: `LD (nn),DE`
///
/// **Cycles**: ?
///
	case LD_$nn_DE(_ address: UInt16)

/// Set interrupt mode 1.
///
/// **Mnemonic**: `IM 1`
///
/// **Cycles**: ?
///
	case IM_1

/// Load I into A.
///
/// **Mnemonic**: `LD A,I`
///
/// **Cycles**: ?
///
	case LD_A_I

/// Input from port C into E.
///
/// **Mnemonic**: `IN E,(C)`
///
/// **Cycles**: ?
///
	case IN_E_$C

/// Output E to port C.
///
/// **Mnemonic**: `OUT (C),E`
///
/// **Cycles**: ?
///
	case OUT_$C_E

/// Add DE to HL with carry.
///
/// **Mnemonic**: `ADC HL,DE`
///
/// **Cycles**: ?
///
	case ADC_HL_DE

/// Load DE from memory at address nn.
///
/// **Mnemonic**: `LD DE,(nn)`
///
/// **Cycles**: ?
///
	case LD_DE_$nn(_ address: UInt16)

/// Set interrupt mode 2.
///
/// **Mnemonic**: `IM 2`
///
/// **Cycles**: ?
///
	case IM_2

/// Load R into A.
///
/// **Mnemonic**: `LD A,R`
///
/// **Cycles**: ?
///
	case LD_A_R

/// Input from port C into H.
///
/// **Mnemonic**: `IN H,(C)`
///
/// **Cycles**: ?
///
	case IN_H_$C

/// Output H to port C.
///
/// **Mnemonic**: `OUT (C),H`
///
/// **Cycles**: ?
///
	case OUT_$C_H

/// Subtract HL from HL with borrow.
///
/// **Mnemonic**: `SBC HL,HL`
///
/// **Cycles**: ?
///
	case SBC_HL_HL

/// Store HL in memory at address nn.
///
/// **Mnemonic**: `LD (nn),HL`
///
/// **Cycles**: ?
///
	case LD_$nn_HL(_ address: UInt16)

/// Rotate right digit.
///
/// **Mnemonic**: `RRD`
///
/// **Cycles**: ?
///
	case RRD

/// Input from port C into L.
///
/// **Mnemonic**: `IN L,(C)`
///
/// **Cycles**: ?
///
	case IN_L_$C

/// Output L to port C.
///
/// **Mnemonic**: `OUT (C),L`
///
/// **Cycles**: ?
///
	case OUT_$C_L

/// Add HL to HL with carry.
///
/// **Mnemonic**: `ADC HL,HL`
///
/// **Cycles**: ?
///
	case ADC_HL_HL

/// Load HL from memory at address nn.
///
/// **Mnemonic**: `LD HL,(nn)`
///
/// **Cycles**: ?
///
	case LD_HL_$nn(_ address: UInt16)

/// Rotate left digit.
///
/// **Mnemonic**: `RLD`
///
/// **Cycles**: ?
///
	case RLD

/// Input from port C into F.
///
/// **Mnemonic**: `IN F,(C)`
///
/// **Cycles**: ?
///
	case IN_F_$C

/// Output 0 to port C.
///
/// **Mnemonic**: `OUT (C),0`
///
/// **Cycles**: ?
///
	case OUT_$C_0

/// Subtract SP from HL with borrow.
///
/// **Mnemonic**: `SBC HL,SP`
///
/// **Cycles**: ?
///
	case SBC_HL_SP

/// Store SP in memory at address nn.
///
/// **Mnemonic**: `LD (nn),SP`
///
/// **Cycles**: ?
///
	case LD_$nn_SP(_ address: UInt16)

/// No Operation.
///
/// **Mnemonic**: `NOP`
///
/// **Cycles**: ?
///
	case NOP

/// Input from port C into A.
///
/// **Mnemonic**: `IN A,(C)`
///
/// **Cycles**: ?
///
	case IN_A_$C

/// Output A to port C.
///
/// **Mnemonic**: `OUT (C),A`
///
/// **Cycles**: ?
///
	case OUT_$C_A

/// Add SP to HL with carry.
///
/// **Mnemonic**: `ADC HL,SP`
///
/// **Cycles**: ?
///
	case ADC_HL_SP

/// Load SP from memory at address nn.
///
/// **Mnemonic**: `LD SP,(nn)`
///
/// **Cycles**: ?
///
	case LD_SP_$nn(_ address: UInt16)

/// Load and increment.
///
/// **Mnemonic**: `LDI`
///
/// **Cycles**: ?
///
	case LDI

/// Compare and increment.
///
/// **Mnemonic**: `CPI`
///
/// **Cycles**: ?
///
	case CPI

/// Input and increment.
///
/// **Mnemonic**: `INI`
///
/// **Cycles**: ?
///
	case INI

/// Output and increment.
///
/// **Mnemonic**: `OUTI`
///
/// **Cycles**: ?
///
	case OUTI

/// Load and decrement.
///
/// **Mnemonic**: `LDD`
///
/// **Cycles**: ?
///
	case LDD

/// Compare and decrement.
///
/// **Mnemonic**: `CPD`
///
/// **Cycles**: ?
///
	case CPD

/// Input and decrement.
///
/// **Mnemonic**: `IND`
///
/// **Cycles**: ?
///
	case IND

/// Output and decrement.
///
/// **Mnemonic**: `OUTD`
///
/// **Cycles**: ?
///
	case OUTD

/// Load, increment and repeat.
///
/// **Mnemonic**: `LDIR`
///
/// **Cycles**: ?
///
	case LDIR

/// Compare, increment and repeat.
///
/// **Mnemonic**: `CPIR`
///
/// **Cycles**: ?
///
	case CPIR

/// Input, increment and repeat.
///
/// **Mnemonic**: `INIR`
///
/// **Cycles**: ?
///
	case INIR

/// Output, increment and repeat.
///
/// **Mnemonic**: `OTIR`
///
/// **Cycles**: ?
///
	case OTIR

/// Load, decrement and repeat.
///
/// **Mnemonic**: `LDDR`
///
/// **Cycles**: ?
///
	case LDDR

/// Compare, decrement and repeat.
///
/// **Mnemonic**: `CPDR`
///
/// **Cycles**: ?
///
	case CPDR

/// Input, decrement and repeat.
///
/// **Mnemonic**: `INDR`
///
/// **Cycles**: ?
///
	case INDR

/// Output, decrement and repeat.
///
/// **Mnemonic**: `OTDR`
///
/// **Cycles**: ?
///
	case OTDR
	
/// An unknown instruction.
///
/// This is mostly used when deserialising instructions from memory. The
/// data for the instruction is maintained, even though the instruction
/// itself does not map to a known operation.
///
/// Unsupported instructions are treated as a ``NOP`` instruction.
///
	case unknown(byte: UInt8)
}

extension ExtendedInstruction {
	public init(from data: Data, offset: inout Int) {
		let byte = data[offset]
		offset += 1
		switch byte {
			case 0x40:
				self = .IN_B_$C
			case 0x41:
				self = .OUT_$C_B
			case 0x42:
				self = .SBC_HL_BC
			case 0x43:
				self = .LD_$nn_BC(data.read(offset))
				offset += 2
			case 0x44:
				self = .NEG
			case 0x45:
				self = .RETN
			case 0x46:
				self = .IM_0
			case 0x47:
				self = .LD_I_A
			case 0x48:
				self = .IN_C_$C
			case 0x49:
				self = .OUT_$C_C
			case 0x4A:
				self = .ADC_HL_BC
			case 0x4B:
				self = .LD_BC_$nn(data.read(offset))
				offset += 2
			case 0x4C:
				self = .NEG
			case 0x4D:
				self = .RETI
			case 0x4E:
				self = .IM_0
			case 0x4F:
				self = .LD_R_A
			case 0x50:
				self = .IN_D_$C
			case 0x51:
				self = .OUT_$C_D
			case 0x52:
				self = .SBC_HL_DE
			case 0x53:
				self = .LD_$nn_DE(data.read(offset))
				offset += 2
			case 0x54:
				self = .NEG
			case 0x55:
				self = .RETN
			case 0x56:
				self = .IM_1
			case 0x57:
				self = .LD_A_I
			case 0x58:
				self = .IN_E_$C
			case 0x59:
				self = .OUT_$C_E
			case 0x5A:
				self = .ADC_HL_DE
			case 0x5B:
				self = .LD_DE_$nn(data.read(offset))
				offset += 2
			case 0x5C:
				self = .NEG
			case 0x5D:
				self = .RETN
			case 0x5E:
				self = .IM_2
			case 0x5F:
				self = .LD_A_R
			case 0x60:
				self = .IN_H_$C
			case 0x61:
				self = .OUT_$C_H
			case 0x62:
				self = .SBC_HL_HL
			case 0x63:
				self = .LD_$nn_HL(data.read(offset))
				offset += 2
			case 0x64:
				self = .NEG
			case 0x65:
				self = .RETN
			case 0x66:
				self = .IM_0
			case 0x67:
				self = .RRD
			case 0x68:
				self = .IN_L_$C
			case 0x69:
				self = .OUT_$C_L
			case 0x6A:
				self = .ADC_HL_HL
			case 0x6B:
				self = .LD_HL_$nn(data.read(offset))
				offset += 2
			case 0x6C:
				self = .NEG
			case 0x6D:
				self = .RETN
			case 0x6E:
				self = .IM_0
			case 0x6F:
				self = .RLD
			case 0x70:
				self = .IN_F_$C
			case 0x71:
				self = .OUT_$C_0
			case 0x72:
				self = .SBC_HL_SP
			case 0x73:
				self = .LD_$nn_SP(data.read(offset))
				offset += 2
			case 0x74:
				self = .NEG
			case 0x75:
				self = .RETN
			case 0x76:
				self = .IM_1
			case 0x77:
				self = .NOP
			case 0x78:
				self = .IN_A_$C
			case 0x79:
				self = .OUT_$C_A
			case 0x7A:
				self = .ADC_HL_SP
			case 0x7B:
				self = .LD_SP_$nn(data.read(offset))
				offset += 2
			case 0x7C:
				self = .NEG
			case 0x7D:
				self = .RETN
			case 0x7E:
				self = .IM_2
			case 0x7F:
				self = .NOP
			case 0xA0:
				self = .LDI
			case 0xA1:
				self = .CPI
			case 0xA2:
				self = .INI
			case 0xA3:
				self = .OUTI
			case 0xA8:
				self = .LDD
			case 0xA9:
				self = .CPD
			case 0xAA:
				self = .IND
			case 0xAB:
				self = .OUTD
			case 0xB0:
				self = .LDIR
			case 0xB1:
				self = .CPIR
			case 0xB2:
				self = .INIR
			case 0xB3:
				self = .OTIR
			case 0xB8:
				self = .LDDR
			case 0xB9:
				self = .CPDR
			case 0xBA:
				self = .INDR
			case 0xBB:
				self = .OTDR
			default:
				//assertionFailure("Unexpected byte")
				self = .unknown(byte: byte)
		}
	}

	public var bytes: [UInt8] {
		switch self {
			case .IN_B_$C:
				return [0x40]
			case .OUT_$C_B:
				return [0x41]
			case .SBC_HL_BC:
				return [0x42]
			case .LD_$nn_BC(let address):
				return [0x43, address.high, address.low]
			case .NEG:
				return [0x44]
			case .RETN:
				return [0x45]
			case .IM_0:
				return [0x46]
			case .LD_I_A:
				return [0x47]
			case .IN_C_$C:
				return [0x48]
			case .OUT_$C_C:
				return [0x49]
			case .ADC_HL_BC:
				return [0x4A]
			case .LD_BC_$nn(let address):
				return [0x4B, address.high, address.low]
			case .RETI:
				return [0x4D]
			case .LD_R_A:
				return [0x4F]
			case .IN_D_$C:
				return [0x50]
			case .OUT_$C_D:
				return [0x51]
			case .SBC_HL_DE:
				return [0x52]
			case .LD_$nn_DE(let address):
				return [0x53, address.high, address.low]
			case .IM_1:
				return [0x56]
			case .LD_A_I:
				return [0x57]
			case .IN_E_$C:
				return [0x58]
			case .OUT_$C_E:
				return [0x59]
			case .ADC_HL_DE:
				return [0x5A]
			case .LD_DE_$nn(let address):
				return [0x5B, address.high, address.low]
			case .IM_2:
				return [0x5E]
			case .LD_A_R:
				return [0x5F]
			case .IN_H_$C:
				return [0x60]
			case .OUT_$C_H:
				return [0x61]
			case .SBC_HL_HL:
				return [0x62]
			case .LD_$nn_HL(let address):
				return [0x63, address.high, address.low]
			case .RRD:
				return [0x67]
			case .IN_L_$C:
				return [0x68]
			case .OUT_$C_L:
				return [0x69]
			case .ADC_HL_HL:
				return [0x6A]
			case .LD_HL_$nn(let address):
				return [0x6B, address.high, address.low]
			case .RLD:
				return [0x6F]
			case .IN_F_$C:
				return [0x70]
			case .OUT_$C_0:
				return [0x71]
			case .SBC_HL_SP:
				return [0x72]
			case .LD_$nn_SP(let address):
				return [0x73, address.high, address.low]
			case .NOP:
				return [0x77]
			case .IN_A_$C:
				return [0x78]
			case .OUT_$C_A:
				return [0x79]
			case .ADC_HL_SP:
				return [0x7A]
			case .LD_SP_$nn(let address):
				return [0x7B, address.high, address.low]
			case .LDI:
				return [0xA0]
			case .CPI:
				return [0xA1]
			case .INI:
				return [0xA2]
			case .OUTI:
				return [0xA3]
			case .LDD:
				return [0xA8]
			case .CPD:
				return [0xA9]
			case .IND:
				return [0xAA]
			case .OUTD:
				return [0xAB]
			case .LDIR:
				return [0xB0]
			case .CPIR:
				return [0xB1]
			case .INIR:
				return [0xB2]
			case .OTIR:
				return [0xB3]
			case .LDDR:
				return [0xB8]
			case .CPDR:
				return [0xB9]
			case .INDR:
				return [0xBA]
			case .OTDR:
				return [0xBB]
			case .unknown(let byte):
				return [byte]
		}
	}

	public var size: Int {
		bytes.count
	}
}

extension ExtendedInstruction: Disassembled {
	public typealias DisassembledOutput = String

	public var disassembled: String {
		get throws {
			switch self {
				case .IN_B_$C:
					return "IN B,(C)"
				case .OUT_$C_B:
					return "OUT (C),B"
				case .SBC_HL_BC:
					return "SBC HL,BC"
				case .LD_$nn_BC(let address):
					return "LD (\(String(format:"0x%02X", address))),BC"
				case .NEG:
					return "NEG"
				case .RETN:
					return "RETN"
				case .IM_0:
					return "IM 0"
				case .LD_I_A:
					return "LD I,A"
				case .IN_C_$C:
					return "IN C,(C)"
				case .OUT_$C_C:
					return "OUT (C),C"
				case .ADC_HL_BC:
					return "ADC HL,BC"
				case .LD_BC_$nn(let address):
					return "LD BC,(\(String(format:"0x%02X", address)))"
				case .RETI:
					return "RETI"
				case .LD_R_A:
					return "LD R,A"
				case .IN_D_$C:
					return "IN D,(C)"
				case .OUT_$C_D:
					return "OUT (C),D"
				case .SBC_HL_DE:
					return "SBC HL,DE"
				case .LD_$nn_DE(let address):
					return "LD (\(String(format:"0x%02X", address))),DE"
				case .IM_1:
					return "IM 1"
				case .LD_A_I:
					return "LD A,I"
				case .IN_E_$C:
					return "IN E,(C)"
				case .OUT_$C_E:
					return "OUT (C),E"
				case .ADC_HL_DE:
					return "ADC HL,DE"
				case .LD_DE_$nn(let address):
					return "LD DE,(\(String(format:"0x%02X", address)))"
				case .IM_2:
					return "IM 2"
				case .LD_A_R:
					return "LD A,R"
				case .IN_H_$C:
					return "IN H,(C)"
				case .OUT_$C_H:
					return "OUT (C),H"
				case .SBC_HL_HL:
					return "SBC HL,HL"
				case .LD_$nn_HL(let address):
					return "LD (\(String(format:"0x%02X", address))),HL"
				case .RRD:
					return "RRD"
				case .IN_L_$C:
					return "IN L,(C)"
				case .OUT_$C_L:
					return "OUT (C),L"
				case .ADC_HL_HL:
					return "ADC HL,HL"
				case .LD_HL_$nn(let address):
					return "LD HL,(\(String(format:"0x%02X", address)))"
				case .RLD:
					return "RLD"
				case .IN_F_$C:
					return "IN F,(C)"
				case .OUT_$C_0:
					return "OUT (C),0"
				case .SBC_HL_SP:
					return "SBC HL,SP"
				case .LD_$nn_SP(let address):
					return "LD (\(String(format:"0x%02X", address))),SP"
				case .NOP:
					return "NOP"
				case .IN_A_$C:
					return "IN A,(C)"
				case .OUT_$C_A:
					return "OUT (C),A"
				case .ADC_HL_SP:
					return "ADC HL,SP"
				case .LD_SP_$nn(let address):
					return "LD SP,(\(String(format:"0x%02X", address)))"
				case .LDI:
					return "LDI"
				case .CPI:
					return "CPI"
				case .INI:
					return "INI"
				case .OUTI:
					return "OUTI"
				case .LDD:
					return "LDD"
				case .CPD:
					return "CPD"
				case .IND:
					return "IND"
				case .OUTD:
					return "OUTD"
				case .LDIR:
					return "LDIR"
				case .CPIR:
					return "CPIR"
				case .INIR:
					return "INIR"
				case .OTIR:
					return "OTIR"
				case .LDDR:
					return "LDDR"
				case .CPDR:
					return "CPDR"
				case .INDR:
					return "INDR"
				case .OTDR:
					return "OTDR"
				case .unknown(let byte):
					return "UNKNOWN=\(String(format:"0x%02X", byte))"
			}
		}
	}
}

extension ExtendedInstruction: Packed {
	public init(from unpacker: inout Unpacker) throws {
		let byte = try unpacker.unpack(UInt8.self)
		switch byte {
			case 0x40:
				self = .IN_B_$C
			case 0x41:
				self = .OUT_$C_B
			case 0x42:
				self = .SBC_HL_BC
			case 0x43:
				self = .LD_$nn_BC(try unpacker.unpack(UInt16.self))
			case 0x44:
				self = .NEG
			case 0x45:
				self = .RETN
			case 0x46:
				self = .IM_0
			case 0x47:
				self = .LD_I_A
			case 0x48:
				self = .IN_C_$C
			case 0x49:
				self = .OUT_$C_C
			case 0x4A:
				self = .ADC_HL_BC
			case 0x4B:
				self = .LD_BC_$nn(try unpacker.unpack(UInt16.self))
			case 0x4C:
				self = .NEG
			case 0x4D:
				self = .RETI
			case 0x4E:
				self = .IM_0
			case 0x4F:
				self = .LD_R_A
			case 0x50:
				self = .IN_D_$C
			case 0x51:
				self = .OUT_$C_D
			case 0x52:
				self = .SBC_HL_DE
			case 0x53:
				self = .LD_$nn_DE(try unpacker.unpack(UInt16.self))
			case 0x54:
				self = .NEG
			case 0x55:
				self = .RETN
			case 0x56:
				self = .IM_1
			case 0x57:
				self = .LD_A_I
			case 0x58:
				self = .IN_E_$C
			case 0x59:
				self = .OUT_$C_E
			case 0x5A:
				self = .ADC_HL_DE
			case 0x5B:
				self = .LD_DE_$nn(try unpacker.unpack(UInt16.self))
			case 0x5C:
				self = .NEG
			case 0x5D:
				self = .RETN
			case 0x5E:
				self = .IM_2
			case 0x5F:
				self = .LD_A_R
			case 0x60:
				self = .IN_H_$C
			case 0x61:
				self = .OUT_$C_H
			case 0x62:
				self = .SBC_HL_HL
			case 0x63:
				self = .LD_$nn_HL(try unpacker.unpack(UInt16.self))
			case 0x64:
				self = .NEG
			case 0x65:
				self = .RETN
			case 0x66:
				self = .IM_0
			case 0x67:
				self = .RRD
			case 0x68:
				self = .IN_L_$C
			case 0x69:
				self = .OUT_$C_L
			case 0x6A:
				self = .ADC_HL_HL
			case 0x6B:
				self = .LD_HL_$nn(try unpacker.unpack(UInt16.self))
			case 0x6C:
				self = .NEG
			case 0x6D:
				self = .RETN
			case 0x6E:
				self = .IM_0
			case 0x6F:
				self = .RLD
			case 0x70:
				self = .IN_F_$C
			case 0x71:
				self = .OUT_$C_0
			case 0x72:
				self = .SBC_HL_SP
			case 0x73:
				self = .LD_$nn_SP(try unpacker.unpack(UInt16.self))
			case 0x74:
				self = .NEG
			case 0x75:
				self = .RETN
			case 0x76:
				self = .IM_1
			case 0x77:
				self = .NOP
			case 0x78:
				self = .IN_A_$C
			case 0x79:
				self = .OUT_$C_A
			case 0x7A:
				self = .ADC_HL_SP
			case 0x7B:
				self = .LD_SP_$nn(try unpacker.unpack(UInt16.self))
			case 0x7C:
				self = .NEG
			case 0x7D:
				self = .RETN
			case 0x7E:
				self = .IM_2
			case 0x7F:
				self = .NOP
			case 0xA0:
				self = .LDI
			case 0xA1:
				self = .CPI
			case 0xA2:
				self = .INI
			case 0xA3:
				self = .OUTI
			case 0xA8:
				self = .LDD
			case 0xA9:
				self = .CPD
			case 0xAA:
				self = .IND
			case 0xAB:
				self = .OUTD
			case 0xB0:
				self = .LDIR
			case 0xB1:
				self = .CPIR
			case 0xB2:
				self = .INIR
			case 0xB3:
				self = .OTIR
			case 0xB8:
				self = .LDDR
			case 0xB9:
				self = .CPDR
			case 0xBA:
				self = .INDR
			case 0xBB:
				self = .OTDR
			default:
				//assertionFailure("Unexpected byte")
				self = .unknown(byte: byte)
		}
	}

	public func pack(to packer: inout Packer) throws {
		for byte in self.bytes {
			try packer.pack(byte)
		}
	}
}

extension ExtendedInstruction: Sendable {

}
