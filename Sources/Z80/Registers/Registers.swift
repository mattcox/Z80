//
//  Registers.swift
//  Z80
//
//  Created by Matt Cox on 26/09/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit

/// A set of internal registers used to hold the runtime state of the Z80 CPU,
/// including data, addresses, and status flags.
///
/// These registers are essential for executing instructions, managing program
/// flow, and performing arithmetic and logical operations.
///
/// The registers can only be mutated using processor instructions.
///
public struct Registers {
/// Program counter that point to the next instruction to be executed in
/// memory.
///
/// This is a 16-bit register that keeps track of the address of the next
/// instruction. It is automatically incremented as the CPU executes
/// instructions sequentially or modified by jump/branch instructions.
///
	public internal(set) var PC: BitSet<UInt16>
	
/// The stack pointer that points to the top of the stack in memory.
///
/// This is a 16-bit register used to manage a LIFO (Last In, First Out)
/// stack in memory. It is manipulated using push/pop operations, and its
/// value decreases as data is pushed onto the stack and increases as data
/// is popped.
///
	public internal(set) var SP: BitSet<UInt16>
	
/// A 16-bit register used primarily for indexed addressing modes.
///
/// IX is one of the two index registers (along with IY) and can be used to
/// store a memory address. It is often used in conjunction with displacement
/// values passed to instructions to access memory locations efficiently,
/// particularly for accessing arrays or structures.
///
	public internal(set) var IX: BitSet<UInt16>
	
/// A 16-bit register used primarily for indexed addressing modes.
///
/// IY is one of the two index registers (along with IX) and can be used to
/// store a memory address. It is often used in conjunction with displacement
/// values passed to instructions to access memory locations efficiently,
/// particularly for accessing arrays or structures.
///
	public internal(set) var IY: BitSet<UInt16>
	
/// A set of primary registers.
///
/// These can be swapped with the secondary registers to save and restore
/// secondary state.
///
	private var primary: RegisterSet
	
/// A set of secondary registers.
///
/// These cannot be mutated directly, and must be swapped with the primary
/// registers before they can be accessed.
///
	private var secondary: RegisterSet

/// The primary 8-bit register for arithmetic and logic operations.
///
/// This is the most frequently used register in the Z80 and is involved in
/// nearly all arithmetic, logic, and data transfer operations.
///
	public internal(set) var A: BitSet<UInt8> {
		get {
			primary.A
		}
		set {
			primary.A = newValue
		}
	}
	
/// Status flags resulting from arithmetic and logical operations.
///
/// This is an 8-bit register where each bit represents a specific flag
/// (Zero, Sign, Carry, Half-Carry, Parity/Overflow, etc.). These flags are
/// used to determine the results of operations and influence program flow
/// based on conditional branching.
///
	public internal(set) var F: Flags {
		get {
			primary.F
		}
		set {
			primary.F = newValue
		}
	}
	
/// The 16-bit register formed by `A` and `F`.
///
/// This pair is used for arithmetic and logic operations.
///
	public internal(set) var AF: BitSet<UInt16> {
		get {
			BitSet((UInt16(primary.A) << 8) | UInt16(primary.F.rawValue))
		}
		set {
			//Flags(rawValue: UInt8((newValue.rawValue >> 8) & 0xFF))
		
			primary.A = BitSet((newValue.value >> 8) & 0xFF)
			primary.F = Flags(rawValue: UInt8(newValue.rawValue & 0xFF))
		}
	}
	
/// An 8-bit register, used for data storage and as part of the `BC` pair.
///
/// This can be used on its own for data manipulation and arithmetic
/// operations, however when paired with the `C` register, it forms the
/// 16-bit `BC` register, which is commonly used for counting and memory
/// addressing. It can be loaded with immediate values, participate in
/// arithmetic operations, or be used in loops and indexed addressing.
///
	public internal(set) var B: BitSet<UInt8> {
		get {
			primary.B
		}
		set {
			primary.B = newValue
		}
	}
	
/// An 8-bit register, used in various operations and as part of the `BC`
/// pair.
///
/// This often complements the `B` registers and forms the lower byte of the
/// `BC` register pair. This is frequently used as a counter in loops, for
/// offsetting memory addressing, or for arithmetic and logical operations
/// involving 8-bit data. It can also serve as a source or destination for
/// data transfer instructions.
///
	public internal(set) var C: BitSet<UInt8> {
		get {
			primary.C
		}
		set {
			primary.C = newValue
		}
	}
	
/// The 16-bit register formed by `B` and `C`.
///
/// This pair is often used for counting, addressing, and loop control in
/// programs. It can also be used as a 16-bit counter or index register.
///
	public internal(set) var BC: BitSet<UInt16> {
		get {
			BitSet((UInt16(primary.B) << 8) | UInt16(primary.C))
		}
		set {
			primary.B = BitSet((newValue.value >> 8) & 0xFF)
			primary.C = BitSet(newValue.value & 0xFF)
		}
	}
	
/// An 8-bit register, part of the `DE` pair.
///
/// This is a versatile 8-bit register that can be used independently or
/// paired with the `E` register to form the 16-bit `DE` register.
///
	public internal(set) var D: BitSet<UInt8> {
		get {
			primary.D
		}
		set {
			primary.D = newValue
		}
	}
	
/// An 8-bit register, part of the `DE` pair.
///
/// This serves as the lower 8-bit half of the `DE` register pair and plays
/// a similar role to the `C` register in the `BC` register. It can hold
/// data, be used in address calculations, or participate in arithmetic
/// operations.
///
	public internal(set) var E: BitSet<UInt8> {
		get {
			primary.E
		}
		set {
			primary.E = newValue
		}
	}
	
/// A 16-bit register formed by `D` and `E`.
///
/// This s used similarly to `BC` and is often involved in address
/// calculations and data transfers. It is used in many operations that
/// require two-byte addressing or arithmetic.
///
	public internal(set) var DE: BitSet<UInt16> {
		get {
			BitSet((UInt16(primary.D) << 8) | UInt16(primary.E))
		}
		set {
			primary.D = BitSet((newValue.value >> 8) & 0xFF)
			primary.E = BitSet(newValue.value & 0xFF)
		}
	}
	
/// An 8-bit register, part of the `HL` pair.
///
/// Holds the upper byte of an address when `HL` is used as a pointer to a
/// memory location or as a standalone 8-bit register for data manipulation.
///
	public internal(set) var H: BitSet<UInt8> {
		get {
			primary.H
		}
		set {
			primary.H = newValue
		}
	}
	
/// An 8-bit register, part of the `HL` pair.
///
/// Holds the lower byte of an address when `HL` is used as a pointer to a
/// memory location or as a standalone 8-bit register for data manipulation.
///
	public internal(set) var L: BitSet<UInt8> {
		get {
			primary.L
		}
		set {
			primary.L = newValue
		}
	}
	
/// A versatile 16-bit register formed by `H` and `L`.
///
/// This is frequently used as a pointer to memory locations. It is the most
/// commonly used register pair for indirect memory addressing and can also
/// be used for arithmetic and logic operations.
///
	public internal(set) var HL: BitSet<UInt16> {
		get {
			BitSet((UInt16(primary.H) << 8) | UInt16(primary.L))
		}
		set {
			primary.H = BitSet((newValue.value >> 8) & 0xFF)
			primary.L = BitSet(newValue.value & 0xFF)
		}
	}

/// The interrupt vector register that stores the high byte of the interrupt
/// vector address.
///
/// This is an 8-bit register used in Z80 interrupt handling. It holds the
/// high byte of the base address of the interrupt vector table, which is
/// used in mode 2 interrupts.
///
	public internal(set) var I: BitSet<UInt8> {
		get {
			primary.I
		}
		set {
			primary.I = newValue
		}
	}
	
/// The memory refresh register counts the memory refresh cycles during
/// instruction execution.
///
/// This is used primarily for dynamic RAM refresh. It is incremented after
/// every instruction fetch, ensuring that memory is refreshed in the
/// process of regular execution.
///
	public internal(set) var R: BitSet<UInt8> {
		get {
			primary.R
		}
		set {
			primary.R = newValue
		}
	}
	
/// A 16-bit register formed by `I` and `R`.
///
	public internal(set) var IR: BitSet<UInt16> {
		get {
			BitSet((UInt16(primary.I) << 8) | UInt16(primary.R))
		}
		set {
			primary.I = BitSet((newValue.value >> 8) & 0xFF)
			primary.R = BitSet(newValue.value & 0xFF)
		}
	}
	
/// Initialize the register set.
///
/// A default value of 0 will be used for all flags and registers.
///
	init() {
		self.PC = .zero
		self.SP = .zero
		self.IX = .zero
		self.IY = .zero
		self.primary = RegisterSet()
		self.secondary = RegisterSet()
	}
}

