# Wiring a Z80 into a machine

Give the CPU a bus, run it, and drive its interrupt pins.

## Overview

A machine owns two things: a ``Z80CPU`` and a struct conforming to
``Z80Bus``. The bus is everything the CPU's pins reach: memory, I/O ports,
wait-state logic and the interrupt controller. The CPU borrows it for each
instruction, so the two can be stored side by side:

```swift
import Z80Core

struct Machine {
    var cpu = Z80CPU()
    var bus = FlatBus()

    mutating func runFrame() {
        cpu.run(until: 70_000, &bus)
        cpu.cycles -= 70_000
    }
}
```

### The smallest bus

Four requirements are all a bus must implement. This one is 64 KiB of RAM
and no devices:

```swift
struct FlatBus: Z80Bus {
    var memory = [UInt8](repeating: 0, count: 65_536)

    func read(_ address: UInt16, at cycle: Int) -> UInt8 {
        memory[Int(address)]
    }

    mutating func write(_ address: UInt16, _ value: UInt8, at cycle: Int) {
        memory[Int(address)] = value
    }

    func input(_ port: UInt16, at cycle: Int) -> UInt8 {
        0xFF
    }

    func output(_ port: UInt16, _ value: UInt8, at cycle: Int) {
    }
}
```

The CPU is generic over the bus and every part of it is inlinable, so the
compiler builds a copy of the CPU specialised for `FlatBus`: no protocol
calls are left at runtime, and the requirements you don't implement cost
nothing.

### Time

``Z80CPU/cycles`` counts T-states. ``Z80CPU/step(_:)`` runs one instruction
and returns how long it took; ``Z80CPU/run(until:_:)`` runs whole
instructions up to a T-state. The machine decides what the count means: a
machine with a video frame usually subtracts the frame length each frame, so
``Z80CPU/cycles`` is always the T-state within the current frame.

Every bus call is told the T-state its cycle starts on. That is enough for
devices that need to know *when* an access happens, such as video hardware
drawing the screen up to the moment the CPU writes it.

### Wait states and contention

The CPU adds the standard length of each cycle itself. To slow it down, a bus
implements the wait-state requirements, which the CPU asks just before the
cycle they delay:

- ``Z80Bus/memoryWaitStates(_:at:)`` before each memory cycle, and before
  each internal T-state that leaves an address on the bus. Machines whose
  video hardware shares memory with the CPU contend these.
- ``Z80Bus/opcodeFetchWaitStates(_:at:)`` before each M1 cycle; by default
  the same as a memory cycle. Machines that add a wait state to every M1
  cycle add it here.
- ``Z80Bus/ioWaitStates(_:at:)`` for an I/O cycle, in total.

### Interrupts

- **INT** is a level. Set ``Z80CPU/interruptLine`` while a device wants
  attention and clear it when the device is satisfied. The CPU accepts it at
  the end of an instruction when interrupts are enabled, and not straight
  after `EI`.
- During acceptance the CPU asks ``Z80Bus/acknowledgeInterrupt(at:)`` for
  the byte on the data bus. IM 0 executes it (usually an `RST`), IM 2 uses it
  as the low byte of the vector table address, and IM 1 ignores it.
- **NMI** is an edge. Call ``Z80CPU/requestNonMaskableInterrupt()``; the CPU
  calls `0066h` after the current instruction, whatever the interrupt
  state, and `RETN` returns with interrupts as they were.
- Peripherals in a daisy chain learn that their interrupt has been serviced
  from ``Z80Bus/didReturnFromInterrupt(at:)``, called after `RETI`.

### Saving state

Everything the CPU knows is in its public stored properties, so a snapshot
is a copy of them, and restoring one is setting them back.
