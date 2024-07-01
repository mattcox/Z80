//
//  Register.swift
//  Z80
//
//  Created by Matt Cox on 15/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

public enum Register: Sendable {
	case PC
	case SP
	case IX
	case IY
	
	case A
	case A₁
	case F
	case F₁
	case AF
	case AF₁
	
	case B
	case B₁
	case C
	case C₁
	case BC
	case BC₁
	
	case D
	case D₁
	case E
	case E₁
	case DE
	case DE₁
	
	case H
	case H₁
	case L
	case L₁
	case HL
	case HL₁
	
	case W
	case W₁
	case Z
	case Z₁
	case WZ
	case WZ₁
	
	case I
	case I₁
	case R
	case R₁
	case IR
	case IR₁
}

extension Register: Equatable {

}
