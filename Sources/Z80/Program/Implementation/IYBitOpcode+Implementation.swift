//
//  IYBitOpcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

extension IYBitOpcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) throws -> Int {
		if case .unknown(displacement: _, byte: _) = self {
			throw Z80ExecutionError.unimplementedOpcode(opcode: "\(self)", programCounter: virtualMachine.processor.registers.PC.value)
		}

		let encoded = bytes
		guard encoded.count == 2 else {
			throw Z80ExecutionError.invalidOpcode(byte: 0x00, programCounter: virtualMachine.processor.registers.PC.value)
		}

		let displacement = Int8(bitPattern: encoded[0])
		let opcodeByte = encoded[1]
		let group = BitOperationSupport.group(for: opcodeByte)
		let y = BitOperationSupport.operationY(for: opcodeByte)
		let z = BitOperationSupport.targetZ(for: opcodeByte)
		let address = indexedAddress(base: virtualMachine.processor.registers.IY.value, displacement: displacement)

		switch group {
			case 0x00:
				let value = virtualMachine.memory.read(address)
				let result = BitOperationSupport.applyRotateShiftOperation(y, value: value, using: virtualMachine)
				virtualMachine.memory.write(address, result)
				writeIndexedRegisterTarget(z: z, value: result, using: virtualMachine)
				return 23

			case 0x01:
				let value = virtualMachine.memory.read(address)
				let undocumentedSource = UInt8(truncatingIfNeeded: address >> 8)
				BitOperationSupport.applyBitTest(
					bit: y,
					value: value,
					using: virtualMachine,
					undocumentedSource: undocumentedSource
				)
				return 20

			case 0x02:
				let value = virtualMachine.memory.read(address)
				let result = BitOperationSupport.applyReset(bit: y, value: value)
				virtualMachine.memory.write(address, result)
				writeIndexedRegisterTarget(z: z, value: result, using: virtualMachine)
				return 23

			case 0x03:
				let value = virtualMachine.memory.read(address)
				let result = BitOperationSupport.applySet(bit: y, value: value)
				virtualMachine.memory.write(address, result)
				writeIndexedRegisterTarget(z: z, value: result, using: virtualMachine)
				return 23

			default:
				throw Z80ExecutionError.invalidOpcode(byte: opcodeByte, programCounter: virtualMachine.processor.registers.PC.value)
		}
	}

	private func indexedAddress(base: UInt16, displacement: Int8) -> UInt16 {
		base &+ UInt16(bitPattern: Int16(displacement))
	}

	private func writeIndexedRegisterTarget(z: UInt8, value: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) {
		if z == 0x06 {
			return
		}
		BitOperationSupport.writeRegister(code: z, value: value, using: virtualMachine)
	}
}
