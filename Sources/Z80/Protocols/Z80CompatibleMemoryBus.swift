//
//  Z80CompatibleMemoryBus.swift
//  Z80
//
//  Created by Matt Cox on 07/09/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit

/// A memory bus configured for use with the Z80 CPU.
///
public protocol Z80CompatibleMemoryBus: MemoryBus where Address == UInt16, Value == UInt8 {
	
}
