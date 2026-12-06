//
//  IYOpcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

extension IYOpcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) throws -> Int {
		switch self {
			case .ADD_IY_BC:
				executeAddIY(with: virtualMachine.processor.registers.BC.value, using: virtualMachine)
				return 15
			case .ADD_IY_DE:
				executeAddIY(with: virtualMachine.processor.registers.DE.value, using: virtualMachine)
				return 15
			case .LD_IY_nn(let immediate):
				virtualMachine.processor.registers.IY.value = immediate
				return 14
			case .LD_$nn_IY(let address):
				virtualMachine.memory.write(value: virtualMachine.processor.registers.IY.value, to: address)
				return 20
			case .INC_IY:
				virtualMachine.processor.registers.IY.value &+= 1
				return 10
			case .INC_IYH:
				let original = indexHigh(using: virtualMachine)
				let result = original &+ 1
				setIndexHigh(result, using: virtualMachine)
				updateIncrementFlags(original: original, result: result, using: virtualMachine)
				return 8
			case .DEC_IYH:
				let original = indexHigh(using: virtualMachine)
				let result = original &- 1
				setIndexHigh(result, using: virtualMachine)
				updateDecrementFlags(original: original, result: result, using: virtualMachine)
				return 8
			case .LD_IYH_n(let immediate):
				setIndexHigh(immediate, using: virtualMachine)
				return 11
			case .ADD_IY_IY:
				executeAddIY(with: virtualMachine.processor.registers.IY.value, using: virtualMachine)
				return 15
			case .LD_IY_$nn(let address):
				let value: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: address)
				virtualMachine.processor.registers.IY.value = value
				return 20
			case .DEC_IY:
				virtualMachine.processor.registers.IY.value &-= 1
				return 10
			case .INC_IYL:
				let original = indexLow(using: virtualMachine)
				let result = original &+ 1
				setIndexLow(result, using: virtualMachine)
				updateIncrementFlags(original: original, result: result, using: virtualMachine)
				return 8
			case .DEC_IYL:
				let original = indexLow(using: virtualMachine)
				let result = original &- 1
				setIndexLow(result, using: virtualMachine)
				updateDecrementFlags(original: original, result: result, using: virtualMachine)
				return 8
			case .LD_IYL_n(let immediate):
				setIndexLow(immediate, using: virtualMachine)
				return 11
			case .INC_$IY_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				let original = virtualMachine.memory.read(address)
				let result = original &+ 1
				virtualMachine.memory.write(address, result)
				updateIncrementFlags(original: original, result: result, using: virtualMachine)
				return 23
			case .DEC_$IY_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				let original = virtualMachine.memory.read(address)
				let result = original &- 1
				virtualMachine.memory.write(address, result)
				updateDecrementFlags(original: original, result: result, using: virtualMachine)
				return 23
			case .LD_$IY_d_n(let displacement, let immediate):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.memory.write(address, immediate)
				return 19
			case .ADD_IY_SP:
				executeAddIY(with: virtualMachine.processor.registers.SP.value, using: virtualMachine)
				return 15
			case .LD_B_IYH:
				virtualMachine.processor.registers.B.value = indexHigh(using: virtualMachine)
				return 8
			case .LD_B_IYL:
				virtualMachine.processor.registers.B.value = indexLow(using: virtualMachine)
				return 8
			case .LD_B_$IY_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.processor.registers.B.value = virtualMachine.memory.read(address)
				return 19
			case .LD_C_IYH:
				virtualMachine.processor.registers.C.value = indexHigh(using: virtualMachine)
				return 8
			case .LD_C_IYL:
				virtualMachine.processor.registers.C.value = indexLow(using: virtualMachine)
				return 8
			case .LD_C_$IY_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.processor.registers.C.value = virtualMachine.memory.read(address)
				return 19
			case .LD_D_IYH:
				virtualMachine.processor.registers.D.value = indexHigh(using: virtualMachine)
				return 8
			case .LD_D_IYL:
				virtualMachine.processor.registers.D.value = indexLow(using: virtualMachine)
				return 8
			case .LD_D_$IY_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.processor.registers.D.value = virtualMachine.memory.read(address)
				return 19
			case .LD_E_IYH:
				virtualMachine.processor.registers.E.value = indexHigh(using: virtualMachine)
				return 8
			case .LD_E_IYL:
				virtualMachine.processor.registers.E.value = indexLow(using: virtualMachine)
				return 8
			case .LD_E_$IY_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.processor.registers.E.value = virtualMachine.memory.read(address)
				return 19
			case .LD_IYH_B:
				setIndexHigh(virtualMachine.processor.registers.B.value, using: virtualMachine)
				return 8
			case .LD_IYH_C:
				setIndexHigh(virtualMachine.processor.registers.C.value, using: virtualMachine)
				return 8
			case .LD_IYH_D:
				setIndexHigh(virtualMachine.processor.registers.D.value, using: virtualMachine)
				return 8
			case .LD_IYH_E:
				setIndexHigh(virtualMachine.processor.registers.E.value, using: virtualMachine)
				return 8
			case .LD_IYH_IYH:
				return 8
			case .LD_IYH_IYL:
				setIndexHigh(indexLow(using: virtualMachine), using: virtualMachine)
				return 8
			case .LD_H_$IY_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.processor.registers.H.value = virtualMachine.memory.read(address)
				return 19
			case .LD_IYH_A:
				setIndexHigh(virtualMachine.processor.registers.A.value, using: virtualMachine)
				return 8
			case .LD_IYL_B:
				setIndexLow(virtualMachine.processor.registers.B.value, using: virtualMachine)
				return 8
			case .LD_IYL_C:
				setIndexLow(virtualMachine.processor.registers.C.value, using: virtualMachine)
				return 8
			case .LD_IYL_D:
				setIndexLow(virtualMachine.processor.registers.D.value, using: virtualMachine)
				return 8
			case .LD_IYL_E:
				setIndexLow(virtualMachine.processor.registers.E.value, using: virtualMachine)
				return 8
			case .LD_IYL_IYH:
				setIndexLow(indexHigh(using: virtualMachine), using: virtualMachine)
				return 8
			case .LD_IYL_IYL:
				return 8
			case .LD_L_$IY_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.processor.registers.L.value = virtualMachine.memory.read(address)
				return 19
			case .LD_IYL_A:
				setIndexLow(virtualMachine.processor.registers.A.value, using: virtualMachine)
				return 8
			case .LD_$IY_d_B(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.B.value)
				return 19
			case .LD_$IY_d_C(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.C.value)
				return 19
			case .LD_$IY_d_D(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.D.value)
				return 19
			case .LD_$IY_d_E(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.E.value)
				return 19
			case .LD_$IY_d_H(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.H.value)
				return 19
			case .LD_$IY_d_L(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.L.value)
				return 19
			case .LD_$IY_d_A(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.memory.write(address, virtualMachine.processor.registers.A.value)
				return 19
			case .LD_A_IYH:
				virtualMachine.processor.registers.A.value = indexHigh(using: virtualMachine)
				return 8
			case .LD_A_IYL:
				virtualMachine.processor.registers.A.value = indexLow(using: virtualMachine)
				return 8
			case .LD_A_$IY_d(let displacement):
				let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
				virtualMachine.processor.registers.A.value = virtualMachine.memory.read(address)
				return 19
			case .ADD_A_IYH:
				executeAddA(operand: indexHigh(using: virtualMachine), carryIn: false, using: virtualMachine)
				return 8
			case .ADD_A_IYL:
				executeAddA(operand: indexLow(using: virtualMachine), carryIn: false, using: virtualMachine)
				return 8
			case .ADD_A_$IY_d(let displacement):
				executeAddA(operand: readIndexedByte(displacement: displacement, using: virtualMachine), carryIn: false, using: virtualMachine)
				return 19
			case .ADC_A_IYH:
				executeAddA(operand: indexHigh(using: virtualMachine), carryIn: true, using: virtualMachine)
				return 8
			case .ADC_A_IYL:
				executeAddA(operand: indexLow(using: virtualMachine), carryIn: true, using: virtualMachine)
				return 8
			case .ADC_A_$IY_d(let displacement):
				executeAddA(operand: readIndexedByte(displacement: displacement, using: virtualMachine), carryIn: true, using: virtualMachine)
				return 19
			case .SUB_IYH:
				executeSubA(operand: indexHigh(using: virtualMachine), borrowIn: false, using: virtualMachine)
				return 8
			case .SUB_IYL:
				executeSubA(operand: indexLow(using: virtualMachine), borrowIn: false, using: virtualMachine)
				return 8
			case .SUB_$IY_d(let displacement):
				executeSubA(operand: readIndexedByte(displacement: displacement, using: virtualMachine), borrowIn: false, using: virtualMachine)
				return 19
			case .SBC_A_IYH:
				executeSubA(operand: indexHigh(using: virtualMachine), borrowIn: true, using: virtualMachine)
				return 8
			case .SBC_A_IYL:
				executeSubA(operand: indexLow(using: virtualMachine), borrowIn: true, using: virtualMachine)
				return 8
			case .SBC_A_$IY_d(let displacement):
				executeSubA(operand: readIndexedByte(displacement: displacement, using: virtualMachine), borrowIn: true, using: virtualMachine)
				return 19
			case .AND_IYH:
				executeLogicalA(result: virtualMachine.processor.registers.A.value & indexHigh(using: virtualMachine), halfCarry: true, using: virtualMachine)
				return 8
			case .AND_IYL:
				executeLogicalA(result: virtualMachine.processor.registers.A.value & indexLow(using: virtualMachine), halfCarry: true, using: virtualMachine)
				return 8
			case .AND_$IY_d(let displacement):
				executeLogicalA(result: virtualMachine.processor.registers.A.value & readIndexedByte(displacement: displacement, using: virtualMachine), halfCarry: true, using: virtualMachine)
				return 19
			case .XOR_IYH:
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ indexHigh(using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 8
			case .XOR_IYL:
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ indexLow(using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 8
			case .XOR_$IY_d(let displacement):
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ readIndexedByte(displacement: displacement, using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 19
			case .OR_IYH:
				executeLogicalA(result: virtualMachine.processor.registers.A.value | indexHigh(using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 8
			case .OR_IYL:
				executeLogicalA(result: virtualMachine.processor.registers.A.value | indexLow(using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 8
			case .OR_$IY_d(let displacement):
				executeLogicalA(result: virtualMachine.processor.registers.A.value | readIndexedByte(displacement: displacement, using: virtualMachine), halfCarry: false, using: virtualMachine)
				return 19
			case .CP_IYH:
				executeCompareA(operand: indexHigh(using: virtualMachine), using: virtualMachine)
				return 8
			case .CP_IYL:
				executeCompareA(operand: indexLow(using: virtualMachine), using: virtualMachine)
				return 8
			case .CP_$IY_d(let displacement):
				executeCompareA(operand: readIndexedByte(displacement: displacement, using: virtualMachine), using: virtualMachine)
				return 19
			case .CB(let opcodes):
				return try opcodes.execute(using: virtualMachine)
			case .POP_IY:
				virtualMachine.processor.registers.IY.value = popStack16(from: virtualMachine)
				return 14
			case .EX_$SP_IY:
				let address = virtualMachine.processor.registers.SP.value
				let stackValue: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: address)
				virtualMachine.memory.write(value: virtualMachine.processor.registers.IY.value, to: address)
				virtualMachine.processor.registers.IY.value = stackValue
				return 23
			case .PUSH_IY:
				pushStack16(virtualMachine.processor.registers.IY.value, onto: virtualMachine)
				return 15
			case .JP_$IY:
				virtualMachine.processor.registers.PC.value = virtualMachine.processor.registers.IY.value
				return 8
			case .LD_SP_IY:
				virtualMachine.processor.registers.SP.value = virtualMachine.processor.registers.IY.value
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
		let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)
		return virtualMachine.memory.read(address)
	}

	private func indexHigh(using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		UInt8(truncatingIfNeeded: virtualMachine.processor.registers.IY.value >> 8)
	}

	private func indexLow(using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		UInt8(truncatingIfNeeded: virtualMachine.processor.registers.IY.value)
	}

	private func setIndexHigh(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let low = UInt16(indexLow(using: virtualMachine))
		virtualMachine.processor.registers.IY.value = (UInt16(value) << 8) | low
	}

	private func setIndexLow(_ value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let high = UInt16(indexHigh(using: virtualMachine)) << 8
		virtualMachine.processor.registers.IY.value = high | UInt16(value)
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

	private func executeAddIY(with rhs: UInt16, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let lhs = virtualMachine.processor.registers.IY.value
		let sum = UInt32(lhs) + UInt32(rhs)
		let result = UInt16(truncatingIfNeeded: sum)

		virtualMachine.processor.registers.IY.value = result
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