extension Registers {
/// Swaps all of the specified registers.
///
/// This will switch the registers to their alternate versions.
///
/// - Parameters:
///   - registers: The registers to swap.
///
	mutating func swap(_ registers: Set<Register>) {
		for register in registers {
			self.swap(register)
		}
	}

/// Swaps all swappable primary/alternate register values.
///
/// This is an explicit helper for full-bank swaps and avoids relying on the
/// optional overload default.
	mutating func swapAll() {
		swap(nil)
	}

/// Swaps all or the specified register values.
///
/// This will switch the registers to their alternate versions.
///
/// - Parameters:
///   - register: An optional register that should be swapped. If this is not
///   specified, all registers will be swapped.
///
	mutating func swap(_ register: Register? = nil) {
		switch register {
			case .A:
				Swift.swap(&primary.A, &secondary.A)
			case .F:
				Swift.swap(&primary.F, &secondary.F)
			case .AF:
				Swift.swap(&primary.A, &secondary.A)
				Swift.swap(&primary.F, &secondary.F)
			case .B:
				Swift.swap(&primary.B, &secondary.B)
			case .C:
				Swift.swap(&primary.C, &secondary.C)
			case .BC:
				Swift.swap(&primary.B, &secondary.B)
				Swift.swap(&primary.C, &secondary.C)
			case .D:
				Swift.swap(&primary.D, &secondary.D)
			case .E:
				Swift.swap(&primary.E, &secondary.E)
			case .DE:
				Swift.swap(&primary.D, &secondary.D)
				Swift.swap(&primary.E, &secondary.E)
			case .H:
				Swift.swap(&primary.H, &secondary.H)
			case .L:
				Swift.swap(&primary.L, &secondary.L)
			case .HL:
				Swift.swap(&primary.H, &secondary.H)
				Swift.swap(&primary.L, &secondary.L)
			case .I:
				Swift.swap(&primary.I, &secondary.I)
			case .R:
				Swift.swap(&primary.R, &secondary.R)
			case .IR:
				Swift.swap(&primary.I, &secondary.I)
				Swift.swap(&primary.R, &secondary.R)
			case nil:
				Swift.swap(&primary, &secondary)
			default:
				break
		}
	}
}

extension Registers: Equatable {
	public static func == (lhs: Registers, rhs: Registers) -> Bool {
		lhs.PC == rhs.PC &&
		lhs.SP == rhs.SP &&
		lhs.IX == rhs.IX &&
		lhs.IY == rhs.IY &&
		lhs.primary == rhs.primary
	}
}

extension Registers: Resettable {
	public mutating func reset() {
		self = Registers()
	}
}

extension Registers: Sendable {
	
}

extension Registers: Codable {

}
