//
//  Registers.swift
//  Z80
//
//  Created by Matt Cox on 26/09/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation
import Testing
@testable import Z80

@Suite("Registers")
struct RegisterTests {
/// Tests the memory layout of the **AF** register pair.
///
/// The **AF** register pair provides a union of the **A** register and the
/// **F** flags, and the memory layout is expected to be **A** in the higher
/// byte, and **F** in the lower byte.
///
/// This test writes a value of `11110000` (256) to **A** and a flag
/// values representing a bit pattern of `01010101` to **F**. The combined
/// **AF** pair is expected to be `1111000001010101`.
///
	@Test("AF Register Memory Layout")
	func AFRegisterMemoryLayout() async throws {
		var registers = Registers()
		registers.A = 0b11110000
		registers.F = [.carry, .parityOverflow, .halfCarry, .zero]	// 0b01010101
		#expect(registers.AF.rawValue == 0b1111000001010101)
	}

/// Tests the memory layout of the **BC** register pair.
///
/// The **BC** register pair provides a union of the **B** register and the
/// **C** register, and the memory layout is expected to be **B** in the
/// higher byte, and **C** in the lower byte.
///
/// This test writes a value of `11110000` (256) to **B** and a value of
/// `01010101` (85) to **C**. The combined **BC** pair is expected to be
/// `1111000001010101`.
///
	@Test("BC Register Memory Layout")
	func BCRegisterMemoryLayout() async throws {
		var registers = Registers()
		registers.B = 0b11110000
		registers.C = 0b01010101
		#expect(registers.BC.rawValue == 0b1111000001010101)
	}
	
/// Tests the memory layout of the **DE** register pair.
///
/// The **DE** register pair provides a union of the **D** register and the
/// **E** register, and the memory layout is expected to be **D** in the
/// higher byte, and **E** in the lower byte.
///
/// This test writes a value of `11110000` (256) to **D** and a value of
/// `01010101` (85) to **E**. The combined **DE** pair is expected to be
/// `1111000001010101`.
///
	@Test("DE Register Memory Layout")
	func DERegisterMemoryLayout() async throws {
		var registers = Registers()
		registers.D = 0b11110000
		registers.E = 0b01010101
		#expect(registers.DE.rawValue == 0b1111000001010101)
	}
	
/// Tests the memory layout of the **HL** register pair.
///
/// The **HL** register pair provides a union of the **H** register and the
/// **L** register, and the memory layout is expected to be **H** in the
/// higher byte, and **L** in the lower byte.
///
/// This test writes a value of `11110000` (256) to **H** and a value of
/// `01010101` (85) to **L**. The combined **HL** pair is expected to be
/// `1111000001010101`.
///
	@Test("HL Register Memory Layout")
	func HLRegisterMemoryLayout() async throws {
		var registers = Registers()
		registers.H = 0b11110000
		registers.L = 0b01010101
		#expect(registers.HL.rawValue == 0b1111000001010101)
	}
	
/// Tests the memory layout of the **IR** register pair.
///
/// The **IR** register pair provides a union of the **I** register and the
/// **R** register, and the memory layout is expected to be **I** in the
/// higher byte, and **R** in the lower byte.
///
/// This test writes a value of `11110000` (256) to **I** and a value of
/// `01010101` (85) to **R**. The combined **IR** pair is expected to be
/// `1111000001010101`.
///
	@Test("IR Register Memory Layout")
	func IRRegisterMemoryLayout() async throws {
		var registers = Registers()
		registers.I = 0b11110000
		registers.R = 0b01010101
		#expect(registers.IR.rawValue == 0b1111000001010101)
	}
}
