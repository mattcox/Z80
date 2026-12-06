//
//  Opcode+Implementation.swift
//  Z80
//
//  Created by Matt Cox on 25/10/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import EmulatorKit

extension Opcode {
/// Executes the opcode on the provided system.
///
/// The function should return the number of CPU cycles needed to execute
/// the instruction.
///
	func execute(using virtualMachine: Z80CompatibleVirtualMachine) throws -> Int {
		switch self {
			case .NOP:
				// This opcode does nothing. It just spins the CPU for 4
				// cycles.
				//
				return 4

			case .LD_BC_nn(let immediate):
				// Loads a 16-bit immediate value into the BC register.
				//
				virtualMachine.processor.registers.BC.value = immediate
				return 10
				
			case .LD_$BC_A:
				// Treats the value stored in the BC register as a memory
				// address, and writes the value from the A register to the
				// memory at that address.
				//
				let address: UInt16 = virtualMachine.processor.registers.BC.value
				virtualMachine.memory.write(value: virtualMachine.processor.registers.A, to: address)
				return 7
				
			case .INC_BC:
				// Increments the value of the 16-bit BC register by one.
				//
				virtualMachine.processor.registers.BC.value &+= 1
				return 6
				
			case .INC_B:
				// Increment the value of the 8-bit B register by one.
				//
				let originalRegister = virtualMachine.processor.registers.B
				let modifiedRegister = originalRegister &+ 1
				
				virtualMachine.processor.registers.B = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = (originalRegister.value & 0x0F) == 0x0F // carry out of bit 3
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x7F)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4
				
			case .DEC_B:
				// Decrement the value of the 8-bit B register by one.
				//
				let originalRegister = virtualMachine.processor.registers.B
				let modifiedRegister = originalRegister &- 1
				
				virtualMachine.processor.registers.B = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = originalRegister[3] == false && modifiedRegister[3] == true
				virtualMachine.processor.registers.F[.addSubtract] = true
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x80)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4

			case .LD_B_n(let immediate):
				// Loads an 8-bit immediate value into the B register.
				//
				virtualMachine.processor.registers.B.value = immediate
				return 7
				
