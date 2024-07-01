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
			name: "Z80",
			targets: [
				"Z80"
			]
		),
	],
	dependencies: [
		.package(
			url: "https://github.com/mattcox/EmulatorKit",
			branch: "main"
		),
		.package(
			url: "https://github.com/mattcox/Pack",
			from: Version(1, 0, 0)
		)
	],
	targets: [
		.target(
			name: "Z80",
			dependencies: [
				"EmulatorKit",
				"Pack"
			]
		),
		.testTarget(
			name: "Z80Tests",
			dependencies: [
				"Z80"
			]
		),
	]
)
