//
//  ExtendedInstruction.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation
import Pack

public enum ExtendedInstruction {
	case IN_B_$C
	case OUT_$C_B
	case SBC_HL_BC
	case LD_$nn_BC(_ value: UInt16)
	case NEG
	case RETN
	case IM_0
	case LD_I_A
	case IN_C_$C
	case OUT_$C_C
	case ADC_HL_BC
	case LD_BC_$nn(_ value: UInt16)
	case RETI
	case LD_R_A
	case IN_D_$C
	case OUT_$C_D
	case SBC_HL_DE
	case LD_$nn_DE(_ value: UInt16)
	case IM_1
	case LD_A_I
	case IN_E_$C
	case OUT_$C_E
	case ADC_HL_DE
	case LD_DE_$nn(_ value: UInt16)
	case IM_2
	case LD_A_R
	case IN_H_$C
	case OUT_$C_H
	case SBC_HL_HL
	case LD_$nn_HL(_ value: UInt16)
	case RRD
	case IN_L_$C
	case OUT_$C_L
	case ADC_HL_HL
	case LD_HL_$nn(_ value: UInt16)
	case RLD
	case IN_F_$C
	case OUT_$C_0
	case SBC_HL_SP
	case LD_$nn_SP(_ value: UInt16)
	case NOP
	case IN_A_$C
	case OUT_$C_A
	case ADC_HL_SP
	case LD_SP_$nn(_ value: UInt16)
	case LDI
	case CPI
	case INI
	case OUTI
	case LDD
	case CPD
	case IND
	case OUTD
	case LDIR
	case CPIR
	case INIR
	case OTIR
	case LDDR
	case CPDR
	case INDR
	case OTDR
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
				assertionFailure("Unexpected byte")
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
			case .LD_$nn_BC(let value):
				return [0x43, value.high, value.low]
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
			case .LD_BC_$nn(let value):
				return [0x4B, value.high, value.low]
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
			case .LD_$nn_DE(let value):
				return [0x53, value.high, value.low]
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
			case .LD_DE_$nn(let value):
				return [0x5B, value.high, value.low]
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
			case .LD_$nn_HL(let value):
				return [0x63, value.high, value.low]
			case .RRD:
				return [0x67]
			case .IN_L_$C:
				return [0x68]
			case .OUT_$C_L:
				return [0x69]
			case .ADC_HL_HL:
				return [0x6A]
			case .LD_HL_$nn(let value):
				return [0x6B, value.high, value.low]
			case .RLD:
				return [0x6F]
			case .IN_F_$C:
				return [0x70]
			case .OUT_$C_0:
				return [0x71]
			case .SBC_HL_SP:
				return [0x72]
			case .LD_$nn_SP(let value):
				return [0x73, value.high, value.low]
			case .NOP:
				return [0x77]
			case .IN_A_$C:
				return [0x78]
			case .OUT_$C_A:
				return [0x79]
			case .ADC_HL_SP:
				return [0x7A]
			case .LD_SP_$nn(let value):
				return [0x7B, value.high, value.low]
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

	public var description: String {
		switch self {
			case .IN_B_$C:
				return "Input from port C into B"
			case .OUT_$C_B:
				return "Output B to port C"
			case .SBC_HL_BC:
				return "Subtract BC from HL with borrow"
			case .LD_$nn_BC:
				return "Store BC in memory at address nn"
			case .NEG:
				return "Negate A"
			case .RETN:
				return "Return from interrupt"
			case .IM_0:
				return "Set interrupt mode 0"
			case .LD_I_A:
				return "Load A into I"
			case .IN_C_$C:
				return "Input from port C into C"
			case .OUT_$C_C:
				return "Output C to port C"
			case .ADC_HL_BC:
				return "Add BC to HL with carry"
			case .LD_BC_$nn:
				return "Load BC from memory at address nn"
			case .RETI:
				return "Return from interrupt"
			case .LD_R_A:
				return "Load A into R"
			case .IN_D_$C:
				return "Input from port C into D"
			case .OUT_$C_D:
				return "Output D to port C"
			case .SBC_HL_DE:
				return "Subtract DE from HL with borrow"
			case .LD_$nn_DE:
				return "Store DE in memory at address nn"
			case .IM_1:
				return "Set interrupt mode 1"
			case .LD_A_I:
				return "Load I into A"
			case .IN_E_$C:
				return "Input from port C into E"
			case .OUT_$C_E:
				return "Output E to port C"
			case .ADC_HL_DE:
				return "Add DE to HL with carry"
			case .LD_DE_$nn:
				return "Load DE from memory at address nn"
			case .IM_2:
				return "Set interrupt mode 2"
			case .LD_A_R:
				return "Load R into A"
			case .IN_H_$C:
				return "Input from port C into H"
			case .OUT_$C_H:
				return "Output H to port C"
			case .SBC_HL_HL:
				return "Subtract HL from HL with borrow"
			case .LD_$nn_HL:
				return "Store HL in memory at address nn"
			case .RRD:
				return "Rotate right digit"
			case .IN_L_$C:
				return "Input from port C into L"
			case .OUT_$C_L:
				return "Output L to port C"
			case .ADC_HL_HL:
				return "Add HL to HL with carry"
			case .LD_HL_$nn:
				return "Load HL from memory at address nn"
			case .RLD:
				return "Rotate left digit"
			case .IN_F_$C:
				return "Input from port C into F"
			case .OUT_$C_0:
				return "Output 0 to port C"
			case .SBC_HL_SP:
				return "Subtract SP from HL with borrow"
			case .LD_$nn_SP:
				return "Store SP in memory at address nn"
			case .NOP:
				return "No Operation"
			case .IN_A_$C:
				return "Input from port C into A"
			case .OUT_$C_A:
				return "Output A to port C"
			case .ADC_HL_SP:
				return "Add SP to HL with carry"
			case .LD_SP_$nn:
				return "Load SP from memory at address nn"
			case .LDI:
				return "Load and increment"
			case .CPI:
				return "Compare and increment"
			case .INI:
				return "Input and increment"
			case .OUTI:
				return "Output and increment"
			case .LDD:
				return "Load and decrement"
			case .CPD:
				return "Compare and decrement"
			case .IND:
				return "Input and decrement"
			case .OUTD:
				return "Output and decrement"
			case .LDIR:
				return "Load, increment and repeat"
			case .CPIR:
				return "Compare, increment and repeat"
			case .INIR:
				return "Input, increment and repeat"
			case .OTIR:
				return "Output, increment and repeat"
			case .LDDR:
				return "Load, decrement and repeat"
			case .CPDR:
				return "Compare, decrement and repeat"
			case .INDR:
				return "Input, decrement and repeat"
			case .OTDR:
				return "Output, decrement and repeat"
			case .unknown:
				return "Unknown instruction"
		}
	}

