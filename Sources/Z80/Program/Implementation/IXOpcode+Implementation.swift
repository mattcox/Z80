//
//  IXOpcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

extension IXOpcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) throws -> Int {
		switch self {
			case .ADD_IX_BC:
				executeAddIX(with: virtualMachine.processor.registers.BC.value, using: virtualMachine)
				return 15
			case .ADD_IX_DE:
				executeAddIX(with: virtualMachine.processor.registers.DE.value, using: virtualMachine)
				return 15
			case .LD_IX_nn(let immediate):
				virtualMachine.processor.registers.IX.value = immediate
				return 14
			case .LD_$nn_IX(let address):
				virtualMachine.memory.write(value: virtualMachine.processor.registers.IX.value, to: address)
				return 20
			case .INC_IX:
				virtualMachine.processor.registers.IX.value &+= 1
				return 10
			case .INC_IXH:
				let original = indexHigh(using: virtualMachine)
				let result = original &+ 1
				setIndexHigh(result, using: virtualMachine)
				updateIncrementFlags(original: original, result: result, using: virtualMachine)
				return 8
			case .DEC_IXH:
				let original = indexHigh(using: virtualMachine)
				let result = original &- 1
				setIndexHigh(result, using: virtualMachine)
				updateDecrementFlags(original: original, result: result, using: virtualMachine)
				return 8
			case .LD_IXH_n(let immediate):
				setIndexHigh(immediate, using: virtualMachine)
				return 11
			case .ADD_IX_IX:
				executeAddIX(with: virtualMachine.processor.registers.IX.value, using: virtualMachine)
				return 15
			case .LD_IX_$nn(let address):
				let value: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: address)
				virtualMachine.processor.registers.IX.value = value
				return 20
			case .DEC_IX:
				virtualMachine.processor.registers.IX.value &-= 1
				return 10
			case .INC_IXL:
				let original = indexLow(using: virtualMachine)
				let result = original &+ 1
				setIndexLow(result, using: virtualMachine)
				updateIncrementFlags(original: original, result: result, using: virtualMachine)
				return 8
			case .DEC_IXL:
				let original = indexLow(using: virtualMachine)
				let result = original &- 1
				setIndexLow(result, using: virtualMachine)
				updateDecrementFlags(original: original, result: result, using: virtualMachine)
				return 8
			case .LD_IXL_n(let immediate):
				setIndexLow(immediate, using: virtualMachine)
				return 11
			case .INC_$IX_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				let original = virtualMachine.memory.read(address)
				let result = original &+ 1
				virtualMachine.memory.write(address, result)
				updateIncrementFlags(original: original, result: result, using: virtualMachine)
				return 23
			case .DEC_$IX_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				let original = virtualMachine.memory.read(address)
				let result = original &- 1
				virtualMachine.memory.write(address, result)
				updateDecrementFlags(original: original, result: result, using: virtualMachine)
				return 23
			case .LD_$IX_d_n(let displacement, let immediate):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.memory.write(address, immediate)
				return 19
			case .ADD_IX_SP:
				executeAddIX(with: virtualMachine.processor.registers.SP.value, using: virtualMachine)
				return 15
			case .LD_B_IXH:
				virtualMachine.processor.registers.B.value = indexHigh(using: virtualMachine)
				return 8
			case .LD_B_IXL:
				virtualMachine.processor.registers.B.value = indexLow(using: virtualMachine)
				return 8
			case .LD_B_$IX_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.processor.registers.B.value = virtualMachine.memory.read(address)
				return 19
			case .LD_C_IXH:
				virtualMachine.processor.registers.C.value = indexHigh(using: virtualMachine)
				return 8
			case .LD_C_IXL:
				virtualMachine.processor.registers.C.value = indexLow(using: virtualMachine)
				return 8
			case .LD_C_$IX_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.processor.registers.C.value = virtualMachine.memory.read(address)
				return 19
			case .LD_D_IXH:
				virtualMachine.processor.registers.D.value = indexHigh(using: virtualMachine)
				return 8
			case .LD_D_IXL:
				virtualMachine.processor.registers.D.value = indexLow(using: virtualMachine)
				return 8
			case .LD_D_$IX_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.processor.registers.D.value = virtualMachine.memory.read(address)
				return 19
			case .LD_E_IXH:
				virtualMachine.processor.registers.E.value = indexHigh(using: virtualMachine)
				return 8
			case .LD_E_IXL:
				virtualMachine.processor.registers.E.value = indexLow(using: virtualMachine)
				return 8
			case .LD_E_$IX_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.processor.registers.E.value = virtualMachine.memory.read(address)
				return 19
			case .LD_IXH_B:
				setIndexHigh(virtualMachine.processor.registers.B.value, using: virtualMachine)
				return 8
			case .LD_IXH_C:
				setIndexHigh(virtualMachine.processor.registers.C.value, using: virtualMachine)
				return 8
			case .LD_IXH_D:
				setIndexHigh(virtualMachine.processor.registers.D.value, using: virtualMachine)
				return 8
			case .LD_IXH_E:
				setIndexHigh(virtualMachine.processor.registers.E.value, using: virtualMachine)
				return 8
			case .LD_IXH_IXH:
				return 8
			case .LD_IXH_IXL:
				setIndexHigh(indexLow(using: virtualMachine), using: virtualMachine)
				return 8
			case .LD_H_$IX_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.processor.registers.H.value = virtualMachine.memory.read(address)
				return 19
			case .LD_IXH_A:
				setIndexHigh(virtualMachine.processor.registers.A.value, using: virtualMachine)
				return 8
			case .LD_IXL_B:
				setIndexLow(virtualMachine.processor.registers.B.value, using: virtualMachine)
				return 8
			case .LD_IXL_C:
				setIndexLow(virtualMachine.processor.registers.C.value, using: virtualMachine)
				return 8
			case .LD_IXL_D:
				setIndexLow(virtualMachine.processor.registers.D.value, using: virtualMachine)
				return 8
			case .LD_IXL_E:
				setIndexLow(virtualMachine.processor.registers.E.value, using: virtualMachine)
				return 8
			case .LD_IXL_IXH:
				setIndexLow(indexHigh(using: virtualMachine), using: virtualMachine)
				return 8
			case .LD_IXL_IXL:
				return 8
			case .LD_L_$IX_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.processor.registers.L.value = virtualMachine.memory.read(address)
				return 19
			case .LD_IXL_A:
				setIndexLow(virtualMachine.processor.registers.A.value, using: virtualMachine)
				return 8
			case .LD_$IX_d_B(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.B.value)
				return 19
			case .LD_$IX_d_C(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.C.value)
				return 19
			case .LD_$IX_d_D(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.D.value)
				return 19
			case .LD_$IX_d_E(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.E.value)
				return 19
			case .LD_$IX_d_H(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.H.value)
				return 19
			case .LD_$IX_d_L(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.L.value)
				return 19
			case .LD_$IX_d_A(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.A.value)
				return 19
			case .LD_A_IXH:
				virtualMachine.processor.registers.A.value = indexHigh(using: virtualMachine)
				return 8
			case .LD_A_IXL:
				virtualMachine.processor.registers.A.value = indexLow(using: virtualMachine)
				return 8
			case .LD_A_$IX_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
				virtualMachine.processor.registers.A.value = virtualMachine.memory.read(address)
				return 19
			case .ADD_A_IXH:
				executeAddA(operand: indexHigh(using: virtualMachine), carryIn: false, using: virtualMachine)
				return 8
			case .ADD_A_IXL:
				executeAddA(operand: indexLow(using: virtualMachine), carryIn: false, using: virtualMachine)
				return 8
			case .ADD_A_$IX_d(let displacement):
				executeAddA(operand: readIndexedByte(displacement: displacement, using: virtualMachine), carryIn: false, using: virtualMachine)
				return 19
			case .ADC_A_IXH:
				executeAddA(operand: indexHigh(using: virtualMachine), carryIn: true, using: virtualMachine)
				return 8
			case .ADC_A_IXL:
				executeAddA(operand: indexLow(using: virtualMachine), carryIn: true, using: virtualMachine)
				return 8
			case .ADC_A_$IX_d(let displacement):
				executeAddA(operand: readIndexedByte(displacement: displacement, using: virtualMachine), carryIn: true, using: virtualMachine)
				return 19
			case .SUB_IXH:
				executeSubA(operand: indexHigh(using: virtualMachine), borrowIn: false, using: virtualMachine)
				return 8
			case .SUB_IXL:
				executeSubA(operand: indexLow(using: virtualMachine), borrowIn: false, using: virtualMachine)
				return 8
			case .SUB_$IX_d(let displacement):
				executeSubA(operand: readIndexedByte(displacement: displacement, using: virtualMachine), borrowIn: false, using: virtualMachine)
				return 19
			case .SBC_A_IXH:
				executeSubA(operand: indexHigh(using: virtualMachine), borrowIn: true, using: virtualMachine)
				return 8
			case .SBC_A_IXL:
				executeSubA(operand: indexLow(using: virtualMachine), borrowIn: true, using: virtualMachine)
				return 8
			case .SBC_A_$IX_d(let displacement):
				executeSubA(operand: readIndexedByte(displacement: displacement, using: virtualMachine), borrowIn: true, using: virtualMachine)
				return 19
			case .AND_IXH:
				executeLogicalA(result: virtualMachine.processor.registers.A.value & indexHigh(using: virtualMachine), halfCarry: true, using: virtualMachine)
				return 8
			case .AND_IXL:
				executeLogicalA(result: virtualMachine.processor.registers.A.value & indexLow(using: virtualMachine), halfCarry: true, using: virtualMachine)
				return 8
			case .AND_$IX_d(let displacement):
				executeLogicalA(result: virtualMachine.processor.registers.A.value & readIndexedByte(displacement: displacement, using: virtualMachine), halfCarry: true, using: virtualMachine)
				return 19
			case .XOR_IXH:
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ indexHigh(using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 8
			case .XOR_IXL:
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ indexLow(using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 8
			case .XOR_$IX_d(let displacement):
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ readIndexedByte(displacement: displacement, using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 19
			case .OR_IXH:
				executeLogicalA(result: virtualMachine.processor.registers.A.value | indexHigh(using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 8
			case .OR_IXL:
				executeLogicalA(result: virtualMachine.processor.registers.A.value | indexLow(using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 8
			case .OR_$IX_d(let displacement):
				executeLogicalA(result: virtualMachine.processor.registers.A.value | readIndexedByte(displacement: displacement, using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 19
			case .CP_IXH:
				executeCompareA(operand: indexHigh(using: virtualMachine), using: virtualMachine)
				return 8
			case .CP_IXL:
				executeCompareA(operand: indexLow(using: virtualMachine), using: virtualMachine)
				return 8
			case .CP_$IX_d(let displacement):
				executeCompareA(operand: readIndexedByte(displacement: displacement, using: virtualMachine), using: virtualMachine)
				return 19
			case .CB(let opcodes):
				return try opcodes.execute(using: virtualMachine)
			case .POP_IX:
				virtualMachine.processor.registers.IX.value = popStack16(from: virtualMachine)
				return 14
			case .EX_$SP_IX:
				let address = virtualMachine.processor.registers.SP.value
				let stackValue: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: address)
				virtualMachine.memory.write(value: virtualMachine.processor.registers.IX.value, to: address)
				virtualMachine.processor.registers.IX.value = stackValue
				return 23
			case .PUSH_IX:
				pushStack16(virtualMachine.processor.registers.IX.value, onto: virtualMachine)
				return 15
			case .JP_$IX:
				virtualMachine.processor.registers.PC.value = virtualMachine.processor.registers.IX.value
				return 8
			case .LD_SP_IX:
				virtualMachine.processor.registers.SP.value = virtualMachine.processor.registers.IX.value
				return 10
			case .unknown(let byte):
				return try executeIgnoredPrefixOpcode(byte: byte, using: virtualMachine)
		}
	}

	private func executeIgnoredPrefixOpcode(byte: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) throws -> Int {
		let nextAddress = virtualMachine.processor.registers.PC.value
		let window = OpcodeWindow(
			byte,
			virtualMachine.memory.read(nextAddress),
			virtualMachine.memory.read(nextAddress &+ 1),
			virtualMachine.memory.read(nextAddress &+ 2)
		)

		var offset = 0
		let opcode = Opcode(from: window, offset: &offset)
		if case .unknown(let unknownByte) = opcode {
			throw Z80ExecutionError.invalidOpcode(byte: unknownByte, programCounter: nextAddress &- 1)
		}

		if offset > 1 {
			virtualMachine.processor.registers.PC.value &+= UInt16(offset - 1)
		}

		let cycles = try opcode.execute(using: virtualMachine)
		return cycles + 4
	}

	private func indexedAddress(base: UInt16, displacement: Int8) -> UInt16 {
		base &+ UInt16(bitPattern: Int16(displacement))
	}

	private func readIndexedByte(displacement: Int8, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		let address = indexedAddress(base: virtualMachine.processor.registers.IX.value, displacement: displacement)
		return virtualMachine.memory.read(address)
	}

	private func indexHigh(using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		UInt8(truncatingIfNeeded: virtualMachine.processor.registers.IX.value >> 8)
	}

	private func indexLow(using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		UInt8(truncatingIfNeeded: virtualMachine.processor.registers.IX.value)
	}

	private func setIndexHigh(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let low = UInt16(indexLow(using: virtualMachine))
		virtualMachine.processor.registers.IX.value = (UInt16(value) << 8) | low
	}

	private func setIndexLow(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let high = UInt16(indexHigh(using: virtualMachine)) << 8
		virtualMachine.processor.registers.IX.value = high | UInt16(value)
	}

	private func updateIncrementFlags(original: UInt8, result: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) {
		virtualMachine.processor.registers.F[.halfCarry] = (original & 0x0F) == 0x0F
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.parityOverflow] = result == 0x80
		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x20) != 0
		virtualMachine.processor.registers.F[.bit3] = (result & 0x08) != 0
	}

	private func updateDecrementFlags(original: UInt8, result: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) {
		virtualMachine.processor.registers.F[.halfCarry] = (original & 0x0F) == 0x00
		virtualMachine.processor.registers.F[.addSubtract] = true
		virtualMachine.processor.registers.F[.parityOverflow] = result == 0x7F
		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x20) != 0
		virtualMachine.processor.registers.F[.bit3] = (result & 0x08) != 0
	}

	private func pushStack16(_ value: UInt16, onto virtualMachine: any Z80CompatibleVirtualMachine) {
		virtualMachine.processor.registers.SP.value &-= 2
		virtualMachine.memory.write(value: value, to: virtualMachine.processor.registers.SP.value)
	}

	private func popStack16(from virtualMachine: any Z80CompatibleVirtualMachine) -> UInt16 {
		let value: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: virtualMachine.processor.registers.SP.value)
		virtualMachine.processor.registers.SP.value &+= 2
		return value
	}

	private func executeAddIX(with rhs: UInt16, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let lhs = virtualMachine.processor.registers.IX.value
		let sum = UInt32(lhs) + UInt32(rhs)
		let result = UInt16(truncatingIfNeeded: sum)

		virtualMachine.processor.registers.IX.value = result
		virtualMachine.processor.registers.F[.carry] = sum > 0xFFFF
		virtualMachine.processor.registers.F[.halfCarry] = ((lhs & 0x0FFF) + (rhs & 0x0FFF)) > 0x0FFF
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.bit5] = (result & 0x2000) != 0
		virtualMachine.processor.registers.F[.bit3] = (result & 0x0800) != 0
	}

	private func executeAddA(operand: UInt8, carryIn: Bool, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let accumulator = virtualMachine.processor.registers.A.value
		let carry = carryIn && virtualMachine.processor.registers.F[.carry] ? UInt16(1) : UInt16(0)
		let sum = UInt16(accumulator) + UInt16(operand) + carry
		let result = UInt8(truncatingIfNeeded: sum)

		virtualMachine.processor.registers.A.value = result
		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = ((accumulator & 0x0F) + (operand & 0x0F) + UInt8(carry)) > 0x0F
		virtualMachine.processor.registers.F[.bit3] = (result & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = ((~(accumulator ^ operand) & (accumulator ^ result)) & 0x80) != 0
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.carry] = sum > 0xFF
	}

	private func executeSubA(operand: UInt8, borrowIn: Bool, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let accumulator = virtualMachine.processor.registers.A.value
		let borrow = borrowIn && virtualMachine.processor.registers.F[.carry] ? UInt8(1) : UInt8(0)
		let result = accumulator &- operand &- borrow

		virtualMachine.processor.registers.A.value = result
		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = (accumulator & 0x0F) < ((operand & 0x0F) &+ borrow)
		virtualMachine.processor.registers.F[.bit3] = (result & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = (((accumulator ^ operand) & (accumulator ^ result)) & 0x80) != 0
		virtualMachine.processor.registers.F[.addSubtract] = true
		virtualMachine.processor.registers.F[.carry] = UInt16(accumulator) < (UInt16(operand) + UInt16(borrow))
	}

	private func executeLogicalA(result: UInt8, halfCarry: Bool, using virtualMachine: any Z80CompatibleVirtualMachine) {
		virtualMachine.processor.registers.A.value = result
		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = halfCarry
		virtualMachine.processor.registers.F[.bit3] = (result & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = result.nonzeroBitCount.isMultiple(of: 2)
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.carry] = false
	}

	private func executeCompareA(operand: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let accumulator = virtualMachine.processor.registers.A.value
		let result = accumulator &- operand

		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (operand & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = (accumulator & 0x0F) < (operand & 0x0F)
		virtualMachine.processor.registers.F[.bit3] = (operand & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = (((accumulator ^ operand) & (accumulator ^ result)) & 0x80) != 0
		virtualMachine.processor.registers.F[.addSubtract] = true
		virtualMachine.processor.registers.F[.carry] = accumulator < operand
	}
}
