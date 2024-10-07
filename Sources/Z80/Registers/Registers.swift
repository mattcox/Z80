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
public struct Registers: Sendable {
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
	
/// The primary 8-bit register for arithmetic and logic operations.
///
/// This is the most frequently used register in the Z80 and is involved in
/// nearly all arithmetic, logic, and data transfer operations.
///
	public internal(set) var A: BitSet<UInt8>
	
/// An alternate primary 8-bit register for arithmetic and logic operations,
/// used to store a secondary state of the `A` register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `A` register as needed to save and restore secondary state.
///
	public private(set) var A₁: BitSet<UInt8>
	
/// Status flags resulting from arithmetic and logical operations.
///
/// This is an 8-bit register where each bit represents a specific flag
/// (Zero, Sign, Carry, Half-Carry, Parity/Overflow, etc.). These flags are
/// used to determine the results of operations and influence program flow
/// based on conditional branching.
///
	public internal(set) var F: Flags

/// An alternate set of status flags for arithmetic and logic operations,
/// used to store a secondary state of the `F` register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `F` register as needed to save and restore secondary state.
///
	public private(set) var F₁: Flags
	
/// The 16-bit register formed by `A` and `F`.
///
/// This pair is used for arithmetic and logic operations.
///
	public internal(set) var AF: BitSet<UInt16> {
		get {
			BitSet((UInt16(A) << 8) & UInt16(F.rawValue))
		}
		set {
			A = BitSet(newValue.value & 0xFF)
			F = Flags(rawValue: UInt8(newValue.rawValue >> 8) & 0xFF)
		}
	}
	
/// An alternate 16-bit register formed by `A₁` and `F₁`.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `AF` register as needed to save and restore secondary state.
///
	public private(set) var AF₁: BitSet<UInt16> {
		get {
			BitSet((UInt16(A₁) << 8) & UInt16(F₁.rawValue))
		}
		set {
			A₁ = BitSet(newValue.value & 0xFF)
			F₁ = Flags(rawValue: UInt8(newValue.rawValue >> 8) & 0xFF)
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
	public internal(set) var B: BitSet<UInt8>
	
/// An alternate 8-bit register used to store a secondary state of the `B`
/// register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `B` register as needed to save and restore secondary state.
///
	public private(set) var B₁: BitSet<UInt8>
	
/// An 8-bit register, used in various operations and as part of the `BC`
/// pair.
///
/// This often complements the `B` registers and forms the lower byte of the
/// `BC` register pair. This is frequently used as a counter in loops, for
/// offsetting memory addressing, or for arithmetic and logical operations
/// involving 8-bit data. It can also serve as a source or destination for
/// data transfer instructions.
///
	public internal(set) var C: BitSet<UInt8>

/// An alternate 8-bit register used to store a secondary state of the `C`
/// register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `C` register as needed to save and restore secondary state.
///
	public private(set) var C₁: BitSet<UInt8>
	
/// The 16-bit register formed by `B` and `C`.
///
/// This pair is often used for counting, addressing, and loop control in
/// programs. It can also be used as a 16-bit counter or index register.
///
	public internal(set) var BC: BitSet<UInt16> {
		get {
			BitSet((UInt16(B) << 8) & UInt16(C))
		}
		set {
			B = BitSet(newValue.value & 0xFF)
			C = BitSet((newValue.value >> 8) & 0xFF)
		}
	}
	
/// An alternate 16-bit register formed by `B₁` and `C₁`.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `BC` register as needed to save and restore secondary state.
///
	public private(set) var BC₁: BitSet<UInt16> {
		get {
			BitSet((UInt16(B₁) << 8) & UInt16(C₁))
		}
		set {
			B₁ = BitSet(newValue.value & 0xFF)
			C₁ = BitSet((newValue.value >> 8) & 0xFF)
		}
	}
	
/// An 8-bit register, part of the `DE` pair.
///
/// This is a versatile 8-bit register that can be used independently or
/// paired with the `E` register to form the 16-bit `DE` register.
///
	public internal(set) var D: BitSet<UInt8>
	
/// An alternate 8-bit register used to store a secondary state of the `D`
/// register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `D` register as needed to save and restore secondary state.
///
	public private(set) var D₁: BitSet<UInt8>
	
/// An 8-bit register, part of the `DE` pair.
///
/// This serves as the lower 8-bit half of the `DE` register pair and plays
/// a similar role to the `C` register in the `BC` register. It can hold
/// data, be used in address calculations, or participate in arithmetic
/// operations.
///
	public internal(set) var E: BitSet<UInt8>
	
/// An alternate 8-bit register used to store a secondary state of the `E`
/// register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `E` register as needed to save and restore secondary state.
///
	public private(set) var E₁: BitSet<UInt8>
	
/// A 16-bit register formed by `D` and `E`.
///
/// This s used similarly to `BC` and is often involved in address
/// calculations and data transfers. It is used in many operations that
/// require two-byte addressing or arithmetic.
///
	public internal(set) var DE: BitSet<UInt16> {
		get {
			BitSet((UInt16(D) << 8) & UInt16(E))
		}
		set {
			D = BitSet(newValue.value & 0xFF)
			E = BitSet((newValue.value >> 8) & 0xFF)
		}
	}
	
/// An alternate 16-bit register formed by `D₁` and `E₁`.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `DE` register as needed to save and restore secondary state.
///
	public private(set) var DE₁: BitSet<UInt16> {
		get {
			BitSet((UInt16(D₁) << 8) & UInt16(E₁))
		}
		set {
			D₁ = BitSet(newValue.value & 0xFF)
			E₁ = BitSet((newValue.value >> 8) & 0xFF)
		}
	}
	
/// An 8-bit register, part of the `HL` pair.
///
/// Holds the upper byte of an address when `HL` is used as a pointer to a
/// memory location or as a standalone 8-bit register for data manipulation.
///
	public internal(set) var H: BitSet<UInt8>
	
/// An alternate 8-bit register used to store a secondary state of the `H`
/// register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `H` register as needed to save and restore secondary state.
///
	public private(set) var H₁: BitSet<UInt8>
	
/// An 8-bit register, part of the `HL` pair.
///
/// Holds the lower byte of an address when `HL` is used as a pointer to a
/// memory location or as a standalone 8-bit register for data manipulation.
///
	public internal(set) var L: BitSet<UInt8>
	
/// An alternate 8-bit register used to store a secondary state of the `L`
/// register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `L` register as needed to save and restore secondary state.
///
	public private(set) var L₁: BitSet<UInt8>
	
/// A versatile 16-bit register formed by `H` and `L`.
///
/// This is frequently used as a pointer to memory locations. It is the most
/// commonly used register pair for indirect memory addressing and can also
/// be used for arithmetic and logic operations.
///
	public internal(set) var HL: BitSet<UInt16> {
		get {
			BitSet((UInt16(H) << 8) & UInt16(L))
		}
		set {
			H = BitSet(newValue.value & 0xFF)
			L = BitSet((newValue.value >> 8) & 0xFF)
		}
	}
	
/// An alternate 16-bit register formed by `H₁` and `L₁`.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `HL` register as needed to save and restore secondary state.
///
	public private(set) var HL₁: BitSet<UInt16> {
		get {
			BitSet((UInt16(H₁) << 8) & UInt16(L₁))
		}
		set {
			H₁ = BitSet(newValue.value & 0xFF)
			L₁ = BitSet((newValue.value >> 8) & 0xFF)
		}
	}

/// The interrupt vector register that stores the high byte of the interrupt
/// vector address.
///
/// This is an 8-bit register used in Z80 interrupt handling. It holds the
/// high byte of the base address of the interrupt vector table, which is
/// used in mode 2 interrupts.
///
	public internal(set) var I: BitSet<UInt8>
	
/// An alternate 8-bit register used to store a secondary state of the `I`
/// register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `I` register as needed to save and restore secondary state.
///
	public private(set) var I₁: BitSet<UInt8>
	
/// The memory refresh register counts the memory refresh cycles during
/// instruction execution.
///
/// This is used primarily for dynamic RAM refresh. It is incremented after
/// every instruction fetch, ensuring that memory is refreshed in the
/// process of regular execution.
///
	public internal(set) var R: BitSet<UInt8>
	
/// An alternate 8-bit register used to store a secondary state of the `R`
/// register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `R` register as needed to save and restore secondary state.
///
	public private(set) var R₁: BitSet<UInt8>
	
/// A 16-bit register formed by `I` and `R`.
///
	public internal(set) var IR: BitSet<UInt16> {
		get {
			BitSet((UInt16(I) << 8) & UInt16(R))
		}
		set {
			I = BitSet(newValue.value & 0xFF)
			R = BitSet((newValue.value >> 8) & 0xFF)
		}
	}

/// An alternate 16-bit register formed by `I₁` and `R₁`.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `IR` register as needed to save and restore secondary state.
///
	public private(set) var IR₁: BitSet<UInt16> {
		get {
			BitSet((UInt16(I₁) << 8) & UInt16(R₁))
		}
		set {
			I₁ = BitSet(newValue.value & 0xFF)
			R₁ = BitSet((newValue.value >> 8) & 0xFF)
		}
	}

/// Temporary storage register used by certain internal operations.
///
/// This register is not directly accessible in standard Z80 instruction
/// set but is used internally for certain instructions.
///
	public internal(set) var W: BitSet<UInt8>
	
/// An alternate 8-bit register used to store a secondary state of the `W`
/// register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `W` register as needed to save and restore secondary state.
///
	public private(set) var W₁: BitSet<UInt8>

/// Temporary storage register used by certain internal operations.
///
/// This register is not directly accessible in standard Z80 instruction
/// set but is used internally for certain instructions.
///
	public internal(set) var Z: BitSet<UInt8>
	
/// An alternate 8-bit register used to store a secondary state of the `Z`
/// register.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `Z` register as needed to save and restore secondary state.
///
	public private(set) var Z₁: BitSet<UInt8>
	
/// A 16-bit register formed by `W` and `Z`.
///
/// This register is not directly accessible in standard Z80 instruction
/// set but is used internally for certain instructions.
///
	public internal(set) var WZ: BitSet<UInt16> {
		get {
			BitSet((UInt16(W) << 8) & UInt16(Z))
		}
		set {
			W = BitSet(newValue.value & 0xFF)
			Z = BitSet((newValue.value >> 8) & 0xFF)
		}
	}
	
/// An alternate 16-bit register formed by `W₁` and `Z₁`.
///
/// This register cannot be accessed directly, but can be swapped with the
/// `WZ` register as needed to save and restore secondary state.
///
	public private(set) var WZ₁: BitSet<UInt16> {
		get {
			BitSet((UInt16(W₁) << 8) & UInt16(Z₁))
		}
		set {
			W₁ = BitSet(newValue.value & 0xFF)
			Z₁ = BitSet((newValue.value >> 8) & 0xFF)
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
		
		self.A = .zero
		self.A₁ = .zero
		self.F = .none
		self.F₁ = .none
		
		self.B = .zero
		self.B₁ = .zero
		self.C = .zero
		self.C₁ = .zero
		
		self.D = .zero
		self.D₁ = .zero
		self.E = .zero
		self.E₁ = .zero
		
		self.H = .zero
		self.H₁ = .zero
		self.L = .zero
		self.L₁ = .zero
		
		self.I = .zero
		self.I₁ = .zero
		self.R = .zero
		self.R₁ = .zero
		
		self.W = .zero
		self.W₁ = .zero
		self.Z = .zero
		self.Z₁ = .zero
	}
}

extension Registers {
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
			case .A, .A₁:
				Swift.swap(&A, &A₁)
			case .F, .F₁:
				Swift.swap(&F, &F₁)
			case .AF, .AF₁:
				Swift.swap(&A, &A₁)
				Swift.swap(&F, &F₁)
			case .B, .B₁:
				Swift.swap(&B, &B₁)
			case .C, .C₁:
				Swift.swap(&C, &C₁)
			case .BC, .BC₁:
				Swift.swap(&B, &B₁)
				Swift.swap(&C, &C₁)
			case .D, .D₁:
				Swift.swap(&D, &D₁)
			case .E, .E₁:
				Swift.swap(&E, &E₁)
			case .DE, .DE₁:
				Swift.swap(&D, &D₁)
				Swift.swap(&E, &E₁)
			case .H, .H₁:
				Swift.swap(&H, &H₁)
			case .L, .L₁:
				Swift.swap(&L, &L₁)
			case .HL, .HL₁:
				Swift.swap(&H, &H₁)
				Swift.swap(&L, &L₁)
			case .I, .I₁:
				Swift.swap(&I, &I₁)
			case .R, .R₁:
				Swift.swap(&R, &R₁)
			case .IR, .IR₁:
				Swift.swap(&I, &I₁)
				Swift.swap(&R, &R₁)
			case .W, .W₁:
				Swift.swap(&W, &W₁)
			case .Z, .Z₁:
				Swift.swap(&Z, &Z₁)
			case .WZ, .WZ₁:
				Swift.swap(&W, &W₁)
				Swift.swap(&Z, &Z₁)
			case nil:
				Swift.swap(&A, &A₁)
				Swift.swap(&F, &F₁)
				Swift.swap(&B, &B₁)
				Swift.swap(&C, &C₁)
				Swift.swap(&D, &D₁)
				Swift.swap(&E, &E₁)
				Swift.swap(&H, &H₁)
				Swift.swap(&L, &L₁)
				Swift.swap(&I, &I₁)
				Swift.swap(&R, &R₁)
				Swift.swap(&W, &W₁)
				Swift.swap(&Z, &Z₁)
			default:
				break
		}
	}
}

extension Registers: Resettable {
	public mutating func reset() {
		self = Registers()
	}
}
