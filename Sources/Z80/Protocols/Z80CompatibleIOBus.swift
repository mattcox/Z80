//
//  Z80CompatibleIOBus.swift
//  Z80
//
//  Created by Matt Cox on 02/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit

/// An I/O bus configured for use with the Z80 CPU.
///
public protocol Z80CompatibleIOBus: IOBus where Address == UInt8, Value == UInt8 {
	
}
