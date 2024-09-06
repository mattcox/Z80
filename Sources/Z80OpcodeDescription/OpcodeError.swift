//
//  OpcodeError.swift
//  Z80OpcodeDescription
//
//  Created by Matt Cox on 29/07/2024.
//  Copyright © 2024 Matt Cox. All rights reserved.
//

/// A set of opcode related errors.
///
public enum OpcodeError: Error {
/// An error indicating that something could not be decoded.
///
/// This is usually used when deserialising a value from some source.
///
/// A reason for the failure can optionally be provided. Additionally, the
/// file, function and line where the error occurred can also be provided,
/// however suitable defaults allow these parameters to be ignored in the
/// majority of cases.
///
/// This example demonstrates how to use the `decodingFailed` error.
/// ```swift
/// func someThrowingFunction() throws {
///     throw OpcodeError.decodingFailed("The file is malformed")
/// }
/// ```
///
/// - Parameters:
///   - reason: The reason for the failure.
///   - file: The file that the error occurred in.
///   - function: The function that the failure occurred in.
///   - line: The line of the file that the failure occurred on.
///
/// The error conforms to `CustomDebugStringConvertible`, so can be printed
/// to the console for debugging. This provides additional details regarding
/// the location of the error, when compiled for debugging.
/// ```swift
/// print(OpcodeError.decodingFailed("The file is malformed"))
/// // Prints "Decoding Failed: "The file is malformed" - [At line: 1, in function: someFunction(), in file "someFile.swift"]."
/// ```
///
	case decodingFailed(_ reason: String? = nil, file: String = #file, function: String = #function, line: Int = #line)
	
/// An error indicating that something could not be encoded.
///
/// This is usually used when serializing a value to some destination.
///
/// A reason for the failure can optionally be provided. Additionally, the
/// file, function and line where the error occurred can also be provided,
/// however suitable defaults allow these parameters to be ignored in the
/// majority of cases.
///
/// This example demonstrates how to use the `encodingFailed` error.
/// ```swift
/// func someThrowingFunction() throws {
///     throw OpcodeError.encodingFailed("The type cannot be encoded")
/// }
/// ```
///
/// - Parameters:
///   - reason: The reason for the failure.
///   - file: The file that the error occurred in.
///   - function: The function that the failure occurred in.
///   - line: The line of the file that the failure occurred on.
///
/// The error conforms to `CustomDebugStringConvertible`, so can be printed
/// to the console for debugging. This provides additional details regarding
/// the location of the error, when compiled for debugging.
/// ```swift
/// print(OpcodeError.encodingFailed("The type cannot be encoded"))
/// // Prints "Encoding Failed: "The type cannot be encoded" - [At line: 1, in function: someFunction(), in file "someFile.swift"]."
/// ```
///
	case encodingFailed(_ reason: String? = nil, file: String = #file, function: String = #function, line: Int = #line)

/// A generic error, used to indicate that _something_ has failed.
///
/// This is intended as a general failure, used to handle cases where a more
/// descriptive error code is insufficient.
///
/// A reason for the failure can optionally be provided. Additionally, the
/// file, function and line where the error occurred can also be provided,
/// however suitable defaults allow these parameters to be ignored in the
/// majority of cases.
///
/// This example demonstrates how to use the `failed` error.
/// ```swift
/// func someThrowingFunction() throws {
///     throw OpcodeError.failed("This failed for some reason")
/// }
/// ```
///
/// - Parameters:
///   - reason: The reason for the failure.
///   - file: The file that the error occurred in.
///   - function: The function that the failure occurred in.
///   - line: The line of the file that the failure occurred on.
///
/// The error conforms to `CustomDebugStringConvertible`, so can be printed
/// to the console for debugging. This provides additional details regarding
/// the location of the error, when compiled for debugging.
/// ```swift
/// print(OpcodeError.failed("This failed for some reason"))
/// // Prints "Failed: "This failed for some reason" - [At line: 1, in function: someFunction(), in file "someFile.swift"]."
/// ```
///
/// - Note: This error should be avoided wherever possible, and instead a
/// more descriptive code should be used.
///
	case failed(_ reason: String? = nil, file: String = #file, function: String = #function, line: Int = #line)
}

extension OpcodeError: CustomStringConvertible {
/// A textual representation of the Error.
///
	public var description: String {
		self.debugDescription
	}
}

extension OpcodeError: CustomDebugStringConvertible {
/// A textual representation of the Error.
///
	public var debugDescription: String {
		get {
			switch self {
				case .decodingFailed(let reason, let file, let function, let line):
					if let reason = reason {
						return "Decoding Failed: \"\(reason)\"\(fileFunctionLineString(file, function, line))."
					}
					else {
						return "Decoding Failed\(fileFunctionLineString(file, function, line))."
					}
				
				case .encodingFailed(let reason, let file, let function, let line):
					if let reason = reason {
						return "Encoding Failed: \"\(reason)\"\(fileFunctionLineString(file, function, line))."
					}
					else {
						return "Encoding Failed\(fileFunctionLineString(file, function, line))."
					}
			
				case .failed(let reason, let file, let function, let line):
					if let reason = reason {
						return "Failed: \"\(reason)\"\(fileFunctionLineString(file, function, line))."
					}
					else {
						return "Failed\(fileFunctionLineString(file, function, line))."
					}
			}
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

extension OpcodeError: Sendable {

}
