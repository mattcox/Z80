# Z80

<p align="center">
    <img src="https://img.shields.io/badge/Swift-orange.svg" alt="Swift" />
    <a href="https://swift.org/package-manager">
        <img src="https://img.shields.io/badge/swiftpm-compatible-brightgreen.svg?style=flat" alt="Swift Package Manager" />
    </a>
</p>

Welcome to **Z80**, a Swift package that emulates the Zilog Z80 CPU accurately to the T-state, and disassembles Z80 code.

The CPU core knows nothing about the machine it's in. A machine describes its memory, I/O ports, wait states and interrupt controller once, as a type conforming to `Z80Bus`, and the core is generic over it, so every access is resolved at compile time and inlined. The core has no dependency on Foundation and builds in Embedded Swift, so the same code runs on a Mac and on a microcontroller.

It passes Fuse's per-instruction tests, including their bus timing, and Frank Cringle's zexdoc and zexall exercisers.

## What's in the package

| Library | What it does |
|---|---|
| `Z80Core` | The CPU: every documented and undocumented instruction and flag, including MEMPTR and Q, the `R` register, interrupt modes 0, 1 and 2, the NMI, and HALT. Every machine cycle tells the bus which T-state it starts on, so a machine can add contention and draw the screen up to the exact moment of each access. |
| `Z80Disassembly` | Disassembles Z80 code into text. |
| `Z80OpcodeDescription` | The opcode definitions the disassembler and its documentation are generated from. |

`Z80OpcodeParser` is the command-line tool that generates the disassembler's source and documentation from `Opcodes.json`.

## Usage

### Wiring the CPU to a machine

A bus needs only memory and I/O. Everything else (wait states, opcode fetches, interrupt acknowledge) has a default that costs nothing.

```swift
import Z80Core

struct Computer: Z80Bus {
	var memory = [UInt8](repeating: 0, count: 0x10000)

	mutating func read(_ address: UInt16, at cycle: Int) -> UInt8 {
		memory[Int(address)]
	}

	mutating func write(_ address: UInt16, _ value: UInt8, at cycle: Int) {
		memory[Int(address)] = value
	}

	mutating func input(_ port: UInt16, at cycle: Int) -> UInt8 {
		0xFF
	}

	mutating func output(_ port: UInt16, _ value: UInt8, at cycle: Int) {
	}
}

var cpu = Z80CPU()
var computer = Computer()

// LD A,42 / HALT
computer.memory.replaceSubrange(0..<3, with: [0x3E, 0x2A, 0x76])

cpu.run(until: 100, &computer)
print(cpu.a, cpu.isHalted)  // 42 true
```

`step(_:)` runs one instruction and returns the T-states it took. `run(until:_:)` runs whole instructions until `cycles` reaches a T-state, which is how a machine runs a frame.

### Interrupts

The maskable interrupt is a line the machine raises and lowers, as the hardware does:

```swift
cpu.interruptLine = true
```

The CPU takes it between instructions when interrupts are enabled, in the mode `IM` set. In mode 2, or mode 0, the bus supplies the byte the interrupting device puts on the data bus, through `acknowledgeInterrupt(at:)`. The NMI is an edge, `requestNonMaskableInterrupt()`.

### Timing

The CPU adds the standard length of each machine cycle itself. The bus only adds extra T-states, through the `…WaitStates` requirements, which the CPU asks just before the cycle they delay. A Spectrum uses these for the ULA's contended memory; a machine without wait states leaves them out.

## Documentation

The documentation is at [mattcox.github.io/Z80](https://mattcox.github.io/Z80/).

## Installation

Z80 is distributed using the [Swift Package Manager](https://swift.org/package-manager). To install it within another Swift package, add it as a dependency within your `Package.swift` manifest:

```swift
let package = Package(
    // . . .
    dependencies: [
        .package(url: "https://github.com/mattcox/Z80.git", branch: "main")
    ],
    // . . .
)
```

Then add the library you need, such as `Z80Core`, to your target's dependencies, and import it:

```swift
import Z80Core
```

Z80 requires a Swift 6 toolchain. It depends on [EmulatorKit](https://github.com/mattcox/EmulatorKit).

## Acknowledgements

- Sean Young's *The Undocumented Z80 Documented*, for the undocumented instructions and flags.
- The research into MEMPTR by boo_boo and Vladimir Kladov, and into Q and the flags of `SCF` and `CCF` by Patrik Rak.
- [Fuse](https://fuse-emulator.sourceforge.net), the Free Unix Spectrum Emulator, by Philip Kendall and contributors, whose CPU emulation was a reference for timing and behaviour.

The test data in `Tests/Z80Tests/Resources` isn't part of the library and keeps its own licence: Fuse's Z80 tests and Frank D. Cringle's zexdoc and zexall are under the GNU General Public License, version 2 or later. That folder's README gives their sources.

## License

Z80 is available under the MIT License. See [LICENSE](LICENSE).
