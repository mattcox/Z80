//
//  RegisterSet.swift
//  Z80
//
//  Created by Matt Cox on 26/09/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit

/// A set of 8-bit registers that can be mutated by the system.
///
/// These are not accessed directly, and are instead used as an implementation
/// of primary and secondary registers.
///
struct RegisterSet {
/// The primary 8-bit register for arithmetic and logic operations.
///
/// This is the most frequently used register in the Z80 and is involved in
/// nearly all arithmetic, logic, and data transfer operations.
///
	var A: BitSet<UInt8>
	
/// Status flags resulting from arithmetic and logical operations.
///
/// This is an 8-bit register where each bit represents a specific flag
/// (Zero, Sign, Carry, Half-Carry, Parity/Overflow, etc.). These flags are
/// used to determine the results of operations and influence program flow
/// based on conditional branching.
///
	var F: Flags

/// An 8-bit register, used for data storage and as part of the `BC` pair.
///
/// This can be used on its own for data manipulation and arithmetic
/// operations, however when paired with the `C` register, it forms the
/// 16-bit `BC` register, which is commonly used for counting and memory
/// addressing. It can be loaded with immediate values, participate in
/// arithmetic operations, or be used in loops and indexed addressing.
///
	var B: BitSet<UInt8>
	
/// An 8-bit register, used in various operations and as part of the `BC`
/// pair.
///
/// This often complements the `B` registers and forms the lower byte of the
/// `BC` register pair. This is frequently used as a counter in loops, for
/// offsetting memory addressing, or for arithmetic and logical operations
/// involving 8-bit data. It can also serve as a source or destination for
/// data transfer instructions.
///
	var C: BitSet<UInt8>
	
/// An 8-bit register, part of the `DE` pair.
///
/// This is a versatile 8-bit register that can be used independently or
/// paired with the `E` register to form the 16-bit `DE` register.
///
	var D: BitSet<UInt8>
	
/// An 8-bit register, part of the `DE` pair.
///
/// This serves as the lower 8-bit half of the `DE` register pair and plays
/// a similar role to the `C` register in the `BC` register. It can hold
/// data, be used in address calculations, or participate in arithmetic
/// operations.
///
	var E: BitSet<UInt8>

/// An 8-bit register, part of the `HL` pair.
///
/// Holds the upper byte of an address when `HL` is used as a pointer to a
/// memory location or as a standalone 8-bit register for data manipulation.
///
	var H: BitSet<UInt8>
	
/// An 8-bit register, part of the `HL` pair.
///
/// Holds the lower byte of an address when `HL` is used as a pointer to a
/// memory location or as a standalone 8-bit register for data manipulation.
///
	var L: BitSet<UInt8>

/// The interrupt vector register that stores the high byte of the interrupt
/// vector address.
///
/// This is an 8-bit register used in Z80 interrupt handling. It holds the
/// high byte of the base address of the interrupt vector table, which is
/// used in mode 2 interrupts.
///
	var I: BitSet<UInt8>
	
/// The memory refresh register counts the memory refresh cycles during
/// instruction execution.
///
/// This is used primarily for dynamic RAM refresh. It is incremented after
/// every instruction fetch, ensuring that memory is refreshed in the
/// process of regular execution.
///
	var R: BitSet<UInt8>
	
/// Initialize the register set.
///
/// A default value of 0 will be used for all flags and registers.
///
	init() {
		self.A = .zero
		self.F = .none
		
		self.B = .zero
		self.C = .zero
		
		self.D = .zero
		self.E = .zero
		
		self.H = .zero
		self.L = .zero
		
		self.I = .zero
		self.R = .zero
	}
}

extension RegisterSet: Equatable {

}

extension RegisterSet: Sendable {
	
}

extension RegisterSet: Codable {

}