			case .RLCA:
				// Rotates the A register left, copying the most significant
				// bit into the carry flag.
				//
				let modifiedRegister = virtualMachine.processor.registers.A.rotated(leftBy: 1)
				virtualMachine.processor.registers.A = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.carry] = modifiedRegister[0]
				virtualMachine.processor.registers.F[.halfCarry] = false
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]
				
				return 4
				
			case .EX_AF_AF₁:
				// Exchange the AF register with its alternate.
				//
				virtualMachine.processor.registers.swap(.AF)
				return 4
				
			case .ADD_HL_BC:
				// Add the value in the BC register to the value in the HL
				// register, updating the HL register with the result of the
				// addition.
				//
				let rhs = virtualMachine.processor.registers.BC.value
				let lhs = virtualMachine.processor.registers.HL.value
				let sum = UInt32(lhs) + UInt32(rhs)
				let result = UInt16(truncatingIfNeeded: sum)

				virtualMachine.processor.registers.HL.value = result

				// Update the flags. `ADD HL,rr` affects H, N and C.
				//
				virtualMachine.processor.registers.F[.carry] = sum > 0xFFFF
				virtualMachine.processor.registers.F[.halfCarry] = ((lhs & 0x0FFF) + (rhs & 0x0FFF)) > 0x0FFF
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.bit5] = (result & 0x2000) != 0
				virtualMachine.processor.registers.F[.bit3] = (result & 0x0800) != 0
				
				return 11
				
			case .LD_A_$BC:
				// Treats the value stored in the BC register as a memory
				// address, reads the 8-bit value at that address and writes it
				// to the A register.
				//
				let address: UInt16 = virtualMachine.processor.registers.BC.value
				let value: UInt8 = virtualMachine.memory.read(valueOfType: UInt8.self, from: address)
				virtualMachine.processor.registers.A.value = value
				return 7
				
			case .DEC_BC:
				// Decrement the value of the 16-bit BC register by one.
				//
				virtualMachine.processor.registers.BC.value &-= 1
				return 6
				
			case .INC_C:
				// Increment the value of the 8-bit C register by one.
				//
				let originalRegister = virtualMachine.processor.registers.C
				let modifiedRegister = originalRegister &+ 1
				
				virtualMachine.processor.registers.C = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = (originalRegister.value & 0x0F) == 0x0F // carry out of bit 3
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x7F)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]
				
				return 4
				
			case .DEC_C:
				// Decrement the value of the 8-bit C register by one.
				//
				let originalRegister = virtualMachine.processor.registers.C
				let modifiedRegister = originalRegister &- 1
				
				virtualMachine.processor.registers.C = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = originalRegister[3] == false && modifiedRegister[3] == true
				virtualMachine.processor.registers.F[.addSubtract] = true
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x80)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4

			case .LD_C_n(let immediate):
				// Loads an 8-bit immediate value into the C register.
				//
				virtualMachine.processor.registers.C.value = immediate
				return 7

			case .RRCA:
				// Rotates the A register right, copying the least significant
				// bit into the carry flag.
				//
				let modifiedRegister = virtualMachine.processor.registers.A.rotated(rightBy: 1)
				virtualMachine.processor.registers.A = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.carry] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.halfCarry] = false
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]
				
				return 4
			
			case .DJNZ_d(let displacement):
				// Decrement the B register, and performs a relative jump if the
				// result is not zero.
				//
				let originalRegister = virtualMachine.processor.registers.B
				let modifiedRegister = originalRegister &- 1
				
				virtualMachine.processor.registers.B = modifiedRegister
				
				if modifiedRegister == 0 {
					// If register is equal to 0, then return early. As the jump
					// isn't performed, the number of cycles is lower than if
					// the jump is performed.
					//
					return 8
				}
				else {
					// The register is not equal to 0, so perform the relative
					// jump. The number of cycles is higher than if the jump
					// was not performed.
					//
					if displacement > 0 {
						virtualMachine.processor.registers.PC.value &+= UInt16(displacement.magnitude)
					}
					else {
						virtualMachine.processor.registers.PC.value &-= UInt16(displacement.magnitude)
					}
					
					return 13
				}
				
			case .LD_DE_nn(let immediate):
				// Loads a 16-bit immediate value into the DE register.
				//
				virtualMachine.processor.registers.DE.value = immediate
				return 10
				
			case .LD_$DE_A:
				// Treats the value stored in the DE register as a memory
				// address, and writes the value from the A register to the
				// memory at that address.
				//
				let address: UInt16 = virtualMachine.processor.registers.DE.value
				virtualMachine.memory.write(value: virtualMachine.processor.registers.A, to: address)
				return 7
				
			case .INC_DE:
				// Increments the value of the 16-bit DE register by one.
				//
				virtualMachine.processor.registers.DE.value &+= 1
				return 6
				
			case .INC_D:
				// Increment the value of the 8-bit D register by one.
				//
				let originalRegister = virtualMachine.processor.registers.D
				let modifiedRegister = originalRegister &+ 1
				
				virtualMachine.processor.registers.D = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = (originalRegister.value & 0x0F) == 0x0F // carry out of bit 3
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x7F)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4

			case .DEC_D:
				// Decrement the value of the 8-bit D register by one.
				//
				let originalRegister = virtualMachine.processor.registers.D
				let modifiedRegister = originalRegister &- 1
				
				virtualMachine.processor.registers.D = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = originalRegister[3] == false && modifiedRegister[3] == true
				virtualMachine.processor.registers.F[.addSubtract] = true
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x80)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4
				
			case .LD_D_n(let immediate):
				// Loads an 8-bit immediate value into the D register.
				//
				virtualMachine.processor.registers.D.value = immediate
				return 7
				
			case .RLA:
				// Rotate the contents of the A register left through the carry
				// flag. The existing contents of the carry flag is swapped with
				// the most significant bit of the register.
				//
				let originalRegister = virtualMachine.processor.registers.A
				var modifiedRegister = originalRegister &<< 1
				modifiedRegister[0] = virtualMachine.processor.registers.F[.carry]
				
				virtualMachine.processor.registers.A = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.carry] = originalRegister[7]
				virtualMachine.processor.registers.F[.halfCarry] = false
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]
				
				return 4
				
			case .JR_d(let displacement):
				// Perform a relative jump.
				//
				if displacement > 0 {
					virtualMachine.processor.registers.PC.value &+= UInt16(displacement.magnitude)
				}
				else {
					virtualMachine.processor.registers.PC.value &-= UInt16(displacement.magnitude)
				}
				
				return 12
				
			case .ADD_HL_DE:
				// Add the value in the DE register to the value in the HL
				// register, updating the HL register with the result of the
				// addition.
				//
				let rhs = virtualMachine.processor.registers.DE.value
				let lhs = virtualMachine.processor.registers.HL.value
				let sum = UInt32(lhs) + UInt32(rhs)
				let result = UInt16(truncatingIfNeeded: sum)

				virtualMachine.processor.registers.HL.value = result

				// Update the flags. `ADD HL,rr` affects H, N and C.
				//
				virtualMachine.processor.registers.F[.carry] = sum > 0xFFFF
				virtualMachine.processor.registers.F[.halfCarry] = ((lhs & 0x0FFF) + (rhs & 0x0FFF)) > 0x0FFF
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.bit5] = (result & 0x2000) != 0
				virtualMachine.processor.registers.F[.bit3] = (result & 0x0800) != 0
				
				return 11
				
			case .LD_A_$DE:
				// Treats the value stored in the DE register as a memory
				// address, reads the 8-bit value at that address and writes it
				// to the A register.
				//
				let address: UInt16 = virtualMachine.processor.registers.DE.value
				let value: UInt8 = virtualMachine.memory.read(valueOfType: UInt8.self, from: address)
				virtualMachine.processor.registers.A.value = value
				return 7
	
			case .DEC_DE:
				// Decrement the value of the 16-bit DE register by one.
				//
				virtualMachine.processor.registers.DE.value &-= 1
				return 6
				
			case .INC_E:
				// Increment the value of the 8-bit E register by one.
				//
				let originalRegister = virtualMachine.processor.registers.E
				let modifiedRegister = originalRegister &+ 1
				
				virtualMachine.processor.registers.E = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = (originalRegister.value & 0x0F) == 0x0F // carry out of bit 3
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x7F)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4

			case .DEC_E:
				// Decrement the value of the 8-bit E register by one.
				//
				let originalRegister = virtualMachine.processor.registers.E
				let modifiedRegister = originalRegister &- 1
				
				virtualMachine.processor.registers.E = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = originalRegister[3] == false && modifiedRegister[3] == true
				virtualMachine.processor.registers.F[.addSubtract] = true
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x80)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4
				
			case .LD_E_n(let immediate):
				// Loads an 8-bit immediate value into the E register.
				//
				virtualMachine.processor.registers.E.value = immediate
				return 7
				
			case .RRA:
				// Rotate the contents of the A register right through the carry
				// flag. The existing contents of the carry flag is swapped with
				// the least significant bit of the register.
				//
				let originalRegister = virtualMachine.processor.registers.A
				var modifiedRegister = originalRegister &>> 1
				modifiedRegister[7] = virtualMachine.processor.registers.F[.carry]
				
				virtualMachine.processor.registers.A = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.carry] = originalRegister[0]
				virtualMachine.processor.registers.F[.halfCarry] = false
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]
				
				return 4
				
			case .JR_NZ_d(let displacement):
				// Perform a relative jump if the zero flag is not set.
				//
				guard virtualMachine.processor.registers.F[.zero] == false else {
					return 7
				}
				
				if displacement > 0 {
					virtualMachine.processor.registers.PC.value &+= UInt16(displacement.magnitude)
				}
				else {
					virtualMachine.processor.registers.PC.value &-= UInt16(displacement.magnitude)
				}
				
				return 12

			case .LD_HL_nn(let immediate):
				// Loads a 16-bit immediate value into the HL register.
				//
				virtualMachine.processor.registers.HL.value = immediate
				return 10

			case .LD_$nn_HL(let address):
				// Load the value in the HL register into the memory at the
				// provided address.
				//
				virtualMachine.memory.write(value: virtualMachine.processor.registers.HL.value, to: address)
				return 16
				
			case .INC_HL:
				// Increments the value of the 16-bit HL register by one.
				//
				virtualMachine.processor.registers.HL.value &+= 1
				return 6
				
			case .INC_H:
				// Increment the value of the 8-bit H register by one.
				//
				let originalRegister = virtualMachine.processor.registers.H
				let modifiedRegister = originalRegister &+ 1
				
				virtualMachine.processor.registers.H = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = (originalRegister.value & 0x0F) == 0x0F // carry out of bit 3
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x7F)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4

			case .DEC_H:
				// Decrement the value of the 8-bit H register by one.
				//
				let originalRegister = virtualMachine.processor.registers.H
				let modifiedRegister = originalRegister &- 1
				
				virtualMachine.processor.registers.H = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = originalRegister[3] == false && modifiedRegister[3] == true
				virtualMachine.processor.registers.F[.addSubtract] = true
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x80)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4

			case .LD_H_n(let immediate):
				// Loads an 8-bit immediate value into the H register.
				//
				virtualMachine.processor.registers.H.value = immediate
				return 7
			
			case .DAA:
				// Decimal adjust the A register.
				//
				let original = virtualMachine.processor.registers.A.value
				let addSubtractFlag = virtualMachine.processor.registers.F[.addSubtract]
				let halfCarryIn = virtualMachine.processor.registers.F[.halfCarry]
				let carryIn = virtualMachine.processor.registers.F[.carry]
				var adjustment: UInt8 = 0
				var carryOut = carryIn

				if addSubtractFlag == false {
					if carryIn || original > 0x99 {
						adjustment |= 0x60
						carryOut = true
					}
					if halfCarryIn || (original & 0x0F) > 0x09 {
						adjustment |= 0x06
					}
					virtualMachine.processor.registers.A.value &+= adjustment
				}
				else {
					if carryIn || original > 0x99 {
						adjustment |= 0x60
						carryOut = true
					}
					if halfCarryIn || (original & 0x0F) > 0x09 {
						adjustment |= 0x06
					}
					virtualMachine.processor.registers.A.value &-= adjustment
				}

				let result = virtualMachine.processor.registers.A.value

				// Update affected flags; N is preserved.
				virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
				virtualMachine.processor.registers.F[.zero] = result == 0
				virtualMachine.processor.registers.F[.bit5] = (result & 0x20) != 0
				virtualMachine.processor.registers.F[.halfCarry] = ((original ^ result) & 0x10) != 0
				virtualMachine.processor.registers.F[.bit3] = (result & 0x08) != 0
				virtualMachine.processor.registers.F[.parityOverflow] = result.nonzeroBitCount.isMultiple(of: 2)
				virtualMachine.processor.registers.F[.carry] = carryOut
				
				return 4
				
			case .JR_Z_d(let displacement):
				// Perform a relative jump if the zero flag is set.
				//
				guard virtualMachine.processor.registers.F[.zero] else {
					return 7
				}
				
				if displacement > 0 {
					virtualMachine.processor.registers.PC.value &+= UInt16(displacement.magnitude)
				}
				else {
					virtualMachine.processor.registers.PC.value &-= UInt16(displacement.magnitude)
				}
				
				return 12
				
			case .ADD_HL_HL:
				// Add the value in the HL register to the value in the HL
				// register, updating the HL register with the result of the
				// addition.
				//
				let rhs = virtualMachine.processor.registers.HL.value
				let lhs = virtualMachine.processor.registers.HL.value
				let sum = UInt32(lhs) + UInt32(rhs)
				let result = UInt16(truncatingIfNeeded: sum)

				virtualMachine.processor.registers.HL.value = result

				// Update the flags. `ADD HL,rr` affects H, N and C.
				//
				virtualMachine.processor.registers.F[.carry] = sum > 0xFFFF
				virtualMachine.processor.registers.F[.halfCarry] = ((lhs & 0x0FFF) + (rhs & 0x0FFF)) > 0x0FFF
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.bit5] = (result & 0x2000) != 0
				virtualMachine.processor.registers.F[.bit3] = (result & 0x0800) != 0
				
				return 11
				
			case .LD_HL_$nn(let address):
				// Loads the 16-bit value from memory at the specified address
				// into the HL register.
				//
				let value: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: address)
				virtualMachine.processor.registers.HL.value = value
				return 16
				
			case .DEC_HL:
				// Decrement the value of the 16-bit HL register by one.
				//
				virtualMachine.processor.registers.HL.value &-= 1
				return 6

			case .INC_L:
				// Increment the value of the 8-bit L register by one.
				//
				let originalRegister = virtualMachine.processor.registers.L
				let modifiedRegister = originalRegister &+ 1
				
				virtualMachine.processor.registers.L = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = (originalRegister.value & 0x0F) == 0x0F // carry out of bit 3
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x7F)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4

			case .DEC_L:
				// Decrement the value of the 8-bit L register by one.
				//
				let originalRegister = virtualMachine.processor.registers.L
				let modifiedRegister = originalRegister &- 1
				
				virtualMachine.processor.registers.L = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = originalRegister[3] == false && modifiedRegister[3] == true
				virtualMachine.processor.registers.F[.addSubtract] = true
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x80)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4

			case .LD_L_n(let immediate):
				// Loads an 8-bit immediate value into the L register.
				//
				virtualMachine.processor.registers.L.value = immediate
				return 7
				
			case .CPL:
				// Replace the contents of the A register with its one’s
				// complement.
				//
				virtualMachine.processor.registers.A = ~virtualMachine.processor.registers.A
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = true
				virtualMachine.processor.registers.F[.addSubtract] = true
				virtualMachine.processor.registers.F[.bit5] = virtualMachine.processor.registers.A[5]
				virtualMachine.processor.registers.F[.bit3] = virtualMachine.processor.registers.A[3]
				
				return 4
				
			case .JR_NC_d(let displacement):
				// Perform a relative jump if the carry flag is not set.
				//
				guard virtualMachine.processor.registers.F[.carry] == false else {
					return 7
				}
				
				if displacement > 0 {
					virtualMachine.processor.registers.PC.value &+= UInt16(displacement.magnitude)
				}
				else {
					virtualMachine.processor.registers.PC.value &-= UInt16(displacement.magnitude)
				}
				
				return 12
				
			case .LD_SP_nn(let immediate):
				// Loads a 16-bit immediate value into the SP register.
				//
				virtualMachine.processor.registers.SP.value = immediate
				return 10
				
			case .LD_$nn_A(let address):
				// Load the value in the A register into the memory at the
				// provided address.
				//
				virtualMachine.memory.write(value: virtualMachine.processor.registers.A.value, to: address)
				return 13
				
			case .INC_SP:
				// Increments the value of the 16-bit SP register by one.
				//
				virtualMachine.processor.registers.SP.value &+= 1
				return 6
			
			case .INC_$HL:
				// Treats the value in the HL register as a memory address, and
				// increments the memory at that address.
				//
				let address = virtualMachine.processor.registers.HL
				
				let originalValue = BitSet<UInt8>(virtualMachine.memory.read(address.value))
				let modifiedValue = originalValue &+ 1
				
				virtualMachine.memory.write(value: modifiedValue.value, to: address.value)
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = (originalValue.value & 0x0F) == 0x0F // carry out of bit 3
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.parityOverflow] = (originalValue == 0x7F)
				virtualMachine.processor.registers.F[.sign] = modifiedValue[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedValue == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedValue[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedValue[3]

				return 11
				
			case .DEC_$HL:
				// Treats the value in the HL register as a memory address, and
				// decrements the memory at that address.
				//
				let address = virtualMachine.processor.registers.HL
				
				let originalValue = BitSet<UInt8>(virtualMachine.memory.read(address.value))
				let modifiedValue = originalValue &- 1
				virtualMachine.memory.write(value: modifiedValue.value, to: address.value)
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = originalValue[3] == false && modifiedValue[3] == true
				virtualMachine.processor.registers.F[.addSubtract] = true
				virtualMachine.processor.registers.F[.parityOverflow] = (originalValue == 0x80)
				virtualMachine.processor.registers.F[.sign] = modifiedValue[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedValue == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedValue[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedValue[3]

				return 11

			case .LD_$HL_n(let immediate):
				// Treats the value stored in the HL register as a memory
				// address, and writes an immediate value to the memory at that
				// address.
				//
				let address: UInt16 = virtualMachine.processor.registers.HL.value
				virtualMachine.memory.write(value: immediate, to: address)
				return 10

			case .SCF:
				// Sets the carry flag.
				//
				virtualMachine.processor.registers.F[.carry] = true
				virtualMachine.processor.registers.F[.halfCarry] = false
				virtualMachine.processor.registers.F[.addSubtract] = false
				if virtualMachine.processor.flagsModifiedByPreviousInstruction {
					virtualMachine.processor.registers.F[.bit5] = virtualMachine.processor.registers.A[5]
					virtualMachine.processor.registers.F[.bit3] = virtualMachine.processor.registers.A[3]
				}
				else {
					virtualMachine.processor.registers.F[.bit5] = virtualMachine.processor.registers.F[.bit5] || virtualMachine.processor.registers.A[5]
					virtualMachine.processor.registers.F[.bit3] = virtualMachine.processor.registers.F[.bit3] || virtualMachine.processor.registers.A[3]
				}
				
				return 4
				
			case .JR_C_d(let displacement):
				// Perform a relative jump if the carry flag is set.
				//
				guard virtualMachine.processor.registers.F[.carry] else {
					return 7
				}
				
				if displacement > 0 {
					virtualMachine.processor.registers.PC.value &+= UInt16(displacement.magnitude)
				}
				else {
					virtualMachine.processor.registers.PC.value &-= UInt16(displacement.magnitude)
				}
				
				return 12

			case .ADD_HL_SP:
				// Add the value in the SP register to the value in the HL
				// register, updating the HL register with the result of the
				// addition.
				//
				let rhs = virtualMachine.processor.registers.SP.value
				let lhs = virtualMachine.processor.registers.HL.value
				let sum = UInt32(lhs) + UInt32(rhs)
				let result = UInt16(truncatingIfNeeded: sum)

				virtualMachine.processor.registers.HL.value = result

				// Update the flags. `ADD HL,rr` affects H, N and C.
				//
				virtualMachine.processor.registers.F[.carry] = sum > 0xFFFF
				virtualMachine.processor.registers.F[.halfCarry] = ((lhs & 0x0FFF) + (rhs & 0x0FFF)) > 0x0FFF
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.bit5] = (result & 0x2000) != 0
				virtualMachine.processor.registers.F[.bit3] = (result & 0x0800) != 0
				
				return 11

			case .LD_A_$nn(let address):
				// Loads the 8-bit value from memory at the specified address
				// into the A register.
				//
				let value: UInt8 = virtualMachine.memory.read(valueOfType: UInt8.self, from: address)
				virtualMachine.processor.registers.A.value = value
				return 13
				
			case .DEC_SP:
				// Decrement the value of the 16-bit SP register by one.
				//
				virtualMachine.processor.registers.SP.value &-= 1
				return 6
				
			case .INC_A:
				// Increment the value of the 8-bit A register by one.
				//
				let originalRegister = virtualMachine.processor.registers.A
				let modifiedRegister = originalRegister &+ 1
				
				virtualMachine.processor.registers.A = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = (originalRegister.value & 0x0F) == 0x0F // carry out of bit 3
				virtualMachine.processor.registers.F[.addSubtract] = false
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x7F)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4
				
			case .DEC_A:
				// Decrement the value of the 8-bit A register by one.
				//
				let originalRegister = virtualMachine.processor.registers.A
				let modifiedRegister = originalRegister &- 1
				
				virtualMachine.processor.registers.A = modifiedRegister
				
				// Update the flags.
				//
				virtualMachine.processor.registers.F[.halfCarry] = originalRegister[3] == false && modifiedRegister[3] == true
				virtualMachine.processor.registers.F[.addSubtract] = true
				virtualMachine.processor.registers.F[.parityOverflow] = (originalRegister == 0x80)
				virtualMachine.processor.registers.F[.sign] = modifiedRegister[7]
				virtualMachine.processor.registers.F[.zero] = (modifiedRegister == 0)
				virtualMachine.processor.registers.F[.bit5] = modifiedRegister[5]
				virtualMachine.processor.registers.F[.bit3] = modifiedRegister[3]

				return 4
				
			case .LD_A_n(let immediate):
				// Loads an 8-bit immediate value into the A register.
				//
				virtualMachine.processor.registers.A.value = immediate
				return 7
				
			case .CCF:
				// Complements the carry flag.
				//
				let oldCarry = virtualMachine.processor.registers.F[.carry]
				virtualMachine.processor.registers.F[.carry] = (oldCarry == false)
				virtualMachine.processor.registers.F[.halfCarry] = oldCarry
				virtualMachine.processor.registers.F[.addSubtract] = false
				if virtualMachine.processor.flagsModifiedByPreviousInstruction {
					virtualMachine.processor.registers.F[.bit5] = virtualMachine.processor.registers.A[5]
					virtualMachine.processor.registers.F[.bit3] = virtualMachine.processor.registers.A[3]
				}
				else {
					virtualMachine.processor.registers.F[.bit5] = virtualMachine.processor.registers.F[.bit5] || virtualMachine.processor.registers.A[5]
					virtualMachine.processor.registers.F[.bit3] = virtualMachine.processor.registers.F[.bit3] || virtualMachine.processor.registers.A[3]
				}
				
				return 4
				
			case .LD_B_B:
				// Copies the B register into the B register. This essentially
				// does nothing.
				//
				return 4
				
			case .LD_B_C:
				// Copies the C register into the B register.
				//
				virtualMachine.processor.registers.B = virtualMachine.processor.registers.C
				return 4
				
			case .LD_B_D:
				// Copies the D register into the B register.
				//
				virtualMachine.processor.registers.B = virtualMachine.processor.registers.D
				return 4
				
			case .LD_B_E:
				// Copies the E register into the B register.
				//
				virtualMachine.processor.registers.B = virtualMachine.processor.registers.E
				return 4
				
			case .LD_B_H:
				// Copies the H register into the B register.
				//
				virtualMachine.processor.registers.B = virtualMachine.processor.registers.H
				return 4
				
			case .LD_B_L:
				// Copies the L register into the B register.
				//
				virtualMachine.processor.registers.B = virtualMachine.processor.registers.L
				return 4
				
			case .LD_B_$HL:
				// Treats the value in the HL register as a memory address, and
				// loads the value at the memory address into the B register.
				//
				virtualMachine.processor.registers.B.value = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				return 7
				
			case .LD_B_A:
				// Copies the A register into the B register.
				//
				virtualMachine.processor.registers.B = virtualMachine.processor.registers.A
				return 4

			case .LD_C_B:
				// Copies the B register into the C register.
				//
				virtualMachine.processor.registers.C = virtualMachine.processor.registers.B
				return 4
				
			case .LD_C_C:
				// Copies the C register into the C register. This essentially
				// does nothing.
				//
				return 4
				
			case .LD_C_D:
				// Copies the D register into the C register.
				//
				virtualMachine.processor.registers.C = virtualMachine.processor.registers.D
				return 4
				
			case .LD_C_E:
				// Copies the E register into the C register.
				//
				virtualMachine.processor.registers.C = virtualMachine.processor.registers.E
				return 4
				
			case .LD_C_H:
				// Copies the H register into the C register.
				//
				virtualMachine.processor.registers.C = virtualMachine.processor.registers.H
				return 4
				
			case .LD_C_L:
				// Copies the L register into the C register.
				//
				virtualMachine.processor.registers.C = virtualMachine.processor.registers.L
				return 4
				
			case .LD_C_$HL:
				// Treats the value in the HL register as a memory address, and
				// loads the value at the memory address into the C register.
				//
				virtualMachine.processor.registers.C.value = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				return 7
				
			case .LD_C_A:
				// Copies the A register into the C register.
				//
				virtualMachine.processor.registers.C = virtualMachine.processor.registers.A
				return 4

			case .LD_D_B:
				// Copies the B register into the D register.
				//
				virtualMachine.processor.registers.D = virtualMachine.processor.registers.B
				return 4
				
			case .LD_D_C:
				// Copies the C register into the D register.
				//
				virtualMachine.processor.registers.D = virtualMachine.processor.registers.C
				return 4
				
			case .LD_D_D:
				// Copies the D register into the D register. This essentially
				// does nothing.
				//
				return 4
				
			case .LD_D_E:
				// Copies the E register into the D register.
				//
				virtualMachine.processor.registers.D = virtualMachine.processor.registers.E
				return 4
				
			case .LD_D_H:
				// Copies the H register into the D register.
				//
				virtualMachine.processor.registers.D = virtualMachine.processor.registers.H
				return 4
				
			case .LD_D_L:
				// Copies the L register into the D register.
				//
				virtualMachine.processor.registers.D = virtualMachine.processor.registers.L
				return 4
				
			case .LD_D_$HL:
				// Treats the value in the HL register as a memory address, and
				// loads the value at the memory address into the D register.
				//
				virtualMachine.processor.registers.D.value = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				return 7
				
			case .LD_D_A:
				// Copies the A register into the D register.
				//
				virtualMachine.processor.registers.D = virtualMachine.processor.registers.A
				return 4

			case .LD_E_B:
				// Copies the B register into the E register.
				//
				virtualMachine.processor.registers.E = virtualMachine.processor.registers.B
				return 4

			case .LD_E_C:
				// Copies the C register into the E register.
				//
				virtualMachine.processor.registers.E = virtualMachine.processor.registers.C
				return 4

			case .LD_E_D:
				// Copies the D register into the E register.
				//
				virtualMachine.processor.registers.E = virtualMachine.processor.registers.D
				return 4

			case .LD_E_E:
				// Copies the E register into the E register. This essentially
				// does nothing.
				//
				return 4
				
			case .LD_E_H:
				// Copies the H register into the E register.
				//
				virtualMachine.processor.registers.E = virtualMachine.processor.registers.H
				return 4

			case .LD_E_L:
				// Copies the L register into the E register.
				//
				virtualMachine.processor.registers.E = virtualMachine.processor.registers.L
				return 4

			case .LD_E_$HL:
				// Treats the value in the HL register as a memory address, and
				// loads the value at the memory address into the E register.
				//
				virtualMachine.processor.registers.E.value = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				return 7

			case .LD_E_A:
				// Copies the A register into the E register.
				//
				virtualMachine.processor.registers.E = virtualMachine.processor.registers.A
				return 4

			case .LD_H_B:
				// Copies the B register into the H register.
				//
				virtualMachine.processor.registers.H = virtualMachine.processor.registers.B
				return 4

			case .LD_H_C:
				// Copies the C register into the H register.
				//
				virtualMachine.processor.registers.H = virtualMachine.processor.registers.C
				return 4

			case .LD_H_D:
				// Copies the D register into the H register.
				//
				virtualMachine.processor.registers.H = virtualMachine.processor.registers.D
				return 4

			case .LD_H_E:
				// Copies the E register into the H register.
				//
				virtualMachine.processor.registers.H = virtualMachine.processor.registers.E
				return 4

			case .LD_H_H:
				// Copies the H register into the H register. This essentially
				// does nothing.
				//
				return 4
				
			case .LD_H_L:
				// Copies the L register into the H register.
				//
				virtualMachine.processor.registers.H = virtualMachine.processor.registers.L
				return 4

			case .LD_H_$HL:
				// Treats the value in the HL register as a memory address, and
				// loads the value at the memory address into the H register.
				//
				virtualMachine.processor.registers.H.value = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				return 7
			
			case .LD_H_A:
				// Copies the A register into the H register.
				//
				virtualMachine.processor.registers.H = virtualMachine.processor.registers.A
				return 4

			case .LD_L_B:
				// Copies the B register into the L register.
				//
				virtualMachine.processor.registers.L = virtualMachine.processor.registers.B
				return 4

			case .LD_L_C:
				// Copies the C register into the L register.
				//
				virtualMachine.processor.registers.L = virtualMachine.processor.registers.C
				return 4

			case .LD_L_D:
				// Copies the D register into the L register.
				//
				virtualMachine.processor.registers.L = virtualMachine.processor.registers.D
				return 4

			case .LD_L_E:
				// Copies the E register into the L register.
				//
				virtualMachine.processor.registers.L = virtualMachine.processor.registers.E
				return 4

			case .LD_L_H:
				// Copies the H register into the L register.
				//
				virtualMachine.processor.registers.L = virtualMachine.processor.registers.H
				return 4

			case .LD_L_L:
				// Copies the L register into the L register. This essentially
				// does nothing.
				//
				return 4
				
			case .LD_L_$HL:
				// Treats the value in the HL register as a memory address, and
				// loads the value at the memory address into the L register.
				//
				virtualMachine.processor.registers.L.value = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				return 7

			case .LD_L_A:
				// Copies the A register into the L register.
				//
				virtualMachine.processor.registers.L = virtualMachine.processor.registers.A
				return 4

			case .LD_$HL_B:
				// Treats the value stored in the HL register as a memory
				// address, and loads the value of the B register into the
				// memory address.
				//
				let address: UInt16 = virtualMachine.processor.registers.HL.value
				virtualMachine.memory.write(value: virtualMachine.processor.registers.B, to: address)
				return 7

			case .LD_$HL_C:
				// Treats the value stored in the HL register as a memory
				// address, and loads the value of the C register into the
				// memory address.
				//
				let address: UInt16 = virtualMachine.processor.registers.HL.value
				virtualMachine.memory.write(value: virtualMachine.processor.registers.C, to: address)
				return 7

			case .LD_$HL_D:
				// Treats the value stored in the HL register as a memory
				// address, and loads the value of the D register into the
				// memory address.
				//
				let address: UInt16 = virtualMachine.processor.registers.HL.value
				virtualMachine.memory.write(value: virtualMachine.processor.registers.D, to: address)
				return 7

			case .LD_$HL_E:
				// Treats the value stored in the HL register as a memory
				// address, and loads the value of the E register into the
				// memory address.
				//
				let address: UInt16 = virtualMachine.processor.registers.HL.value
				virtualMachine.memory.write(value: virtualMachine.processor.registers.E, to: address)
				return 7

			case .LD_$HL_H:
				// Treats the value stored in the HL register as a memory
				// address, and loads the value of the H register into the
				// memory address.
				//
				let address: UInt16 = virtualMachine.processor.registers.HL.value
				virtualMachine.memory.write(value: virtualMachine.processor.registers.H, to: address)
				return 7

			case .LD_$HL_L:
				// Treats the value stored in the HL register as a memory
				// address, and loads the value of the L register into the
				// memory address.
				//
				let address: UInt16 = virtualMachine.processor.registers.HL.value
				virtualMachine.memory.write(value: virtualMachine.processor.registers.L, to: address)
				return 7

			case .HALT:
				virtualMachine.processor.isHalted = true
				return 4
			case .LD_$HL_A:
				// Treats the value stored in the HL register as a memory
				// address, and loads the value of the A register into the
				// memory address.
				//
				let address: UInt16 = virtualMachine.processor.registers.HL.value
				virtualMachine.memory.write(value: virtualMachine.processor.registers.A, to: address)
				return 7

			case .LD_A_B:
				// Copies the B register into the A register.
				//
				virtualMachine.processor.registers.A = virtualMachine.processor.registers.B
				return 4

			case .LD_A_C:
				// Copies the C register into the A register.
				//
				virtualMachine.processor.registers.A = virtualMachine.processor.registers.C
				return 4

			case .LD_A_D:
				// Copies the D register into the A register.
				//
				virtualMachine.processor.registers.A = virtualMachine.processor.registers.D
				return 4

			case .LD_A_E:
				// Copies the E register into the A register.
				//
				virtualMachine.processor.registers.A = virtualMachine.processor.registers.E
				return 4

			case .LD_A_H:
				// Copies the H register into the A register.
				//
				virtualMachine.processor.registers.A = virtualMachine.processor.registers.H
				return 4

			case .LD_A_L:
				// Copies the L register into the A register.
				//
				virtualMachine.processor.registers.A = virtualMachine.processor.registers.L
				return 4

			case .LD_A_$HL:
				// Treats the value in the HL register as a memory address, and
				// loads the value at the memory address into the A register.
				//
				virtualMachine.processor.registers.A.value = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				return 7

			case .LD_A_A:
				// Copies the A register into the A register. This essentially
				// does nothing.
				//
				return 4
				
			case .ADD_A_B:
				executeAddA(operand: virtualMachine.processor.registers.B.value, carryIn: false, using: virtualMachine)
				return 4
			case .ADD_A_C:
				executeAddA(operand: virtualMachine.processor.registers.C.value, carryIn: false, using: virtualMachine)
				return 4
			case .ADD_A_D:
				executeAddA(operand: virtualMachine.processor.registers.D.value, carryIn: false, using: virtualMachine)
				return 4
			case .ADD_A_E:
				executeAddA(operand: virtualMachine.processor.registers.E.value, carryIn: false, using: virtualMachine)
				return 4
			case .ADD_A_H:
				executeAddA(operand: virtualMachine.processor.registers.H.value, carryIn: false, using: virtualMachine)
				return 4
			case .ADD_A_L:
				executeAddA(operand: virtualMachine.processor.registers.L.value, carryIn: false, using: virtualMachine)
				return 4
			case .ADD_A_$HL:
				let operand = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				executeAddA(operand: operand, carryIn: false, using: virtualMachine)
				return 7
			case .ADD_A_A:
				executeAddA(operand: virtualMachine.processor.registers.A.value, carryIn: false, using: virtualMachine)
				return 4
			case .ADC_A_B:
				executeAddA(operand: virtualMachine.processor.registers.B.value, carryIn: true, using: virtualMachine)
				return 4
			case .ADC_A_C:
				executeAddA(operand: virtualMachine.processor.registers.C.value, carryIn: true, using: virtualMachine)
				return 4
			case .ADC_A_D:
				executeAddA(operand: virtualMachine.processor.registers.D.value, carryIn: true, using: virtualMachine)
				return 4
			case .ADC_A_E:
				executeAddA(operand: virtualMachine.processor.registers.E.value, carryIn: true, using: virtualMachine)
				return 4
			case .ADC_A_H:
				executeAddA(operand: virtualMachine.processor.registers.H.value, carryIn: true, using: virtualMachine)
				return 4
			case .ADC_A_L:
				executeAddA(operand: virtualMachine.processor.registers.L.value, carryIn: true, using: virtualMachine)
				return 4
			case .ADC_A_$HL:
				let operand = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				executeAddA(operand: operand, carryIn: true, using: virtualMachine)
				return 7
			case .ADC_A_A:
				executeAddA(operand: virtualMachine.processor.registers.A.value, carryIn: true, using: virtualMachine)
				return 4
			case .SUB_B:
				executeSubA(operand: virtualMachine.processor.registers.B.value, borrowIn: false, using: virtualMachine)
				return 4
			case .SUB_C:
				executeSubA(operand: virtualMachine.processor.registers.C.value, borrowIn: false, using: virtualMachine)
				return 4
			case .SUB_D:
				executeSubA(operand: virtualMachine.processor.registers.D.value, borrowIn: false, using: virtualMachine)
				return 4
			case .SUB_E:
				executeSubA(operand: virtualMachine.processor.registers.E.value, borrowIn: false, using: virtualMachine)
				return 4
			case .SUB_H:
				executeSubA(operand: virtualMachine.processor.registers.H.value, borrowIn: false, using: virtualMachine)
				return 4
			case .SUB_L:
				executeSubA(operand: virtualMachine.processor.registers.L.value, borrowIn: false, using: virtualMachine)
				return 4
			case .SUB_$HL:
				let operand = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				executeSubA(operand: operand, borrowIn: false, using: virtualMachine)
				return 7
			case .SUB_A:
				executeSubA(operand: virtualMachine.processor.registers.A.value, borrowIn: false, using: virtualMachine)
				return 4
			case .SBC_A_B:
				executeSubA(operand: virtualMachine.processor.registers.B.value, borrowIn: true, using: virtualMachine)
				return 4
			case .SBC_A_C:
				executeSubA(operand: virtualMachine.processor.registers.C.value, borrowIn: true, using: virtualMachine)
				return 4
			case .SBC_A_D:
				executeSubA(operand: virtualMachine.processor.registers.D.value, borrowIn: true, using: virtualMachine)
				return 4
			case .SBC_A_E:
				executeSubA(operand: virtualMachine.processor.registers.E.value, borrowIn: true, using: virtualMachine)
				return 4
			case .SBC_A_H:
				executeSubA(operand: virtualMachine.processor.registers.H.value, borrowIn: true, using: virtualMachine)
				return 4
			case .SBC_A_L:
				executeSubA(operand: virtualMachine.processor.registers.L.value, borrowIn: true, using: virtualMachine)
				return 4
			case .SBC_A_$HL:
				let operand = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				executeSubA(operand: operand, borrowIn: true, using: virtualMachine)
				return 7
			case .SBC_A_A:
				executeSubA(operand: virtualMachine.processor.registers.A.value, borrowIn: true, using: virtualMachine)
				return 4
			case .AND_B:
				executeLogicalA(result: virtualMachine.processor.registers.A.value & virtualMachine.processor.registers.B.value, halfCarry: true, using: virtualMachine)
				return 4
			case .AND_C:
				executeLogicalA(result: virtualMachine.processor.registers.A.value & virtualMachine.processor.registers.C.value, halfCarry: true, using: virtualMachine)
				return 4
			case .AND_D:
				executeLogicalA(result: virtualMachine.processor.registers.A.value & virtualMachine.processor.registers.D.value, halfCarry: true, using: virtualMachine)
				return 4
			case .AND_E:
				executeLogicalA(result: virtualMachine.processor.registers.A.value & virtualMachine.processor.registers.E.value, halfCarry: true, using: virtualMachine)
				return 4
			case .AND_H:
				executeLogicalA(result: virtualMachine.processor.registers.A.value & virtualMachine.processor.registers.H.value, halfCarry: true, using: virtualMachine)
				return 4
			case .AND_L:
				executeLogicalA(result: virtualMachine.processor.registers.A.value & virtualMachine.processor.registers.L.value, halfCarry: true, using: virtualMachine)
				return 4
			case .AND_$HL:
				let operand = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				executeLogicalA(result: virtualMachine.processor.registers.A.value & operand, halfCarry: true, using: virtualMachine)
				return 7
			case .AND_A:
				executeLogicalA(result: virtualMachine.processor.registers.A.value & virtualMachine.processor.registers.A.value, halfCarry: true, using: virtualMachine)
				return 4
			case .XOR_B:
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ virtualMachine.processor.registers.B.value, halfCarry: false, using: virtualMachine)
				return 4
			case .XOR_C:
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ virtualMachine.processor.registers.C.value, halfCarry: false, using: virtualMachine)
				return 4
			case .XOR_D:
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ virtualMachine.processor.registers.D.value, halfCarry: false, using: virtualMachine)
				return 4
			case .XOR_E:
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ virtualMachine.processor.registers.E.value, halfCarry: false, using: virtualMachine)
				return 4
			case .XOR_H:
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ virtualMachine.processor.registers.H.value, halfCarry: false, using: virtualMachine)
				return 4
			case .XOR_L:
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ virtualMachine.processor.registers.L.value, halfCarry: false, using: virtualMachine)
				return 4
			case .XOR_$HL:
				let operand = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ operand, halfCarry: false, using: virtualMachine)
				return 7
			case .XOR_A:
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ virtualMachine.processor.registers.A.value, halfCarry: false, using: virtualMachine)
				return 4
			case .OR_B:
				executeLogicalA(result: virtualMachine.processor.registers.A.value | virtualMachine.processor.registers.B.value, halfCarry: false, using: virtualMachine)
				return 4
			case .OR_C:
				executeLogicalA(result: virtualMachine.processor.registers.A.value | virtualMachine.processor.registers.C.value, halfCarry: false, using: virtualMachine)
				return 4
			case .OR_D:
				executeLogicalA(result: virtualMachine.processor.registers.A.value | virtualMachine.processor.registers.D.value, halfCarry: false, using: virtualMachine)
				return 4
			case .OR_E:
				executeLogicalA(result: virtualMachine.processor.registers.A.value | virtualMachine.processor.registers.E.value, halfCarry: false, using: virtualMachine)
				return 4
			case .OR_H:
				executeLogicalA(result: virtualMachine.processor.registers.A.value | virtualMachine.processor.registers.H.value, halfCarry: false, using: virtualMachine)
				return 4
			case .OR_L:
				executeLogicalA(result: virtualMachine.processor.registers.A.value | virtualMachine.processor.registers.L.value, halfCarry: false, using: virtualMachine)
				return 4
			case .OR_$HL:
				let operand = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				executeLogicalA(result: virtualMachine.processor.registers.A.value | operand, halfCarry: false, using: virtualMachine)
				return 7
			case .OR_A:
				executeLogicalA(result: virtualMachine.processor.registers.A.value | virtualMachine.processor.registers.A.value, halfCarry: false, using: virtualMachine)
				return 4
			case .CP_B:
				executeCompareA(operand: virtualMachine.processor.registers.B.value, using: virtualMachine)
				return 4
			case .CP_C:
				executeCompareA(operand: virtualMachine.processor.registers.C.value, using: virtualMachine)
				return 4
			case .CP_D:
				executeCompareA(operand: virtualMachine.processor.registers.D.value, using: virtualMachine)
				return 4
			case .CP_E:
				executeCompareA(operand: virtualMachine.processor.registers.E.value, using: virtualMachine)
				return 4
			case .CP_H:
				executeCompareA(operand: virtualMachine.processor.registers.H.value, using: virtualMachine)
				return 4
			case .CP_L:
				executeCompareA(operand: virtualMachine.processor.registers.L.value, using: virtualMachine)
				return 4
			case .CP_$HL:
				let operand = virtualMachine.memory.read(virtualMachine.processor.registers.HL.value)
				executeCompareA(operand: operand, using: virtualMachine)
				return 7
			case .CP_A:
				executeCompareA(operand: virtualMachine.processor.registers.A.value, using: virtualMachine)
				return 4
			case .RET_NZ:
				// If the zero flag is not set, load the value at the top of
				// the stack into the program counter, effectively returning
				// from a subroutine.
				//
				if virtualMachine.processor.registers.F[.zero] == false {
					virtualMachine.processor.registers.PC.value = popStack16(from: virtualMachine)
					return 11
				}
				
				return 5

			case .POP_BC:
				// Pops the values from the stack into the BC register, and
				// increments the stack pointer by two.
				//
				virtualMachine.processor.registers.BC.value = popStack16(from: virtualMachine)
				
				return 10
				
			case .JP_NZ_nn(let immediate):
				// If the zero flag is not set, set the program counter to the
				// immediate value, effectively performing a jump.
				//
				if virtualMachine.processor.registers.F[.zero] == false {
					virtualMachine.processor.registers.PC.value = immediate
				}

				return 10
			
			case .JP_nn(let immediate):
				// Set the program counter to the immediate value, effectively
				// performing a jump.
				//
				virtualMachine.processor.registers.PC.value = immediate
				return 10
			
			case .CALL_NZ_nn(let immediate):
				// If the zero flag is not set, load the immediate value into
				// the program counter, and push the program counter onto the
				// stack.
				//
				if virtualMachine.processor.registers.F[.zero] == false {
					pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
					virtualMachine.processor.registers.PC.value = immediate
					
					return 17
				}
				
				return 10
				
			case .PUSH_BC:
				// Push the value of the BC register onto the stack.
				//
				pushStack16(virtualMachine.processor.registers.BC.value, onto: virtualMachine)
				return 11
			
			case .ADD_A_n(let immediate):
				executeAddA(operand: immediate, carryIn: false, using: virtualMachine)
				return 7
			case .RST_00H:
				// Pushes the program counter onto the stack, and excution is
				// transferred to 0x00.
				//
				pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
				virtualMachine.processor.registers.PC = 0x00
				return 11
			
			case .RET_Z:
				// If the zero flag is set, load the value at the top of the
				// stack into the program counter, effectively returning from a
				// subroutine.
				//
				if virtualMachine.processor.registers.F[.zero] {
					virtualMachine.processor.registers.PC.value = popStack16(from: virtualMachine)
					return 11
				}
				
				return 5
				
			case .RET:
				// Load the value at the top of the stack into the program
				// counter, effectively returning from a subroutine.
				//
				virtualMachine.processor.registers.PC.value = popStack16(from: virtualMachine)
				return 10
				
			case .JP_Z_nn(let immediate):
				// If the zero flag is set, set the program counter to the
				// immediate value, effectively performing a jump.
				//
				if virtualMachine.processor.registers.F[.zero] {
					virtualMachine.processor.registers.PC.value = immediate
				}

				return 10

			case .CB(let opcodes):
				return try opcodes.execute(using: virtualMachine)
			case .CALL_Z_nn(let immediate):
				// If the zero flag is set, load the immediate value into the
				// program counter, and push the program counter onto the stack.
				//
				if virtualMachine.processor.registers.F[.zero] {
					pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
					virtualMachine.processor.registers.PC.value = immediate
					
					return 17
				}
				
				return 10

			case .CALL_nn(let immediate):
				// Load the immediate value into the program counter, and push
				// the program counter onto the stack.
				//
				pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
				virtualMachine.processor.registers.PC.value = immediate
					
				return 17
				
			case .ADC_A_n(let immediate):
				executeAddA(operand: immediate, carryIn: true, using: virtualMachine)
				return 7
			case .RST_08H:
				// Pushes the program counter onto the stack, and excution is
				// transferred to 0x08.
				//
				pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
				virtualMachine.processor.registers.PC = 0x08
				return 11

			case .RET_NC:
				// If the carry flag is not set, load the value at the top of
				// the stack into the program counter, effectively returning
				// from a subroutine.
				//
				if virtualMachine.processor.registers.F[.carry] == false {
					virtualMachine.processor.registers.PC.value = popStack16(from: virtualMachine)
					return 11
				}
				
				return 5
				
			case .POP_DE:
				// Pops the values from the stack into the DE register, and
				// increments the stack pointer by two.
				//
				virtualMachine.processor.registers.DE.value = popStack16(from: virtualMachine)
				
				return 10
				
			case .JP_NC_nn(let immediate):
				// If the carry flag is not set, set the program counter to the
				// immediate value, effectively performing a jump.
				//
				if virtualMachine.processor.registers.F[.carry] == false {
					virtualMachine.processor.registers.PC.value = immediate
				}

				return 10

			case .OUT_$n_A(let port):
				let address = (UInt16(virtualMachine.processor.registers.A.value) << 8) | UInt16(port)
				virtualMachine.ports.write(address, virtualMachine.processor.registers.A.value)
				return 11
			case .CALL_NC_nn(let immediate):
				// If the carry flag is not set, load the immediate value into
				// the program counter, and push the program counter onto the
				// stack.
				//
				if virtualMachine.processor.registers.F[.carry] == false {
					pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
					virtualMachine.processor.registers.PC.value = immediate
					
					return 17
				}
				
				return 10
				
			case .PUSH_DE:
				pushStack16(virtualMachine.processor.registers.DE.value, onto: virtualMachine)
				return 11
			case .SUB_n(let immediate):
				executeSubA(operand: immediate, borrowIn: false, using: virtualMachine)
				return 7
			case .RST_10H:
				// Pushes the program counter onto the stack, and excution is
				// transferred to 0x10.
				//
				pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
				virtualMachine.processor.registers.PC = 0x10
				return 11

			case .RET_C:
				// If the carry flag is set, load the value at the top of the
				// stack into the program counter, effectively returning from
				// a subroutine.
				//
				if virtualMachine.processor.registers.F[.carry] {
					virtualMachine.processor.registers.PC.value = popStack16(from: virtualMachine)
					return 11
				}
				
				return 5

			case .EXX:
				// Swap the BC, DE and HL registers with their alternate
				// registers.
				//
				virtualMachine.processor.registers.swap([.BC, .DE, .HL])
				return 4
				
			case .JP_C_nn(let immediate):
				// If the carry flag is set, set the program counter to the
				// immediate value, effectively performing a jump.
				//
				if virtualMachine.processor.registers.F[.carry] {
					virtualMachine.processor.registers.PC.value = immediate
				}

				return 10

			case .IN_A_$n(let port):
				let address = (UInt16(virtualMachine.processor.registers.A.value) << 8) | UInt16(port)
				virtualMachine.processor.registers.A.value = virtualMachine.ports.read(address)
				return 11
			case .CALL_C_nn(let immediate):
				// If the carry flag is set, load the immediate value into the
				// program counter, and push the program counter onto the stack.
				//
				if virtualMachine.processor.registers.F[.carry] {
					pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
					virtualMachine.processor.registers.PC.value = immediate
					
					return 17
				}
				
				return 10
			case .DD(let opcodes):
				return try opcodes.execute(using: virtualMachine)
			case .SBC_A_n(let immediate):
				executeSubA(operand: immediate, borrowIn: true, using: virtualMachine)
				return 7
			case .RST_18H:
				// Pushes the program counter onto the stack, and excution is
				// transferred to 0x18.
				//
				pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
				virtualMachine.processor.registers.PC = 0x18
				return 11
			
			case .RET_PO:
				// If the parity/overflow flag is not set, load the value at the
				// top of the stack into the program counter, effectively
				// returning from a subroutine.
				//
				if virtualMachine.processor.registers.F[.parityOverflow] == false {
					virtualMachine.processor.registers.PC.value = popStack16(from: virtualMachine)
					return 11
				}
				
				return 5

			case .POP_HL:
				// Pops the values from the stack into the HL register, and
				// increments the stack pointer by two.
				//
				virtualMachine.processor.registers.HL.value = popStack16(from: virtualMachine)
				
				return 10
				
			case .JP_PO_nn(let immediate):
				// If the parity/overflow flag is not set, set the program
				// counter to the immediate value, effectively performing a jump.
				//
				if virtualMachine.processor.registers.F[.parityOverflow] == false {
					virtualMachine.processor.registers.PC.value = immediate
				}

				return 10

			case .EX_$SP_HL:
				// Exchange the HL register with the value at the memory address
				// pointed to by the SP register.
				//
				let address: UInt16 = virtualMachine.processor.registers.SP.value
				let value: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: address)
				
				virtualMachine.memory.write(value: virtualMachine.processor.registers.HL.value, to: address)
				virtualMachine.processor.registers.HL.value = value
				
				return 19
			
			case .CALL_PO_nn(let immediate):
				// If the parity/overflow flag is not set, load the immediate
				// value into the program counter, and push the program counter
				// onto the stack.
				//
				if virtualMachine.processor.registers.F[.parityOverflow] == false {
					pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
					virtualMachine.processor.registers.PC.value = immediate
					
					return 17
				}
				
				return 10

			case .PUSH_HL:
				// Push the value of the HL register onto the stack.
				//
				pushStack16(virtualMachine.processor.registers.HL.value, onto: virtualMachine)
				return 11
			
			case .AND_n(let immediate):
				executeLogicalA(result: virtualMachine.processor.registers.A.value & immediate, halfCarry: true, using: virtualMachine)
				return 7
			case .RST_20H:
				// Pushes the program counter onto the stack, and excution is
				// transferred to 0x20.
				//
				pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
				virtualMachine.processor.registers.PC = 0x20
				return 11

			case .RET_PE:
				// If the parity/overflow flag is set, load the value at the top
				// of the stack into the program counter, effectively returning
				// from a subroutine.
				//
				if virtualMachine.processor.registers.F[.parityOverflow] {
					virtualMachine.processor.registers.PC.value = popStack16(from: virtualMachine)
					return 11
				}
				
				return 5

			case .JP_$HL:
				// Jump the value stored in the HL register.
				//
				let target = virtualMachine.processor.registers.HL.value
				virtualMachine.processor.registers.PC.value = target
				return 4
				
			case .JP_PE_nn(let immediate):
				// If the parity/overflow flag is set, set the program counter
				// to the immediate value, effectively performing a jump.
				//
				if virtualMachine.processor.registers.F[.parityOverflow] {
					virtualMachine.processor.registers.PC.value = immediate
				}

				return 10
				
			case .EX_DE_HL:
				// Exchange the DE register with the the HL register.
				//
				let de = virtualMachine.processor.registers.DE.value
				let hl = virtualMachine.processor.registers.HL.value
				virtualMachine.processor.registers.DE.value = hl
				virtualMachine.processor.registers.HL.value = de
				return 4

			case .CALL_PE_nn(let immediate):
				// If the parity/overflow flag is set, load the immediate value
				// into the program counter, and push the program counter onto
				// the stack.
				//
				if virtualMachine.processor.registers.F[.parityOverflow] {
					pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
					virtualMachine.processor.registers.PC.value = immediate
					
					return 17
				}
				
				return 10
				
			case .ED(let opcodes):
				return try opcodes.execute(using: virtualMachine)
			case .XOR_n(let immediate):
				executeLogicalA(result: virtualMachine.processor.registers.A.value ^ immediate, halfCarry: false, using: virtualMachine)
				return 7
			case .RST_28H:
				// Pushes the program counter onto the stack, and excution is
				// transferred to 0x28.
				//
				pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
				virtualMachine.processor.registers.PC = 0x28
				return 11

			case .RET_P:
				// If the sign flag is not set, load the value at the top of the
				// stack into the program counter, effectively returning from a
				// subroutine.
				//
				if virtualMachine.processor.registers.F[.sign] == false {
					virtualMachine.processor.registers.PC.value = popStack16(from: virtualMachine)
					return 11
				}
				
				return 5

			case .POP_AF:
				// Pops the values from the stack into the AF register, and
				// increments the stack pointer by two.
				//
				virtualMachine.processor.registers.AF.value = popStack16(from: virtualMachine)
				
				return 10
				
			case .JP_P_nn(let immediate):
				// If the sign flag is not set, set the program counter
				// to the immediate value, effectively performing a jump.
				//
				if virtualMachine.processor.registers.F[.sign] == false {
					virtualMachine.processor.registers.PC.value = immediate
				}

				return 10
			case .DI:
				virtualMachine.processor.maskableInterruptsEnabled = false
				virtualMachine.processor.maskableInterruptsShadowEnabled = false
				virtualMachine.processor.deferredInterruptEnableSteps = 0
				return 4
			case .CALL_P_nn(let immediate):
				// If the sign flag is not set, load the immediate value into
				// the program counter, and push the program counter onto the
				// stack.
				//
				if virtualMachine.processor.registers.F[.sign] == false {
					pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
					virtualMachine.processor.registers.PC.value = immediate
					
					return 17
				}
				
				return 10
				
			case .PUSH_AF:
				// Push the value of the AF register onto the stack.
				//
				pushStack16(virtualMachine.processor.registers.AF.value, onto: virtualMachine)
				return 11
			
			case .OR_n(let immediate):
				executeLogicalA(result: virtualMachine.processor.registers.A.value | immediate, halfCarry: false, using: virtualMachine)
				return 7
			case .RST_30H:
				// Pushes the program counter onto the stack, and excution is
				// transferred to 0x30.
				//
				pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
				virtualMachine.processor.registers.PC = 0x30
				return 11

			case .RET_M:
				// If the sign flag is set, load the value at the top of the
				// stack into the program counter, effectively returning from a
				// subroutine.
				//
				if virtualMachine.processor.registers.F[.sign] {
					virtualMachine.processor.registers.PC.value = popStack16(from: virtualMachine)
					return 11
				}
				
				return 5

			case .LD_SP_HL:
				// Copies the HL register into the SP register.
				//
				let hl = virtualMachine.processor.registers.HL.value
				virtualMachine.processor.registers.SP.value = hl
				return 6

			case .JP_M_nn(let immediate):
				// If the zero flag is set, set the program counter to the
				// immediate value, effectively performing a jump.
				//
				if virtualMachine.processor.registers.F[.sign] {
					virtualMachine.processor.registers.PC.value = immediate
				}

				return 10
			case .EI:
				virtualMachine.processor.deferredInterruptEnableSteps = 2
				return 4
			case .CALL_M_nn(let immediate):
				// If the sign flag is set, load the immediate value into the
				// program counter, and push the program counter onto the stack.
				//
				if virtualMachine.processor.registers.F[.sign] {
					pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
					virtualMachine.processor.registers.PC.value = immediate
					
					return 17
				}
				
				return 10
				
			case .FD(let opcodes):
				return try opcodes.execute(using: virtualMachine)
			case .CP_n(let immediate):
				executeCompareA(operand: immediate, using: virtualMachine)
				return 7
			case .RST_38H:
				// Pushes the program counter onto the stack, and excution is
				// transferred to 0x38.
				//
				pushStack16(virtualMachine.processor.registers.PC.value, onto: virtualMachine)
				virtualMachine.processor.registers.PC = 0x38
				return 11

			case .unknown:
				// Unknown instructions are handled as NOP instructions, and
				// by extension do nothing.
				//
				return 4
		}
	}

	private func pushStack16(_ value: UInt16, onto virtualMachine: any Z80CompatibleVirtualMachine) {
		virtualMachine.processor.registers.SP.value &-= 2
		virtualMachine.memory.write(value: value, to: virtualMachine.processor.registers.SP.value)
	}

	private func popStack16(from virtualMachine: any Z80CompatibleVirtualMachine) -> UInt16 {
		let value: UInt16 = virtualMachine.memory.read(valueOfType: UInt16.self, from: virtualMachine.processor.registers.SP.value)
		virtualMachine.processor.registers.SP.value &+= 2
		return value
	}

	private func executeAddA(operand: UInt8, carryIn: Bool, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let accumulator = virtualMachine.processor.registers.A.value
		let carry = carryIn && virtualMachine.processor.registers.F[.carry] ? UInt16(1) : UInt16(0)
		let sum = UInt16(accumulator) + UInt16(operand) + carry
		let result = UInt8(truncatingIfNeeded: sum)

		virtualMachine.processor.registers.A.value = result
		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = ((accumulator & 0x0F) + (operand & 0x0F) + UInt8(carry)) > 0x0F
		virtualMachine.processor.registers.F[.bit3] = (result & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = ((~(accumulator ^ operand) & (accumulator ^ result)) & 0x80) != 0
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.carry] = sum > 0xFF
	}

	private func executeSubA(operand: UInt8, borrowIn: Bool, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let accumulator = virtualMachine.processor.registers.A.value
		let borrow = borrowIn && virtualMachine.processor.registers.F[.carry] ? UInt8(1) : UInt8(0)
		let result = accumulator &- operand &- borrow

		virtualMachine.processor.registers.A.value = result
		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = (accumulator & 0x0F) < ((operand & 0x0F) &+ borrow)
		virtualMachine.processor.registers.F[.bit3] = (result & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = (((accumulator ^ operand) & (accumulator ^ result)) & 0x80) != 0
		virtualMachine.processor.registers.F[.addSubtract] = true
		virtualMachine.processor.registers.F[.carry] = UInt16(accumulator) < (UInt16(operand) + UInt16(borrow))
	}

	private func executeLogicalA(result: UInt8, halfCarry: Bool, using virtualMachine: any Z80CompatibleVirtualMachine) {
		virtualMachine.processor.registers.A.value = result
		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (result & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = halfCarry
		virtualMachine.processor.registers.F[.bit3] = (result & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = result.nonzeroBitCount.isMultiple(of: 2)
		virtualMachine.processor.registers.F[.addSubtract] = false
		virtualMachine.processor.registers.F[.carry] = false
	}

	private func executeCompareA(operand: UInt8, using virtualMachine: any Z80CompatibleVirtualMachine) {
		let accumulator = virtualMachine.processor.registers.A.value
		let result = accumulator &- operand

		virtualMachine.processor.registers.F[.sign] = (result & 0x80) != 0
		virtualMachine.processor.registers.F[.zero] = result == 0
		virtualMachine.processor.registers.F[.bit5] = (operand & 0x20) != 0
		virtualMachine.processor.registers.F[.halfCarry] = (accumulator & 0x0F) < (operand & 0x0F)
		virtualMachine.processor.registers.F[.bit3] = (operand & 0x08) != 0
		virtualMachine.processor.registers.F[.parityOverflow] = (((accumulator ^ operand) & (accumulator ^ result)) & 0x80) != 0
		virtualMachine.processor.registers.F[.addSubtract] = true
		virtualMachine.processor.registers.F[.carry] = accumulator < operand
	}
}