	public var mnemonic: String {
		switch self {
			case .IN_B_$C:
				return "IN B,(C)"
			case .OUT_$C_B:
				return "OUT (C),B"
			case .SBC_HL_BC:
				return "SBC HL,BC"
			case .LD_$nn_BC:
				return "LD (nn),BC"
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
			case .LD_BC_$nn:
				return "LD BC,(nn)"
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
			case .LD_$nn_DE:
				return "LD (nn),DE"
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
			case .LD_DE_$nn:
				return "LD DE,(nn)"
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
			case .LD_$nn_HL:
				return "LD (nn),HL"
			case .RRD:
				return "RRD"
			case .IN_L_$C:
				return "IN L,(C)"
			case .OUT_$C_L:
				return "OUT (C),L"
			case .ADC_HL_HL:
				return "ADC HL,HL"
			case .LD_HL_$nn:
				return "LD HL,(nn)"
			case .RLD:
				return "RLD"
			case .IN_F_$C:
				return "IN F,(C)"
			case .OUT_$C_0:
				return "OUT (C),0"
			case .SBC_HL_SP:
				return "SBC HL,SP"
			case .LD_$nn_SP:
				return "LD (nn),SP"
			case .NOP:
				return "NOP"
			case .IN_A_$C:
				return "IN A,(C)"
			case .OUT_$C_A:
				return "OUT (C),A"
			case .ADC_HL_SP:
				return "ADC HL,SP"
			case .LD_SP_$nn:
				return "LD SP,(nn)"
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
			case .unknown:
				return ""
		}
	}

	public var size: Int {
		switch self {
			case .IN_B_$C:
				return 1
			case .OUT_$C_B:
				return 1
			case .SBC_HL_BC:
				return 1
			case .LD_$nn_BC:
				return 3
			case .NEG:
				return 1
			case .RETN:
				return 1
			case .IM_0:
				return 1
			case .LD_I_A:
				return 1
			case .IN_C_$C:
				return 1
			case .OUT_$C_C:
				return 1
			case .ADC_HL_BC:
				return 1
			case .LD_BC_$nn:
				return 3
			case .RETI:
				return 1
			case .LD_R_A:
				return 1
			case .IN_D_$C:
				return 1
			case .OUT_$C_D:
				return 1
			case .SBC_HL_DE:
				return 1
			case .LD_$nn_DE:
				return 3
			case .IM_1:
				return 1
			case .LD_A_I:
				return 1
			case .IN_E_$C:
				return 1
			case .OUT_$C_E:
				return 1
			case .ADC_HL_DE:
				return 1
			case .LD_DE_$nn:
				return 3
			case .IM_2:
				return 1
			case .LD_A_R:
				return 1
			case .IN_H_$C:
				return 1
			case .OUT_$C_H:
				return 1
			case .SBC_HL_HL:
				return 1
			case .LD_$nn_HL:
				return 3
			case .RRD:
				return 1
			case .IN_L_$C:
				return 1
			case .OUT_$C_L:
				return 1
			case .ADC_HL_HL:
				return 1
			case .LD_HL_$nn:
				return 3
			case .RLD:
				return 1
			case .IN_F_$C:
				return 1
			case .OUT_$C_0:
				return 1
			case .SBC_HL_SP:
				return 1
			case .LD_$nn_SP:
				return 3
			case .NOP:
				return 1
			case .IN_A_$C:
				return 1
			case .OUT_$C_A:
				return 1
			case .ADC_HL_SP:
				return 1
			case .LD_SP_$nn:
				return 3
			case .LDI:
				return 1
			case .CPI:
				return 1
			case .INI:
				return 1
			case .OUTI:
				return 1
			case .LDD:
				return 1
			case .CPD:
				return 1
			case .IND:
				return 1
			case .OUTD:
				return 1
			case .LDIR:
				return 1
			case .CPIR:
				return 1
			case .INIR:
				return 1
			case .OTIR:
				return 1
			case .LDDR:
				return 1
			case .CPDR:
				return 1
			case .INDR:
				return 1
			case .OTDR:
				return 1
			case .unknown:
				return 1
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
				assertionFailure("Unexpected byte")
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
