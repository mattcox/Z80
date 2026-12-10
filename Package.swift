// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
	name: "Z80",
	platforms: [
		.macOS(.v14),
		.iOS(.v17),
		.tvOS(.v17),
		.macCatalyst(.v17),
		.visionOS(.v1)
	],
	products: [
		.library(
			name: "Z80Core",
			targets: [
				"Z80Core"
			]
		),
		.library(
			name: "Z80Disassembly",
			targets: [
				"Z80Disassembly"
			]
		),
		.library(
			name: "Z80OpcodeDescription",
			targets: [
				"Z80OpcodeDescription"
			]
		),
		.executable(
			name: "Z80OpcodeParser",
			targets: [
				"Z80OpcodeParser"
			]
		)
	],
	dependencies: [
		// Builds the documentation, with `swift package generate-documentation`.
		.package(
			url: "https://github.com/swiftlang/swift-docc-plugin",
			from: Version(1, 4, 0)
		),
		.package(
			url: "https://github.com/mattcox/EmulatorKit",
			from: Version(0, 1, 0)
		),
		.package(
			url: "https://github.com/mattcox/Pack",
			from: Version(1, 0, 0)
		),
		.package(
			url: "https://github.com/mattcox/StringBuilder",
			from: Version(0, 0, 2)
		),
		.package(
			url: "https://github.com/apple/swift-argument-parser",
			from: Version(1, 4, 0)
		)
	],
	targets: [
		// The Z80 for every machine: no dependencies, builds in Embedded
		// Swift.
		.target(
			name: "Z80Core"
		),
		.target(
			name: "Z80Disassembly",
			dependencies: [
				"EmulatorKit",
				"Pack"
			]
		),
		.target(
			name: "Z80OpcodeDescription",
			dependencies: [
				"EmulatorKit",
				"Pack",
				"StringBuilder"
			]
		),
		.executableTarget(
			name: "Z80OpcodeParser",
			dependencies: [
				.product(name: "ArgumentParser", package: "swift-argument-parser"),
				.target(name: "Z80OpcodeDescription")
			]
		),
		.testTarget(
			name: "Z80DisassemblyTests",
			dependencies: [
				"Z80Disassembly"
			]
		),
		.testTarget(
			name: "Z80Tests",
			dependencies: [
				"Z80Core",
				"Z80Disassembly"
			],
			resources: [
				.copy("Resources")
			]
		)
	]
)
