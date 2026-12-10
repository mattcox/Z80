//
//  Application.swift
//  Z80OpcodeParser
//
//  Created by Matt Cox on 29/07/2024.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import ArgumentParser
import Foundation
import Z80OpcodeDescription

/// Generates the opcode decoders, disassembly extensions and documentation
/// from a JSON description of the Z80's instructions.
///
@main
struct Application: AsyncParsableCommand {
	static let configuration = CommandConfiguration(
		abstract: "Outputs swift source files and documentation for a series of opcodes.",
		discussion: "Given a JSON file containing categories of opcode defintions, generates swift files and documentation for each opcode."
	)

/// The JSON file that describes the opcodes.
///
	@Option(name: .shortAndLong, help: "The path to a JSON file that defines Z80 opcodes.", transform: URL.init(fileURLWithPath:))
	var input: URL
	
/// Where the files go. Defaults to the current directory.
///
	@Option(name: .shortAndLong, help: "An optional path to a directory to write the output files. If this is not defined, the current directory will be used.", transform: URL.init(fileURLWithPath:))
	var output: URL?
	
/// Where the disassembly extensions go. Defaults to ``output``.
///
	@Option(help: "An optional separate directory for the disassembly extension files. If this is not defined, the output directory is used.", transform: URL.init(fileURLWithPath:))
	var disassemblyOutput: URL?
	
/// Whether to write Swift sources.
///
	@Flag(name: .shortAndLong, help: "Output swift source files for the opcode definitions: the decoder and the disassembly extensions, both for Z80Disassembly.")
	var swift: Bool = false
	
/// Whether to write documentation.
///
	@Flag(name: .shortAndLong, help: "Output documentation files for each opcode definition.")
	var docs: Bool = false

/// Checks the input file and output directories exist.
///
/// - Throws: ``ApplicationError`` if one doesn't.
///
	func validate() throws {
		guard FileManager.default.fileExists(atPath: input.path()) else {
			throw ApplicationError.fileNotFound(at: input)
		}
		
		for directory in [output, disassemblyOutput].compactMap({ $0 }) {
			var isDirectory: ObjCBool = ObjCBool(false)
			guard FileManager.default.fileExists(atPath: directory.path(), isDirectory: &isDirectory), isDirectory.boolValue else {
				throw ApplicationError.notADirectory(directory)
			}
		}
	}

/// Writes the files asked for.
///
/// - Throws: An error if the input can't be decoded or a file can't be
/// written.
///
	mutating func run() async throws {
		guard swift || docs else {
			// Nothing to do...
			//
			return
		}
		
		// The output path is a directory, and if it's not defined the current
		// working directory is used.
		//
		let output = output ?? URL(filePath: FileManager.default.currentDirectoryPath)
		
		// Read the opcode JSON file.
		//
		let categories = try JSONDecoder().decode([Z80OpcodeDescription.Category].self, from: Data(contentsOf: input))
		
		// If the output requested is a swift file, generate a swift file for
		// each category.
		//
		if swift {
			let disassemblyOutput = disassemblyOutput ?? output
			for category in categories {
				let url = output.appending(component: category.coreFileName)
				try String(syntaxFor: category).write(to: url, atomically: true, encoding: .utf8)
				
				let disassemblyURL = disassemblyOutput.appending(component: category.disassemblyFileName)
				try String(disassemblySyntaxFor: category).write(to: disassemblyURL, atomically: true, encoding: .utf8)
			}
		}
		
		// If the output requested is a documentation file, generate an md file
		// for each category.
		//
		if docs {
			let sharedMnemonics = Z80OpcodeDescription.Category.sharedMnemonics(in: categories)
			for category in categories {
				let url = output.appending(component: category.username).appendingPathExtension("md")
				try String(documentationFor: category, sharedMnemonics: sharedMnemonics).write(to: url, atomically: true, encoding: .utf8)
				
				let categoryURL = output.appending(component: category.username)
				if FileManager.default.fileExists(atPath: categoryURL.path()) == false {
					try FileManager.default.createDirectory(at: categoryURL, withIntermediateDirectories: true)
				}
				
				// For each opcode, write out an md file to the subdirectory.
				//
				for opcode in category.uniqueOpcodes {
					let url = categoryURL.appending(component: category.articleName(for: opcode, sharedMnemonics: sharedMnemonics)).appendingPathExtension("md")
					try String(documentationFor: opcode, in: category).write(to: url, atomically: true, encoding: .utf8)
				}
			}
		}
	}
}
