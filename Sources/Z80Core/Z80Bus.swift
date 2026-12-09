//
//  Z80Bus.swift
//  Z80Core
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

/// Everything a ``Z80CPU`` is wired to: memory, I/O ports, wait states and
/// the interrupt controller.
///
/// A machine implements this once, as a struct, and passes it to
/// ``Z80CPU/step(_:)`` with `&`. The CPU is generic over the bus, so every
/// call below is resolved at compile time and inlined; requirements a
/// machine doesn't implement fall back to the defaults in the extension and
/// cost nothing.
///
/// ## Timing
///
/// The CPU counts T-states in ``Z80CPU/cycles``. Every call says which
/// T-state its machine cycle starts on (`at:`), so a machine can apply
/// contention or draw the screen up to the exact moment a byte is read or
/// written. The CPU adds the standard length of each cycle itself (4 for an
/// opcode fetch, 3 for a memory read or write, 4 for an I/O cycle); the bus
/// only adds *extra* T-states, through the `…WaitStates` requirements, which
/// are asked just before the cycle they delay.
///
/// Some instructions spend T-states with an address on the bus but no memory
/// access (`INC (HL)` spends one with `HL` there, `ADD HL,BC` seven with
/// `IR` there). These can be delayed too, on machines whose video hardware
/// shares memory with the CPU: the CPU asks ``internalWaitStates(_:at:from:)``
/// for a run of them, which by default asks ``memoryWaitStates(_:at:)``
/// before each.
///
public protocol Z80Bus {
/// Reads an opcode byte during an M1 cycle (4 T-states).
///
/// Defaults to ``read(_:at:)``.
///
/// - Parameters:
///   - address: The address, the CPU's PC.
///   - cycle: The T-state the cycle starts on.
///
/// - Returns: The opcode byte.
///
	mutating func fetchOpcode(_ address: UInt16, at cycle: Int) -> UInt8

/// Reads a byte of memory (3 T-states).
///
/// - Parameters:
///   - address: The address.
///   - cycle: The T-state the cycle starts on.
///
/// - Returns: The byte.
///
	mutating func read(_ address: UInt16, at cycle: Int) -> UInt8

/// Writes a byte of memory (3 T-states).
///
/// - Parameters:
///   - address: The address.
///   - value: The byte.
///   - cycle: The T-state the cycle starts on.
///
	mutating func write(_ address: UInt16, _ value: UInt8, at cycle: Int)

/// Reads an I/O port (4 T-states). The full 16-bit address is given: `IN
/// A,(n)` puts `A` on the high byte and `IN r,(C)` puts `B` there.
///
/// - Parameters:
///   - port: The full 16-bit port address.
///   - cycle: The T-state the cycle starts on.
///
/// - Returns: The byte the port reads.
///
	mutating func input(_ port: UInt16, at cycle: Int) -> UInt8

/// Writes an I/O port (4 T-states).
///
/// - Parameters:
///   - port: The full 16-bit port address.
///   - value: The byte.
///   - cycle: The T-state the cycle starts on.
///
	mutating func output(_ port: UInt16, _ value: UInt8, at cycle: Int)

/// Extra T-states before a memory cycle, or before one of an instruction's
/// internal T-states, that puts `address` on the bus starting at `cycle`.
///
/// This is where memory contention goes. Defaults to 0.
///
/// - Parameters:
///   - address: The address on the bus.
///   - cycle: The T-state the cycle, or internal T-state, starts on.
///
/// - Returns: The extra T-states.
///
	mutating func memoryWaitStates(_ address: UInt16, at cycle: Int) -> Int

/// Extra T-states before an M1 cycle at `address`.
///
/// Defaults to ``memoryWaitStates(_:at:)``. Machines that add a wait state
/// to every M1 cycle, such as the MSX, add one here.
///
/// - Parameters:
///   - address: The address, the CPU's PC.
///   - cycle: The T-state the cycle starts on.
///
/// - Returns: The extra T-states.
///
	mutating func opcodeFetchWaitStates(_ address: UInt16, at cycle: Int) -> Int

/// Extra T-states across `count` internal T-states with `address` on the
/// bus, the first starting at `cycle`. Each is delayed as a memory cycle
/// at `address` starting then would be.
///
/// Defaults to asking ``memoryWaitStates(_:at:)`` before each. A machine
/// that can tell at once that `address` is never delayed can answer 0
/// without asking for each.
///
/// - Parameters:
///   - count: The number of internal T-states.
///   - address: The address on the bus.
///   - cycle: The T-state the first starts on.
///
/// - Returns: The extra T-states, all told.
///
	mutating func internalWaitStates(_ count: Int, at address: UInt16, from cycle: Int) -> Int

/// Extra T-states in an I/O cycle that starts at `cycle`, in total.
///
/// Some machines delay I/O cycles in a pattern that depends on the port
/// and on where the cycle starts, so the bus works the total out in one go.
/// Defaults to 0.
///
/// - Parameters:
///   - port: The full 16-bit port address.
///   - cycle: The T-state the cycle starts on.
///
/// - Returns: The extra T-states.
///
	mutating func ioWaitStates(_ port: UInt16, at cycle: Int) -> Int

/// Answers an interrupt acknowledge cycle with the byte on the data bus.
///
/// In IM 0 the CPU executes it as an instruction (usually an `RST`); in
/// IM 2 it is the low byte of the vector table address; IM 1 ignores it.
/// Defaults to `0xFF`, what a data bus with nothing driving it reads,
/// which is `RST 38h` in IM 0.
///
/// - Parameters:
///   - cycle: The T-state the acknowledge cycle starts on.
///
/// - Returns: The byte on the data bus.
///
	mutating func acknowledgeInterrupt(at cycle: Int) -> UInt8

/// Called after `RETI` runs, for peripherals in a daisy chain (Z80 PIO,
/// CTC, SIO) that watch for it to clear their interrupt. Defaults to
/// nothing.
///
/// - Parameters:
///   - cycle: The T-state after `RETI` finished.
///
	mutating func didReturnFromInterrupt(at cycle: Int)
}

extension Z80Bus {
	@inlinable
	public mutating func fetchOpcode(_ address: UInt16, at cycle: Int) -> UInt8 {
		read(address, at: cycle)
	}

	@inlinable
	public mutating func memoryWaitStates(_ address: UInt16, at cycle: Int) -> Int {
		0
	}

	@inlinable
	public mutating func internalWaitStates(_ count: Int, at address: UInt16, from cycle: Int) -> Int {
		var waitStates = 0
		var cycle = cycle
		for _ in 0..<count {
			let delay = memoryWaitStates(address, at: cycle)
			waitStates &+= delay
			cycle &+= delay &+ 1
		}
		return waitStates
	}

	@inlinable
	public mutating func opcodeFetchWaitStates(_ address: UInt16, at cycle: Int) -> Int {
		memoryWaitStates(address, at: cycle)
	}

	@inlinable
	public mutating func ioWaitStates(_ port: UInt16, at cycle: Int) -> Int {
		0
	}

	@inlinable
	public mutating func acknowledgeInterrupt(at cycle: Int) -> UInt8 {
		0xFF
	}

	@inlinable
	public mutating func didReturnFromInterrupt(at cycle: Int) {
	}
}
