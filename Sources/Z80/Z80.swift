//
//  Z80.swift
//  Z80
//
//  Created by Matt Cox on 11/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation // Measurement, for clockRate. The Phase 4 core takes a plain frequency.

/// A software implementation of the Z80 CPU.
///
/// It provides software emulation of all Z80 instructions and behaviours.
///
public final class Z80 {
	public enum InterruptMode: UInt8, Sendable {
		case mode0 = 0
		case mode1 = 1
		case mode2 = 2
	}

/// The maximum clock rate of the CPU.
///
/// 1 Hz is equal to one tick per second, and one tick is equal to one cycle
/// of the CPU. Most instructions take at least four cycles to execute, so
/// a clock rate of 3.5 MHz allows a maximum of 3,500,000 cycles per second,
/// or at most 875,000 CPU instructions per second.
///
	public let clockRate: Measurement<UnitFrequency>

/// A set of registers used for storing the run time state of the CPU,
/// including data, addresses, and status flags.
///
	public internal(set) var registers: Registers

/// Current CPU interrupt mode.
	public internal(set) var interruptMode: InterruptMode

/// Current value of IFF1.
	public internal(set) var maskableInterruptsEnabled: Bool

/// Current value of IFF2.
	public internal(set) var maskableInterruptsShadowEnabled: Bool

/// Countdown for deferred interrupt-enable semantics after EI.
	public internal(set) var deferredInterruptEnableSteps: Int

/// True while CPU is halted and waiting for an interrupt source.
	public internal(set) var isHalted: Bool

/// A latched maskable interrupt request sampled between instructions.
	public internal(set) var pendingMaskableInterrupt: Bool

/// Indicates whether the previous instruction modified flags.
	public internal(set) var flagsModifiedByPreviousInstruction: Bool

/// Initialize a new CPU for executing instructions.
///
/// - Parameters:
///   - clockRate: The clock rate of the CPU.
///
	public init(clockRate: Measurement<UnitFrequency> = Measurement<UnitFrequency>(value: 3.5, unit: .megahertz)) {
		self.registers = Registers()
		self.interruptMode = .mode0
		self.maskableInterruptsEnabled = false
		self.maskableInterruptsShadowEnabled = false
		self.deferredInterruptEnableSteps = 0
		self.isHalted = false
		self.pendingMaskableInterrupt = false
		self.flagsModifiedByPreviousInstruction = false
		self.clockRate = {
			let clockRateInMHz = clockRate.converted(to: .megahertz)
			if clockRateInMHz.value < 2.5 {
				return Measurement<UnitFrequency>(value: 2.5, unit: .megahertz)
			}
			else if clockRateInMHz.value > 8.0 {
				return Measurement<UnitFrequency>(value: 8.0, unit: .megahertz)
			}
			else {
				return clockRateInMHz
			}
		}()
	}
}

extension Z80.InterruptMode: Codable {

}

extension Z80: Resettable {
	public func reset() {
		registers.reset()
		interruptMode = .mode0
		maskableInterruptsEnabled = false
		maskableInterruptsShadowEnabled = false
		deferredInterruptEnableSteps = 0
		isHalted = false
		pendingMaskableInterrupt = false
		flagsModifiedByPreviousInstruction = false
	}
}

public extension Z80 {
	struct State: Sendable, Codable {
		let registers: Registers
		let interruptMode: InterruptMode
		let maskableInterruptsEnabled: Bool
		let maskableInterruptsShadowEnabled: Bool
		let deferredInterruptEnableSteps: Int
		let isHalted: Bool
		let pendingMaskableInterrupt: Bool
		let flagsModifiedByPreviousInstruction: Bool
	}

	struct TrapContext: Sendable {
		public let programCounter: UInt16
		public let stackPointer: UInt16
		public let expectedFlag: UInt8
		public let destinationAddress: UInt16
		public let requestedLength: UInt16
		public let carrySet: Bool

		public init(
			programCounter: UInt16,
			stackPointer: UInt16,
			expectedFlag: UInt8,
			destinationAddress: UInt16,
			requestedLength: UInt16,
			carrySet: Bool
		) {
			self.programCounter = programCounter
			self.stackPointer = stackPointer
			self.expectedFlag = expectedFlag
			self.destinationAddress = destinationAddress
			self.requestedLength = requestedLength
			self.carrySet = carrySet
		}
	}

	func makeState() -> State {
		State(
			registers: registers,
			interruptMode: interruptMode,
			maskableInterruptsEnabled: maskableInterruptsEnabled,
			maskableInterruptsShadowEnabled: maskableInterruptsShadowEnabled,
			deferredInterruptEnableSteps: deferredInterruptEnableSteps,
			isHalted: isHalted,
			pendingMaskableInterrupt: pendingMaskableInterrupt,
			flagsModifiedByPreviousInstruction: flagsModifiedByPreviousInstruction
		)
	}

