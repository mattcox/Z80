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
	case Aʼ
	case F
	case Fʼ
	case AF
	case AFʼ
	
	case B
	case Bʼ
	case C
	case Cʼ
	case BC
	case BCʼ
	
	case D
	case Dʼ
	case E
	case Eʼ
	case DE
	case DEʼ
	
	case H
	case Hʼ
	case L
	case Lʼ
	case HL
	case HLʼ
	
	case W
	case Wʼ
	case Z
	case Zʼ
	case WZ
	case WZʼ
	
	case I
	case Iʼ
	case R
	case Rʼ
	case IR
	case IRʼ
}

extension Register: Equatable {

}
