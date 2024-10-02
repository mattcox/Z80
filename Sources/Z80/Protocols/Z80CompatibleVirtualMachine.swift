//
//  Z80CompatibleVirtualMachine.swift
//  Z80
//
//  Created by Matt Cox on 06/09/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit

/// A virtual machine configured for use with the Z80 CPU.
///
public protocol Z80CompatibleVirtualMachine: AnyObject, VirtualMachine {
/// The Z80 processor used for executing instructions.
///
	var processor: Z80 { get }
	
/// A memory bus that provides RAM and ROM memory access for the Z80 CPU.
///
	var memory: any Z80CompatibleMemoryBus { get set }
	
/// An IO bus that provides access to ports for input/output.
///
	var ports: any Z80CompatibleIOBus { get set }
}
