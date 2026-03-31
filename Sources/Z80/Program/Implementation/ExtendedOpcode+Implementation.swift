//
//  ExtendedOpcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

extension ExtendedOpcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) throws -> Int {
		switch self {
			case .IN_B_$C:
				let value = virtualMachine.ports.read(portAddress(using: virtualMachine))
				virtualMachine.processor.registers.B.value = value
				updateInputFlags(with: value, using: virtualMachine)
				return 12
			case .OUT_$C_B:
				virtualMachine.ports.write(portAddress(using: virtualMachine), virtualMachine.processor.registers.B.value)
				return 12
			case .SBC_HL_BC:
				executeSbcHL(with: virtualMachine.processor.registers.BC.value, using: virtualMachine)
				return 15
			case .LD_$nn_BC(let address):
				virtualMachine.memory.write(value: virtualMachine.processor.registers.BC.value, to: address)
				return 20
			case .NEG:
				executeNeg(using: virtualMachine)
				return 8
			case .RETN:
				virtualMachine.processor.registers.PC.value = popStack16(from: virtualMachine)
				virtualMachine.processor.maskableInterruptsEnabled = virtualMachine.processor.maskableInterruptsShadowEnabled
				virtualMachine.processor.isHalted = false
				return 14
			case .IM_0:
				virtualMachine.processor.interruptMode = .mode0
				return 8
			case .LD_I_A:
				virtualMachine.processor.registers.I = virtualMachine.processor.registers.A
				return 9
			case .IN_C_$C:
				let value = virtualMachine.ports.read(portAddress(using: virtualMachine))
				virtualMachine.processor.registers.C.value = value
				updateInputFlags(with: value, using: virtualMachine)
				return 12
			case .OUT_$C_C:
				virtualMachine.ports.write(portAddress(using: virtualMachine), virtualMachine.processor.registers.C.value)
				return 12
			case .ADC_HL_BC:
				executeAdcHL(with: virtualMachine.processor.registers.BC.value, using: virtualMachine)
				return 15
			case .LD_BC_$nn(let address):
				let value: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: address)
				virtualMachine.processor.registers.BC.value = value
				return 20
			case .RETI:
				virtualMachine.processor.registers.PC.value = popStack16(from: virtualMachine)
				virtualMachine.processor.maskableInterruptsEnabled = virtualMachine.processor.maskableInterruptsShadowEnabled
				virtualMachine.processor.isHalted = false
				return 14
			case .LD_R_A:
				virtualMachine.processor.registers.R = virtualMachine.processor.registers.A
				return 9
			case .IN_D_$C:
				let value = virtualMachine.ports.read(portAddress(using: virtualMachine))
				virtualMachine.processor.registers.D.value = value
				updateInputFlags(with: value, using: virtualMachine)
				return 12
			case .OUT_$C_D:
				virtualMachine.ports.write(portAddress(using: virtualMachine), virtualMachine.processor.registers.D.value)
				return 12
			case .SBC_HL_DE:
				executeSbcHL(with: virtualMachine.processor.registers.DE.value, using: virtualMachine)
				return 15
			case .LD_$nn_DE(let address):
				virtualMachine.memory.write(value: virtualMachine.processor.registers.DE.value, to: address)
				return 20
			case .IM_1:
				virtualMachine.processor.interruptMode = .mode1
				return 8
			case .LD_A_I:
				let value = virtualMachine.processor.registers.I.value
				let carry = virtualMachine.processor.registers.F[.carry]
				virtualMachine.processor.registers.A.value = value
				virtualMachine.processor.registers.F[.sign] = (value & 0x80) != 0
				virtualMachine.processor.registers.F[.zero] = value == 0
				virtualMachine.processor.registers.F[.bit5] = (value & 0x20) != 0
				virtualMachine.processor.registers.F[.halfCarry] = false
				virtualMachine.processor.registers.F[.bit3] = (value & 0x08) != 0
				virtualMachine.processor.registers.F[.parityOverflow] = virtualMachine.processor.maskableInterruptsShadowEnabled
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.carry] = carry
				return 9
			case .IN_E_$C:
				let value = virtualMachine.ports.read(portAddress(using: virtualMachine))
				virtualMachine.processor.registers.E.value = value
				updateInputFlags(with: value, using: virtualMachine)
				return 12
			case .OUT_$C_E:
				virtualMachine.ports.write(portAddress(using: virtualMachine), virtualMachine.processor.registers.E.value)
				return 12
			case .ADC_HL_DE:
				executeAdcHL(with: virtualMachine.processor.registers.DE.value, using: virtualMachine)
				return 15
			case .LD_DE_$nn(let address):
				let value: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: address)
				virtualMachine.processor.registers.DE.value = value
				return 20
			case .IM_2:
				virtualMachine.processor.interruptMode = .mode2
				return 8
			case .LD_A_R:
				let value = virtualMachine.processor.registers.R.value
				let carry = virtualMachine.processor.registers.F[.carry]
				virtualMachine.processor.registers.A.value = value
				virtualMachine.processor.registers.F[.sign] = (value & 0x80) != 0
				virtualMachine.processor.registers.F[.zero] = value == 0
				virtualMachine.processor.registers.F[.bit5] = (value & 0x20) != 0
				virtualMachine.processor.registers.F[.halfCarry] = false
				virtualMachine.processor.registers.F[.bit3] = (value & 0x08) != 0
				virtualMachine.processor.registers.F[.parityOverflow] = virtualMachine.processor.maskableInterruptsShadowEnabled
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.carry] = carry
				return 9
			case .IN_H_$C:
				let value = virtualMachine.ports.read(portAddress(using: virtualMachine))
				virtualMachine.processor.registers.H.value = value
				updateInputFlags(with: value, using: virtualMachine)
				return 12
			case .OUT_$C_H:
				virtualMachine.ports.write(portAddress(using: virtualMachine), virtualMachine.processor.registers.H.value)
				return 12
			case .SBC_HL_HL:
				executeSbcHL(with: virtualMachine.processor.registers.HL.value, using: virtualMachine)
				return 15
			case .LD_$nn_HL(let address):
				virtualMachine.memory.write(value: virtualMachine.processor.registers.HL.value, to: address)
				return 20
			case .RRD:
				executeRRD(using: virtualMachine)
				return 18
			case .IN_L_$C:
				let value = virtualMachine.ports.read(portAddress(using: virtualMachine))
				virtualMachine.processor.registers.L.value = value
				updateInputFlags(with: value, using: virtualMachine)
				return 12
			case .OUT_$C_L:
				virtualMachine.ports.write(portAddress(using: virtualMachine), virtualMachine.processor.registers.L.value)
				return 12
			case .ADC_HL_HL:
				executeAdcHL(with: virtualMachine.processor.registers.HL.value, using: virtualMachine)
				return 15
			case .LD_HL_$nn(let address):
				let value: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: address)
				virtualMachine.processor.registers.HL.value = value
				return 20
			case .RLD:
				executeRLD(using: virtualMachine)
				return 18
			case .IN_$C:
				let value = virtualMachine.ports.read(portAddress(using: virtualMachine))
				updateInputFlags(with: value, using: virtualMachine)
				return 12
			case .OUT_$C_0:
				virtualMachine.ports.write(portAddress(using: virtualMachine), 0x00)
				return 12
			case .SBC_HL_SP:
				executeSbcHL(with: virtualMachine.processor.registers.SP.value, using: virtualMachine)
				return 15
			case .LD_$nn_SP(let address):
				virtualMachine.memory.write(value: virtualMachine.processor.registers.SP.value, to: address)
				return 20
			case .IN_A_$C:
				let value = virtualMachine.ports.read(portAddress(using: virtualMachine))
				virtualMachine.processor.registers.A.value = value
				updateInputFlags(with: value, using: virtualMachine)
				return 12
			case .OUT_$C_A:
				virtualMachine.ports.write(portAddress(using: virtualMachine), virtualMachine.processor.registers.A.value)
				return 12
			case .ADC_HL_SP:
				executeAdcHL(with: virtualMachine.processor.registers.SP.value, using: virtualMachine)
				return 15
			case .LD_SP_$nn(let address):
				let value: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: address)
				virtualMachine.processor.registers.SP.value = value
				return 20
			case .LDI:
				return executeBlockTransfer(direction: 1, repeatUntilBCZero: false, using: virtualMachine)
			case .CPI:
				return executeBlockCompare(direction: 1, repeatUntilMatchOrBCZero: false, using: virtualMachine)
			case .INI:
				return executeBlockInput(direction: 1, repeatUntilBZero: false, using: virtualMachine)
			case .OUTI:
				return executeBlockOutput(direction: 1, repeatUntilBZero: false, using: virtualMachine)
			case .LDD:
				return executeBlockTransfer(direction: -1, repeatUntilBCZero: false, using: virtualMachine)
			case .CPD:
				return executeBlockCompare(direction: -1, repeatUntilMatchOrBCZero: false, using: virtualMachine)
			case .IND:
				return executeBlockInput(direction: -1, repeatUntilBZero: false, using: virtualMachine)
			case .OUTD:
				return executeBlockOutput(direction: -1, repeatUntilBZero: false, using: virtualMachine)
			case .LDIR:
				return executeBlockTransfer(direction: 1, repeatUntilBCZero: true, using: virtualMachine)
			case .CPIR:
				return executeBlockCompare(direction: 1, repeatUntilMatchOrBCZero: true, using: virtualMachine)
			case .INIR:
				return executeBlockInput(direction: 1, repeatUntilBZero: true, using: virtualMachine)
			case .OTIR:
				return executeBlockOutput(direction: 1, repeatUntilBZero: true, using: virtualMachine)
			case .LDDR:
				return executeBlockTransfer(direction: -1, repeatUntilBCZero: true, using: virtualMachine)
			case .CPDR:
				return executeBlockCompare(direction: -1, repeatUntilMatchOrBCZero: true, using: virtualMachine)
			case .INDR:
				return executeBlockInput(direction: -1, repeatUntilBZero: true, using: virtualMachine)
			case .OTDR:
				return executeBlockOutput(direction: -1, repeatUntilBZero: true, using: virtualMachine)
			case .unknown:
				// Undefined ED-prefixed opcodes behave as NOP on real Z80s.
				return 8
		}
	}

	private func popStack16(from virtualMachine: any Z80CompatibleVirtualMachine) -> UInt16 {
		let value: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: virtualMachine.processor.registers.SP.value)
		virtualMachine.processor.registers.SP.value &+= 2
		return value
	}

	private func executeSbcHL(with rhs: UInt16, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let lhs = virtualMachine.processor.registers.HL.value
		let carry = virtualMachine.processor.registers.F[.carry] ? UInt32(1) : UInt32(0)
		let rhsWithCarry = UInt32(rhs) + carry
		let result = lhs &- UInt16(truncatingIfNeeded: rhsWithCarry)
		let signedOverflow = (((lhs ^ rhs) & (lhs ^ result)) & 0x8000) != 0

		virtualMachine.processor.registers.HL.value = result
		virtualMachine.processor.registers.F[.sign] = (result & 0x8000) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x2000) != 0
		virtualMachine.processor.registers.F[.halfCarry] = (lhs & 0x0FFF) < ((rhs & 0x0FFF) &+ UInt16(carry))
		virtualMachine.processor.registers.F[.bit3] = (result & 0x0800) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = signedOverflow
		virtualMachine.processor.registers.F[.addSubtract] = true
		virtualMachine.processor.registers.F[.carry] = UInt32(lhs) < rhsWithCarry
	}

	private func executeAdcHL(with rhs: UInt16, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let lhs = virtualMachine.processor.registers.HL.value
		let carry = virtualMachine.processor.registers.F[.carry] ? UInt32(1) : UInt32(0)
		let sum = UInt32(lhs) + UInt32(rhs) + carry
		let result = UInt16(truncatingIfNeeded: sum)
		let signedOverflow = ((~(lhs ^ rhs) & (lhs ^ result)) & 0x8000) != 0

		virtualMachine.processor.registers.HL.value = result
		virtualMachine.processor.registers.F[.sign] = (result & 0x8000) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x2000) != 0
		virtualMachine.processor.registers.F[.halfCarry] = ((lhs & 0x0FFF) + (rhs & 0x0FFF) + UInt16(carry)) > 0x0FFF
		virtualMachine.processor.registers.F[.bit3] = (result & 0x0800) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = signedOverflow
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.carry] = sum > 0xFFFF
	}

	private func executeBlockTransfer(
		direction: Int,
		repeatUntilBCZero: Bool,
		using virtualMachine: any Z80CompatibleVirtualMachine
	) -> Int {
		let source = virtualMachine.processor.registers.HL.value
		let destination = virtualMachine.processor.registers.DE.value
		let transferred = virtualMachine.memory.read(source)
		virtualMachine.memory.write(destination, transferred)

		if direction > 0 {
			virtualMachine.processor.registers.HL.value &+= 1
			virtualMachine.processor.registers.DE.value &+= 1
		}
		else {
			virtualMachine.processor.registers.HL.value &-= 1
			virtualMachine.processor.registers.DE.value &-= 1
		}

		virtualMachine.processor.registers.BC.value &-= 1

		let sum = virtualMachine.processor.registers.A.value &+ transferred
		virtualMachine.processor.registers.F[.halfCarry] = false
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.parityOverflow] = virtualMachine.processor.registers.BC.value != 0
		virtualMachine.processor.registers.F[.bit3] = (sum & 0x08) != 0
		// For LDI/LDD, undocumented F5 comes from bit 1 of A + transferred.
		virtualMachine.processor.registers.F[.bit5] = (sum & 0x02) != 0

		if repeatUntilBCZero && virtualMachine.processor.registers.BC.value != 0 {
			virtualMachine.processor.registers.PC.value &-= 2
			let pcHigh = UInt8(truncatingIfNeeded: virtualMachine.processor.registers.PC.value >> 8)
			virtualMachine.processor.registers.F[.bit5] = (pcHigh & 0x20) != 0
			virtualMachine.processor.registers.F[.bit3] = (pcHigh & 0x08) != 0
			return 21
		}

		return 16
	}

	private func portAddress(using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt16 {
		virtualMachine.processor.registers.BC.value
	}

	private func updateInputFlags(with value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let carry = virtualMachine.processor.registers.F[.carry]
		virtualMachine.processor.registers.F[.sign] = (value & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = value == 0
		virtualMachine.processor.registers.F[.bit5] = (value & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = false
		virtualMachine.processor.registers.F[.bit3] = (value & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = value.nonzeroBitCount.isMultiple(of: 2)
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.carry] = carry
	}

	private func executeNeg(using virtualMachine: any Z80CompatibleVirtualMachine) {
		let accumulator = virtualMachine.processor.registers.A.value
		let result = UInt8(0) &- accumulator

		virtualMachine.processor.registers.A.value = result
		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = (accumulator & 0x0F) != 0
		virtualMachine.processor.registers.F[.bit3] = (result & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = accumulator == 0x80
		virtualMachine.processor.registers.F[.addSubtract] = true
		virtualMachine.processor.registers.F[.carry] = accumulator != 0
	}

	private func executeRLD(using virtualMachine: any Z80CompatibleVirtualMachine) {
		let address = virtualMachine.processor.registers.HL.value
		let memoryValue = virtualMachine.memory.read(address)
		let accumulator = virtualMachine.processor.registers.A.value
		let carry = virtualMachine.processor.registers.F[.carry]

		let updatedMemory = (memoryValue << 4) | (accumulator & 0x0F)
		let updatedAccumulator = (accumulator & 0xF0) | (memoryValue >> 4)

		virtualMachine.memory.write(address, updatedMemory)
		virtualMachine.processor.registers.A.value = updatedAccumulator
		updateAccumulatorFromDecimalRotateFlags(updatedAccumulator, carry: carry, using: virtualMachine)
	}

	private func executeRRD(using virtualMachine: any Z80CompatibleVirtualMachine) {
		let address = virtualMachine.processor.registers.HL.value
		let memoryValue = virtualMachine.memory.read(address)
		let accumulator = virtualMachine.processor.registers.A.value
		let carry = virtualMachine.processor.registers.F[.carry]

		let updatedMemory = ((accumulator & 0x0F) << 4) | (memoryValue >> 4)
		let updatedAccumulator = (accumulator & 0xF0) | (memoryValue & 0x0F)

		virtualMachine.memory.write(address, updatedMemory)
		virtualMachine.processor.registers.A.value = updatedAccumulator
		updateAccumulatorFromDecimalRotateFlags(updatedAccumulator, carry: carry, using: virtualMachine)
	}

	private func updateAccumulatorFromDecimalRotateFlags(
		_ accumulator: UInt8,
		carry: Bool,
		using virtualMachine: any Z80CompatibleVirtualMachine
	) {
		virtualMachine.processor.registers.F[.sign] = (accumulator & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = accumulator == 0
		virtualMachine.processor.registers.F[.bit5] = (accumulator & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = false
		virtualMachine.processor.registers.F[.bit3] = (accumulator & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = accumulator.nonzeroBitCount.isMultiple(of: 2)
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.carry] = carry
	}

	private func executeBlockCompare(
		direction: Int,
		repeatUntilMatchOrBCZero: Bool,
		using virtualMachine: any Z80CompatibleVirtualMachine
	) -> Int {
		let comparedValue = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
		let accumulator = virtualMachine.processor.registers.A.value
		let result = accumulator &- comparedValue
		let halfBorrow = (accumulator & 0x0F) < (comparedValue & 0x0F)
		let carry = virtualMachine.processor.registers.F[.carry]

		if direction > 0 {
			virtualMachine.processor.registers.HL.value &+= 1
		}
		else {
			virtualMachine.processor.registers.HL.value &-= 1
		}
		virtualMachine.processor.registers.BC.value &-= 1

		let adjusted = result &- (halfBorrow ? 1 : 0)
		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		// For CPI/CPD/CPIR/CPDR, undocumented F5 comes from bit 1 of the
		// adjusted subtraction result, while F3 comes from bit 3.
		virtualMachine.processor.registers.F[.bit5] = (adjusted & 0x02) != 0
		virtualMachine.processor.registers.F[.halfCarry] = halfBorrow
		virtualMachine.processor.registers.F[.bit3] = (adjusted & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = virtualMachine.processor.registers.BC.value != 0
		virtualMachine.processor.registers.F[.addSubtract] = true
		virtualMachine.processor.registers.F[.carry] = carry

		if repeatUntilMatchOrBCZero
			&& virtualMachine.processor.registers.BC.value != 0
			&& result != 0 {
			virtualMachine.processor.registers.PC.value &-= 2
			let pcHigh = UInt8(truncatingIfNeeded: virtualMachine.processor.registers.PC.value >> 8)
			virtualMachine.processor.registers.F[.bit5] = (pcHigh & 0x20) != 0
			virtualMachine.processor.registers.F[.bit3] = (pcHigh & 0x08) != 0
			return 21
		}

		return 16
	}

	private func executeBlockInput(
		direction: Int,
		repeatUntilBZero: Bool,
		using virtualMachine: any Z80CompatibleVirtualMachine
	) -> Int {
		let transferred = virtualMachine.ports.read(portAddress(using: virtualMachine))
		virtualMachine.memory.write(virtualMachine.processor.registers.HL.value, transferred)
		virtualMachine.processor.registers.B.value &-= 1

		if direction > 0 {
			virtualMachine.processor.registers.HL.value &+= 1
		}
		else {
			virtualMachine.processor.registers.HL.value &-= 1
		}

		let repeatTaken = repeatUntilBZero && virtualMachine.processor.registers.B.value != 0
		if repeatTaken {
			virtualMachine.processor.registers.PC.value &-= 2
		}
		updateBlockIOFlags(
			transferredValue: transferred,
			direction: direction,
			isInput: true,
			repeatTaken: repeatTaken,
			using: virtualMachine
		)

		return repeatTaken ? 21 : 16
	}

	private func executeBlockOutput(
		direction: Int,
		repeatUntilBZero: Bool,
		using virtualMachine: any Z80CompatibleVirtualMachine
	) -> Int {
		let transferred = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
		virtualMachine.processor.registers.B.value &-= 1
		virtualMachine.ports.write(portAddress(using: virtualMachine), transferred)

		if direction > 0 {
			virtualMachine.processor.registers.HL.value &+= 1
		}
		else {
			virtualMachine.processor.registers.HL.value &-= 1
		}

		let repeatTaken = repeatUntilBZero && virtualMachine.processor.registers.B.value != 0
		if repeatTaken {
			virtualMachine.processor.registers.PC.value &-= 2
		}
		updateBlockIOFlags(
			transferredValue: transferred,
			direction: direction,
			isInput: false,
			repeatTaken: repeatTaken,
			using: virtualMachine
		)

		return repeatTaken ? 21 : 16
	}

	private func updateBlockIOFlags(
		transferredValue: UInt8,
		direction: Int,
		isInput: Bool,
		repeatTaken: Bool,
		using virtualMachine: any Z80CompatibleVirtualMachine
	) {
		let b = virtualMachine.processor.registers.B.value
		let secondaryOperand: UInt8
		if isInput {
			let c = virtualMachine.processor.registers.C.value
			secondaryOperand = direction > 0 ? c &+ 1 : c &- 1
		}
		else {
			secondaryOperand = virtualMachine.processor.registers.L.value
		}
		let sum = UInt16(transferredValue) &+ UInt16(secondaryOperand)
		let carry = sum > 0x00FF

		virtualMachine.processor.registers.F[.sign] = (b & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = b == 0
		if repeatTaken {
			let pcHigh = UInt8(truncatingIfNeeded: virtualMachine.processor.registers.PC.value >> 8)
			virtualMachine.processor.registers.F[.bit5] = (pcHigh & 0x20) != 0
			virtualMachine.processor.registers.F[.bit3] = (pcHigh & 0x08) != 0
		}
		else {
			virtualMachine.processor.registers.F[.bit5] = (b & 0x20) != 0
			virtualMachine.processor.registers.F[.bit3] = (b & 0x08) != 0
		}
		let nf = (transferredValue & 0x80) != 0
		if repeatTaken {
			let p = UInt8(truncatingIfNeeded: (sum & 0x0007) ^ UInt16(b))
			let parityInput: UInt8
			if carry {
				if nf {
					virtualMachine.processor.registers.F[.halfCarry] = (b & 0x0F) == 0x00
					parityInput = p ^ ((b &- 1) & 0x07)
				}
				else {
					virtualMachine.processor.registers.F[.halfCarry] = (b & 0x0F) == 0x0F
					parityInput = p ^ ((b &+ 1) & 0x07)
				}
			}
			else {
				virtualMachine.processor.registers.F[.halfCarry] = false
				parityInput = p ^ (b & 0x07)
			}
			virtualMachine.processor.registers.F[.parityOverflow] = parityInput.nonzeroBitCount.isMultiple(of: 2)
		}
		else {
			virtualMachine.processor.registers.F[.halfCarry] = carry
			let parityInput = UInt8(truncatingIfNeeded: (sum & 0x0007) ^ UInt16(b))
			virtualMachine.processor.registers.F[.parityOverflow] = parityInput.nonzeroBitCount.isMultiple(of: 2)
		}
		virtualMachine.processor.registers.F[.addSubtract] = nf
		virtualMachine.processor.registers.F[.carry] = carry
	}
}
