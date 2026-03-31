//
//  BitOpcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

extension BitOpcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) throws -> Int {
		if case .unknown(byte: _) = self {
			throw Z80ExecutionError.unimplementedOpcode(opcode: "\(self)", programCounter: virtualMachine.processor.registers.PC.value)
		}

		guard let opcodeByte = bytes.first else {
			throw Z80ExecutionError.invalidOpcode(byte: 0x00, programCounter: virtualMachine.processor.registers.PC.value)
		}

		let group = BitOperationSupport.group(for: opcodeByte)
		let y = BitOperationSupport.operationY(for: opcodeByte)
		let z = BitOperationSupport.targetZ(for: opcodeByte)
		let target = BitOperationSupport.target(from: z)

		switch group {
			case 0x00:
				let value = readValue(from: target, using: virtualMachine)
				let result = BitOperationSupport.applyRotateShiftOperation(y, value: value, using: virtualMachine)
				writeValue(result, to: target, using: virtualMachine)
				return target == .memory ? 15 : 8

			case 0x01:
				let value = readValue(from: target, using: virtualMachine)
				let undocumentedSource: UInt8
				switch target {
					case .memory:
						undocumentedSource = UInt8(truncatingIfNeeded: virtualMachine.processor.registers.HL.value >> 8)
					case .register:
						undocumentedSource = value
				}
				BitOperationSupport.applyBitTest(
					bit: y,
					value: value,
					using: virtualMachine,
					undocumentedSource: undocumentedSource
				)
				return target == .memory ? 12 : 8

			case 0x02:
				let value = readValue(from: target, using: virtualMachine)
				let result = BitOperationSupport.applyReset(bit: y, value: value)
				writeValue(result, to: target, using: virtualMachine)
				return target == .memory ? 15 : 8

			case 0x03:
				let value = readValue(from: target, using: virtualMachine)
				let result = BitOperationSupport.applySet(bit: y, value: value)
				writeValue(result, to: target, using: virtualMachine)
				return target == .memory ? 15 : 8

			default:
				throw Z80ExecutionError.invalidOpcode(byte: opcodeByte, programCounter: virtualMachine.processor.registers.PC.value)
		}
	}

	private func readValue(from target: BitOperationTarget, using virtualMachine: any Z80CompatibleVirtualMachine) -> UInt8 {
		switch target {
			case .memory:
				return virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
			case .register(let code):
				return BitOperationSupport.readRegister(code: code, using: virtualMachine)
		}
	}

	private func writeValue(_ value: UInt8, to target: BitOperationTarget, using virtualMachine: any Z80CompatibleVirtualMachine) {
		switch target {
			case .memory:
				virtualMachine.memory.write(virtualMachine.processor.registers.HL.value, value)
			case .register(let code):
				BitOperationSupport.writeRegister(code: code, value: value, using: virtualMachine)
		}
	}
}
