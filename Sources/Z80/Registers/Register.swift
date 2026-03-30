//
//  Register.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

/// An identifier for a specific register that hold the runtime state of the
/// CPU.
///
public enum Register {
/// Program counter that point to the next instruction to be executed in
/// memory.
///
	case PC

/// The stack pointer that points to the top of the stack in memory.
///
	case SP
	
/// A register used primarily for indexed addressing modes.
///
	case IX
	
/// A register used primarily for indexed addressing modes.
///
	case IY
	
/// The primary register for arithmetic and logic operations.
///
	case A
	
/// Status flags resulting from arithmetic and logical operations.
///
	case F

/// The register formed by `A` and `F`.
///
	case AF
	
/// A register used for data storage and as part of the `BC` pair.
///
	case B
	
/// A register used for various operations and as part of the `BC` pair.
///
	case C
	
/// The register formed by `B` and `C`.
///
	case BC

/// A register that forms part of the `DE` pair.
///
	case D
	
/// A register that forms part of the `DE` pair.
///
	case E
	
/// The register formed by `D` and `E`.
///
	case DE
	
/// A register that forms part of the `HL` pair.
///
	case H
	
/// A register that forms part of the `HL` pair.
///
	case L
	
/// The register formed by `H` and `L`.
///
	case HL
	
/// The interrupt vector register that stores the high byte of the interrupt
/// vector address.
///
	case I
	
/// The memory refresh register counts the memory refresh cycles during
/// instruction execution.
///
	case R
	
/// The register formed by `I` and `R`.
///
	case IR
}

extension Register: CaseIterable {
	
}

extension Register: Equatable {

}

extension Register: Sendable {
	
}
