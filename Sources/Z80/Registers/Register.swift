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
public enum Register: Sendable {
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
	
/// The alternate primary register for arithmetic and logic operations.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case A₁
	
/// Status flags resulting from arithmetic and logical operations.
///
	case F
	
/// Alternate status flags resulting from arithmetic and logical operations.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case F₁

/// The register formed by `A` and `F`.
///
	case AF
	
/// The register formed by `A₁` and `F₁`.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case AF₁
	
/// A register used for data storage and as part of the `BC` pair.
///
	case B
	
/// An alternate register used for data storage and as part of the  `BC₁`
/// pair.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case B₁
	
/// A register used for various operations and as part of the `BC` pair.
///
	case C
	
/// An alternate register used for various operations and as part of the
/// `BC₁` pair.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case C₁
	
/// The register formed by `B` and `C`.
///
	case BC
	
/// The register formed by `B₁` and `C₁`.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case BC₁
	
/// A register that forms part of the `DE` pair.
///
	case D
	
/// An alternate register that forms part of the `DE₁` pair.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case D₁
	
/// A register that forms part of the `DE` pair.
///
	case E
	
/// An alternate register that forms part of the `DE₁` pair.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case E₁
	
/// The register formed by `D` and `E`.
///
	case DE
	
/// The register formed by `D₁` and `E₁`.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case DE₁
	
/// A register that forms part of the `HL` pair.
///
	case H
	
/// An alternate register that forms part of the `HL₁` pair.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case H₁
	
/// A register that forms part of the `HL` pair.
///
	case L
	
/// An alternate register that forms part of the `HL₁` pair.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case L₁
	
/// The register formed by `H` and `L`.
///
	case HL
	
/// The register formed by `H₁` and `L₁`.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case HL₁
	
/// The interrupt vector register that stores the high byte of the interrupt
/// vector address.
///
	case I
	
/// An alternate interrupt vector register that stores the high byte of the
/// interrupt vector address.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case I₁
	
/// The memory refresh register counts the memory refresh cycles during
/// instruction execution.
///
	case R

/// An alternate memory refresh register counts the memory refresh cycles
/// during instruction execution.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case R₁
	
/// The register formed by `I` and `R`.
///
	case IR
	
/// The register formed by `I₁` and `R₁`.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case IR₁
	
/// A register that forms part of the `W` pair.
///
	case W

/// An alternate register that forms part of the `W₁` pair.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case W₁

/// A register that forms part of the `Z` pair.
///
	case Z

/// An alternate register that forms part of the `Z₁` pair.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case Z₁
	
/// The register formed by `W` and `Z`.
///
	case WZ
	
/// The register formed by `W₁` and `Z₁`.
///
/// This register cannot be accessed directly, but can be swapped with its
/// alternate register as needed to save and restore secondary state
///
	case WZ₁
}

extension Register: Equatable {

}
