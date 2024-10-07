//
//  Z80.swift
//  Z80
//
//  Created by Matt Cox on 11/06/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit
import Foundation

/// A software implementation of the Z80 CPU.
///
/// It provides software emulation of all Z80 instructions and behaviours.
///
public class Z80: Processor {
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

/// Initialize a new CPU for executing instructions.
///
/// - Parameters:
///   - clockRate: The clock rate of the CPU.
///
	public init(clockRate: Measurement<UnitFrequency> = Measurement<UnitFrequency>(value: 3.5, unit: .megahertz)) {
		self.registers = Registers()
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

extension Z80: Resettable {
	public func reset() {
		registers.reset()
	}
}
