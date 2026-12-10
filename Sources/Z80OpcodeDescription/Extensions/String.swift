//
//  String.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 29/07/2024.
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation
import StringBuilder

/// An indentation of a string using either spaces or tabs.
///
enum Indentation {
/// No indentation.
///
	case none
	
/// An indentation using the tab character `\t`.
///
/// - Parameters:
///   - count: The number of tabs to insert into the string.
///
	case tabs(count: Int)
	
/// An indentation using the space character ` `.
///
/// - Parameters:
///   - count: The number of spaces to insert into the string.
///
	case spaces(count: Int)
	
/// An indentation using a single tab character `\t`.
///
	static var tab: Indentation = .tabs(count: 1)
	
/// An indentation using a single space character ` `.
///
	static var space: Indentation = .spaces(count: 1)
	
// Get the indentation as a String.
//
	fileprivate var string: String {
		switch self {
			case .none:
				break
			case .tabs(let count):
				if count > 0 {
					return String(repeating: "\t", count: count)
				}
			case .spaces(let count):
				if count > 0 {
					return String(repeating: " ", count: count)
				}
		}
		
		return ""
	}
}

extension String {
/// Convert a ``Category`` into a string containing the swift source code
/// for the `Z80` module: the opcode enum and its decoder.
///
/// - Parameters:
///   - category: The category to convert into swift source code.
///
	public init(syntaxFor category: Category) {
		self = category.coreSwift
	}

/// Convert a ``Category`` into a string containing the swift source code
/// for its desktop-only disassembly extensions.
///
/// - Parameters:
///   - category: The category to convert.
///
	public init(disassemblySyntaxFor category: Category) {
		self = category.disassemblySwift
	}

/// Convert a ``Category`` into a string containing documentation in docc
/// format documenting the category.
///
/// - Parameters:
///   - category: The category to convert into swift source code.
///   - sharedMnemonics: The mnemonics found in more than one category, whose
///   articles have the category in their names.
///
	public init(documentationFor category: Category, sharedMnemonics: Set<String> = []) {
		self = category.docc(sharedMnemonics: sharedMnemonics)
	}

/// Convert an ``Opcode`` into a string containing documentation in docc
/// format documenting the opcode.
///
/// - Parameters:
///   - opcode: The opcode to convert into swift source code.
///   - category: The category the opcode belongs to.
///
	public init(documentationFor opcode: Opcode, in category: Category) {
		self = opcode.docc(in: category)
	}
}

extension String {
/// Initialize a string from a Date and a string describing a date format.
///
/// For example to convert the distant past into a string with day, month
/// and year components.
/// ```swift
/// let dateAsString = String(date: .distantPast, format: "dd/MM/yyyy")
/// print(dateAsString)	// "30/12/0001"
/// ```
///
/// - Parameters:
///   - date: The date to convert into a string.
///   - format: The date format describe how the date should be converted
///   into a string.
///
	init(date: Date, format: String) {
		let dateFormatter = DateFormatter()
		dateFormatter.dateFormat = format
		self = dateFormatter.string(from: date)
	}
	
/// Build a string using the provided string builder, inserting the provided
/// seperator between each component of the string builder, and the provided
/// indentation at the start of each line.
///
/// - Parameters:
///   - indentation: The indentation to insert before each line of the
///   string.
///   - separator: The separator to insert between each component of the
///   string builder.
///   - contents: The string builder providing the components to build the
///   string.
///
	init(indentation: Indentation = .none, separator: String = "\n", @StringBuilder _ contents: () -> [String]) {
		self = String(separator: separator, contents).prefixedLines(with: indentation.string)
	}

/// Prefix all lines of the string with the provided string.
///
/// - Parameters:
///   - prefix: The prefix string to insert before each line in the string.
///
	mutating func prefixLines(with prefix: String) {
		self = self
			.components(separatedBy: .newlines)
			.map {
				prefix + $0
			}
			.joined(separator: "\n")
	}

/// Prefix all lines of the string with the provided string, returning a
/// new string.
///
/// - Parameters:
///   - prefix: The prefix string to insert before each line in the string.
///
/// - Returns: The string with the prefixed lines.
///
	func prefixedLines(with prefix: String) -> String {
		self
			.components(separatedBy: .newlines)
			.map {
				prefix + $0
			}
			.joined(separator: "\n")
	}
	
/// Word wrap the string at the specified maximum length, inserting new line
/// characters to split the string into shorter lines.
///
/// Lines longer than the maximum line length may occur if they contain
/// words with more characters than the maximum length.
///
/// - Parameters:
///   - length: The maximum line length. Lines long than this will have new
///   line characters inserted to split the string across multiple lines.
///
/// - Returns: The string wrapped at the maximum specified length.
///
	func wrapped(atMaxLength length: Int) -> String {
		let lines = self.components(separatedBy: .newlines)
		var wrappedText = ""
		
		for line in lines {
			var currentLine = ""
			var currentLength = 0
			
			let words = line.split(separator: " ", omittingEmptySubsequences: false)
			for word in words {
				let wordLength = word.count
				
				if currentLength + wordLength + (currentLength > 0 ? 1 : 0) > length {
					if !currentLine.isEmpty {
						wrappedText += currentLine + "\n"
					}
					currentLine = String(word)
					currentLength = wordLength
				}
				else {
					if !currentLine.isEmpty {
						currentLine += " "
						currentLength += 1
					}
					currentLine += word
					currentLength += wordLength
				}
			}
			
			if !currentLine.isEmpty {
				wrappedText += currentLine
			}
			wrappedText += "\n"
		}
		
		return wrappedText.trimmingCharacters(in: .newlines)
	}
}
