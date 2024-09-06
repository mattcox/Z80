//
//  ApplicationError.swift
//  Z80OpcodeParser
//
//  Created by Matt Cox on 29/07/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

import Foundation

/// A set of errors for the Opcode Parser application.
///
enum ApplicationError: Error {
/// An error indicating that the file at the specified URL cannot be found.
///
/// The URL for the file that cannot be found must be provided. Additionally
/// the file, function and line where the error occurred can also be
/// provided, however suitable defaults allow these parameters to be ignored
/// in the majority of cases.
///
/// This example demonstrates how to use the `fileNotfound` error.
/// ```swift
/// func someThrowingFunction() throws {
///     throw ApplicationError.fileNotFound(at: URL(filePath: "/some/file.txt"))
/// }
/// ```
///
/// - Parameters:
///   - at: The URL of the file that cannot be found.
///   - file: The file that the error occurred in.
///   - function: The function that the failure occurred in.
///   - line: The line of the file that the failure occurred on.
///
/// The error conforms to `CustomDebugStringConvertible`, so can be printed
/// to the console for debugging. This provides additional details regarding
/// the location of the error, when compiled for debugging.
/// ```swift
/// print(ApplicationError.fileNotFound(at: URL(filePath: "/some/file.txt")))
/// // Prints "File Not Found at "/some/file.txt" - [At line: 1, in function: someFunction(), in file "someFile.swift"]."
/// ```
///
	case fileNotFound(at: URL, file: String = #file, function: String = #function, line: Int = #line)
	
/// An error indicating that the the specified URL is not a directory.
///
/// The URL that isn't a directory must be provided. Additionally the file,
/// function and line where the error occurred can also be provided, however
/// suitable defaults allow these parameters to be ignored in the majority
/// of cases.
///
/// This example demonstrates how to use the `notADirectory` error.
/// ```swift
/// func someThrowingFunction() throws {
///     throw ApplicationError.notADirectory(URL(filePath: "/some/file.txt"))
/// }
/// ```
///
/// - Parameters:
///   - url: The URL that is not a directory.
///   - file: The file that the error occurred in.
///   - function: The function that the failure occurred in.
///   - line: The line of the file that the failure occurred on.
///
/// The error conforms to `CustomDebugStringConvertible`, so can be printed
/// to the console for debugging. This provides additional details regarding
/// the location of the error, when compiled for debugging.
/// ```swift
/// print(ApplicationError.notADirectory(URL(filePath: "/some/file.txt")))
/// // Prints "The URL "/some/file.txt" is not a directory - [At line: 1, in function: someFunction(), in file "someFile.swift"]."
/// ```
///
	case notADirectory(_ url: URL, file: String = #file, function: String = #function, line: Int = #line)
	
/// An error indicating that the the specified URL is not a writeable path.
///
/// The URL that is not writeable must be provided. Additionally the file,
/// function and line where the error occurred can also be provided, however
/// suitable defaults allow these parameters to be ignored in the majority
/// of cases.
///
/// This example demonstrates how to use the `notWriteable` error.
/// ```swift
/// func someThrowingFunction() throws {
///     throw ApplicationError.notWriteable(URL(filePath: "/some/file.txt"))
/// }
/// ```
///
/// - Parameters:
///   - url: The URL that is not writeable.
///   - file: The file that the error occurred in.
///   - function: The function that the failure occurred in.
///   - line: The line of the file that the failure occurred on.
///
/// The error conforms to `CustomDebugStringConvertible`, so can be printed
/// to the console for debugging. This provides additional details regarding
/// the location of the error, when compiled for debugging.
/// ```swift
/// print(ApplicationError.notWriteable(URL(filePath: "/some/file.txt")))
/// // Prints "The URL "/some/file.txt" is not writeable - [At line: 1, in function: someFunction(), in file "someFile.swift"]."
/// ```
///
	case notWriteable(_ url: URL, file: String = #file, function: String = #function, line: Int = #line)
}

extension ApplicationError: CustomStringConvertible {
/// A textual representation of the Error.
///
	public var description: String {
		self.debugDescription
	}
}

extension ApplicationError: CustomDebugStringConvertible {
/// A textual representation of the Error.
///
	public var debugDescription: String {
		switch self {
			case .fileNotFound(let url, let file, let function, let line):
				"File Not Found at \"\(url.path())\"\(fileFunctionLineString(file, function, line))."
			case .notADirectory(let url, let file, let function, let line):
				"The URL \"\(url.path())\" is not a directory\(fileFunctionLineString(file, function, line))."
			case .notWriteable(let url, let file, let function, let line):
				"The URL \"\(url.path())\" is not a writeable\(fileFunctionLineString(file, function, line))."
		}
	}
	
/// Returns a string describing the file, function and line an error
/// occurred, parsed from the input arguments.
///
/// In release builds, the function returns an empty string.
///
/// - Parameters:
///   - file: The file that the error occurred in.
///   - function: The function that the failure occurred in.
///   - line: The line of the file that the failure occurred on.
///
/// - Returns: A string describing the location of an error.
///
	private nonmutating func fileFunctionLineString(_ file: String, _ function: String, _ line: Int) -> String {
#if DEBUG
		" - [At line: \(line), in function: \(function), in file \"\(file)\"]"
#else
		""
#endif
	}
}

extension ApplicationError: Sendable {

}
