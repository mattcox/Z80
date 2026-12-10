//
//  Z80CPU.swift
//  Z80Core
//
//  Created by Matt Cox on 07/12/2026.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

/// A Zilog Z80, accurate to the T-state, for any machine.
///
/// The CPU is a plain struct of registers. It owns no memory: each
/// ``step(_:)`` fetches, decodes and executes one instruction (or accepts one
/// interrupt) against a ``Z80Bus`` the machine passes in, making every
/// memory and I/O access at the T-state the real chip would.
///
/// ```swift
/// var cpu = Z80CPU()
/// var bus = MyMachineBus()
/// cpu.run(until: 70_000, &bus) // a 20 ms frame at 3.5 MHz
/// ```
///
/// Undocumented behaviour is modelled: the undocumented flags (bits 3 and 5,
/// including via MEMPTR and Q, and the flags of a block instruction that
/// repeats), `SLL`, the `IXH`/`IXL`/`IYH`/`IYL` halves, the
/// register copies of `DD CB`/`FD CB` instructions, and unused `ED` opcodes,
/// which act as 8 T-state `NOP`s. Nothing throws.
///
/// All of the CPU is `@inlinable`, so it specialises for each machine's bus
/// even though it lives in its own module.
///
public struct Z80CPU: Sendable {
/// The accumulator.
///
	public var a: UInt8

/// The flags. See ``Flag``.
///
	public var f: UInt8

/// The B register, also the counter for `DJNZ` and the block instructions.
///
	public var b: UInt8

/// The C register, also the port for `IN r,(C)` and `OUT (C),r`.
///
	public var c: UInt8

/// The D register.
///
	public var d: UInt8

/// The E register.
///
	public var e: UInt8

/// The H register.
///
	public var h: UInt8

/// The L register.
///
	public var l: UInt8

/// The alternate register set, swapped in by `EX AF,AF'` and `EXX`.
///
	public var afAlternate: UInt16

/// The alternate `BC`, swapped in by `EXX`.
///
	public var bcAlternate: UInt16

/// The alternate `DE`, swapped in by `EXX`.
///
	public var deAlternate: UInt16

/// The alternate `HL`, swapped in by `EXX`.
///
	public var hlAlternate: UInt16

/// Index register IX, used in place of HL after a `DD` prefix.
///
	public var ix: UInt16

/// Index register IY, used in place of HL after an `FD` prefix.
///
	public var iy: UInt16

/// The stack pointer.
///
	public var sp: UInt16

/// The program counter: the address of the next byte to fetch.
///
	public var pc: UInt16

/// The interrupt vector base, used in IM 2.
///
	public var i: UInt8

/// The memory refresh counter: the low 7 bits count M1 cycles; bit 7 is
/// only changed by `LD R,A`.
///
	public var r: UInt8

/// MEMPTR, the hidden register the CPU uses for address arithmetic. It
/// can't be read directly, but leaks into the undocumented flags of
/// `BIT n,(HL)`.
///
	public var wz: UInt16

/// Q, the hidden latch of the flags the last instruction set: F if it set
/// any, 0 if not. It can't be read directly, but `SCF` and `CCF` take bits 3
/// and 5 from `(Q ^ F) | A`, so after an instruction that set the flags they
/// come from A alone.
///
	public var q: UInt8

/// What ``q`` becomes when the current instruction ends.
///
	@usableFromInline
	var nextQ: UInt8

/// Whether maskable interrupts are accepted.
///
	public var iff1: Bool

/// A copy of `iff1` that NMI preserves and `RETN` restores.
///
	public var iff2: Bool

/// 0, 1 or 2.
///
	public var interruptMode: UInt8

/// Whether the CPU is in `HALT`, repeating the instruction until an
/// interrupt.
///
	public var isHalted: Bool

/// The level of the INT pin, set and cleared by the machine: `true` while
/// a device is asking for an interrupt. It is accepted when `iff1` is set,
/// at the end of an instruction, and stays asserted until the device drops
/// it.
///
	public var interruptLine: Bool

/// Whether an NMI has been requested and not yet taken. NMI is
/// edge-triggered, so ``requestNonMaskableInterrupt()`` latches it here.
///
	public var isNonMaskableInterruptPending: Bool

/// Set by `EI` for one instruction: interrupts aren't accepted until the
/// instruction after it has run, so `EI; RET` always returns.
///
	public var isAfterEI: Bool {
		get {
			afterInstruction & Self.afterEI != 0
		}
		set {
			afterInstruction = newValue ? afterInstruction | Self.afterEI : afterInstruction & ~Self.afterEI
		}
	}

/// Set by `LD A,I` and `LD A,R` for one instruction. Their P/V flag is a
/// copy of `iff2`, but on an NMOS Z80 an interrupt accepted straight after
/// clears it, so code that tests it to put interrupts back as they were
/// leaves them off, as Fuse has it.
///
	public var isAfterIFF2Read: Bool {
		get {
			afterInstruction & Self.afterIFF2Read != 0
		}
		set {
			afterInstruction = newValue ? afterInstruction | Self.afterIFF2Read : afterInstruction & ~Self.afterIFF2Read
		}
	}

// What the last instruction leaves for the next to see, cleared before
// each: ``isAfterEI`` and ``isAfterIFF2Read``, in one byte so a single
// store clears both.
//
	@usableFromInline
	var afterInstruction: UInt8

// The bits of afterInstruction.
//
	@usableFromInline
	static let afterEI: UInt8 = 0x01
	@usableFromInline
	static let afterIFF2Read: UInt8 = 0x02

/// T-states counted since the machine last reset it. The machine owns
/// this: a machine with video frames can subtract a frame's length every
/// frame, so it stays the T-state within the frame.
///
	public var cycles: Int

/// A CPU as at power-on: `AF` and `SP` are `FFFF`, everything else is
/// clear, and execution starts at `0000`.
///
	public init() {
		a = 0xFF
		f = 0xFF
		b = 0
		c = 0
		d = 0
		e = 0
		h = 0
		l = 0
		afAlternate = 0
		bcAlternate = 0
		deAlternate = 0
		hlAlternate = 0
		ix = 0
		iy = 0
		sp = 0xFFFF
		pc = 0
		i = 0
		r = 0
		wz = 0
		q = 0
		nextQ = 0
		iff1 = false
		iff2 = false
		interruptMode = 0
		isHalted = false
		interruptLine = false
		isNonMaskableInterruptPending = false
		afterInstruction = 0
		cycles = 0
	}

/// What the RESET pin does: execution restarts at `0000` in IM 0 with
/// interrupts disabled. Other registers keep their values, as on the real
/// chip.
///
	@inlinable
	public mutating func reset() {
		pc = 0
		i = 0
		r = 0
		iff1 = false
		iff2 = false
		interruptMode = 0
		isHalted = false
		isNonMaskableInterruptPending = false
		afterInstruction = 0
	}

/// Latches a non-maskable interrupt, taken at the end of the current
/// instruction whatever `iff1` says.
///
	@inlinable
	public mutating func requestNonMaskableInterrupt() {
		isNonMaskableInterruptPending = true
	}

/// Runs one instruction, or accepts one interrupt, and returns the T-states
/// it took (also added to ``cycles``).
///
/// - Parameters:
///   - bus: What the CPU is wired to.
///
/// - Returns: The T-states it took.
///
	@inlinable
	@discardableResult
	public mutating func step<Bus: Z80Bus>(_ bus: inout Bus) -> Int {
		let start = cycles
		nextQ = 0
		if isNonMaskableInterruptPending {
			acceptNonMaskableInterrupt(&bus)
		}
		else if interruptLine && iff1 && afterInstruction & Self.afterEI == 0 {
			if afterInstruction & Self.afterIFF2Read != 0 {
				f &= ~Flag.parityOverflow
			}
			acceptInterrupt(&bus)
		}
		else {
			afterInstruction = 0
			execute(fetchOpcode(&bus), &bus)
		}
		q = nextQ
		return cycles - start
	}

/// Runs whole instructions until ``cycles`` reaches `cycle`. The last one
/// may overrun it; the overrun stays in ``cycles``.
///
/// - Parameters:
///   - cycle: The T-state to run to.
///   - bus: What the CPU is wired to.
///
	@inlinable
	public mutating func run<Bus: Z80Bus>(until cycle: Int, _ bus: inout Bus) {
		while cycles < cycle {
			step(&bus)
		}
	}

/// NMI: an M1 cycle whose opcode is ignored, then `RST 66h`, keeping
/// `iff2` so `RETN` can restore interrupts. 11 T-states.
///
/// - Parameters:
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func acceptNonMaskableInterrupt<Bus: Z80Bus>(_ bus: inout Bus) {
		isNonMaskableInterruptPending = false
		leaveHalt()
		cycles &+= bus.opcodeFetchWaitStates(pc, at: cycles) &+ 5
		incrementRefresh()
		iff1 = false
		push(pc, &bus)
		pc = 0x0066
		wz = pc
	}

/// INT: an acknowledge cycle (an M1 cycle with two wait states) that reads
/// a byte from the bus, then the interrupt mode's response.
///
/// - Parameters:
///   - bus: What the CPU is wired to.
///
	@inlinable
	mutating func acceptInterrupt<Bus: Z80Bus>(_ bus: inout Bus) {
		leaveHalt()
		iff1 = false
		iff2 = false
		incrementRefresh()
		let dataBus = bus.acknowledgeInterrupt(at: cycles)
		switch interruptMode {
			case 0:
				// The byte is executed as an instruction, usually an RST.
				// Operands of longer instructions are read from memory at PC,
				// which real hardware would take from the data bus instead.
				//
				cycles &+= 6
				execute(dataBus, &bus)
			case 1:
				cycles &+= 7
				push(pc, &bus)
				pc = 0x0038
				wz = pc
			default:
				cycles &+= 7
				push(pc, &bus)
				let vector = UInt16(i) << 8 | UInt16(dataBus)
				pc = readWord(vector, &bus)
				wz = pc
		}
	}

/// `HALT` keeps PC on itself while it repeats; an interrupt moves past it.
///
	@inlinable
	mutating func leaveHalt() {
		if isHalted {
			isHalted = false
			pc &+= 1
		}
	}
}