	func restore(state: State) {
		registers = state.registers
		interruptMode = state.interruptMode
		maskableInterruptsEnabled = state.maskableInterruptsEnabled
		maskableInterruptsShadowEnabled = state.maskableInterruptsShadowEnabled
		deferredInterruptEnableSteps = state.deferredInterruptEnableSteps
		isHalted = state.isHalted
		pendingMaskableInterrupt = state.pendingMaskableInterrupt
		flagsModifiedByPreviousInstruction = state.flagsModifiedByPreviousInstruction
	}

	func makeTrapContext() -> TrapContext {
		TrapContext(
			programCounter: registers.PC.value,
			stackPointer: registers.SP.value,
			expectedFlag: registers.A.value,
			destinationAddress: registers.IX.value,
			requestedLength: registers.DE.value,
			carrySet: registers.F[.carry]
		)
	}

	func installTrapContext(_ context: TrapContext) {
		registers.PC.value = context.programCounter
		registers.SP.value = context.stackPointer
		registers.A.value = context.expectedFlag
		registers.IX.value = context.destinationAddress
		registers.DE.value = context.requestedLength
		registers.F[.carry] = context.carrySet
	}

	func applyFastTapeLoadTrapResult(success: Bool, bytesTransferred: UInt16, returnAddress: UInt16) {
		registers.IX.value &+= bytesTransferred
		registers.DE.value = registers.DE.value &- bytesTransferred
		registers.SP.value &+= 2
		registers.PC.value = returnAddress
		registers.A.value = success ? 0x00 : 0xFF
		registers.F[.carry] = success
		registers.F[.zero] = !success
		registers.F[.addSubtract] = false
		isHalted = false
	}

	func requestMaskableInterrupt() {
		pendingMaskableInterrupt = true
	}

	func clearMaskableInterruptRequest() {
		pendingMaskableInterrupt = false
	}

/// Executes one instruction using the provided virtual machine and returns
/// the number of cycles consumed by that instruction.
	func step(using virtualMachine: any Z80CompatibleVirtualMachine) throws -> Int {
		if deferredInterruptEnableSteps > 0 {
			deferredInterruptEnableSteps -= 1
			if deferredInterruptEnableSteps == 0 {
				maskableInterruptsEnabled = true
				maskableInterruptsShadowEnabled = true
			}
		}

		if pendingMaskableInterrupt && maskableInterruptsEnabled {
			incrementRefreshRegister()
			pendingMaskableInterrupt = false
			flagsModifiedByPreviousInstruction = false
			return serviceMaskableInterrupt(using: virtualMachine)
		}

		if isHalted {
			incrementRefreshRegister()
			flagsModifiedByPreviousInstruction = false
			return 4
		}

		let pc = virtualMachine.processor.registers.PC.value
		
		var offset = 0
		let opcode = Opcode(from: opcodeWindow(from: virtualMachine.memory, at: pc), offset: &offset)
		incrementRefreshRegister(times: refreshIncrementCount(for: opcode))
		if case .unknown(let byte) = opcode {
			throw Z80ExecutionError.invalidOpcode(byte: byte, programCounter: pc)
		}
		
		virtualMachine.processor.registers.PC.value &+= UInt16(offset)
		let flagsBefore = virtualMachine.processor.registers.F.rawValue
		let cycles = try opcode.execute(using: virtualMachine)
		let flagsAfter = virtualMachine.processor.registers.F.rawValue
		flagsModifiedByPreviousInstruction = flagsAfter != flagsBefore
		return cycles
	}
	
	/// The four bytes at `address`: enough to decode any Z80 instruction.
	private func opcodeWindow(from memory: any Z80CompatibleMemoryBus, at address: UInt16) -> OpcodeWindow {
		OpcodeWindow(
			memory.read(address),
			memory.read(address &+ 1),
			memory.read(address &+ 2),
			memory.read(address &+ 3)
		)
	}

	private func serviceMaskableInterrupt(using virtualMachine: any Z80CompatibleVirtualMachine) -> Int {
		maskableInterruptsEnabled = false
		maskableInterruptsShadowEnabled = false
		isHalted = false

		let returnAddress = virtualMachine.processor.registers.PC.value
		virtualMachine.processor.registers.SP.value &-= 2
		virtualMachine.memory.write(value: returnAddress, to: virtualMachine.processor.registers.SP.value)

		switch interruptMode {
			case .mode0, .mode1:
				virtualMachine.processor.registers.PC.value = 0x0038
				return 13
			case .mode2:
				let vectorAddress = (UInt16(virtualMachine.processor.registers.I.value) << 8) | 0x00FF
				let target: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: vectorAddress)
				virtualMachine.processor.registers.PC.value = target
				return 19
		}
	}

	private func refreshIncrementCount(for opcode: Opcode) -> Int {
		switch opcode {
			case .CB, .ED, .DD, .FD:
				return 2
			default:
				return 1
		}
	}

	/// Advances the 7-bit refresh counter in R, leaving bit 7 alone (only
	/// `LD R,A` changes bit 7).
	private func incrementRefreshRegister(times: Int = 1) {
		guard times > 0 else {
			return
		}
		let current = registers.R.value
		let incremented = (current &+ UInt8(truncatingIfNeeded: times)) & 0x7F
		registers.R.value = (current & 0x80) | incremented
	}
}
