//
//  TestResources.swift
//  Z80Tests
//
//  Copyright © 2026 Matt Cox. All rights reserved.
//

import Foundation

/// Loads a file from the test bundle's `Resources` folder.
func conformanceResource(_ path: String) throws -> Data {
	guard let url = Bundle.module.url(forResource: "Resources/" + path, withExtension: nil) else {
		throw ConformanceResourceError.missing(path)
	}
	return try Data(contentsOf: url)
}

enum ConformanceResourceError: Error, CustomStringConvertible {
	case missing(String)
	case malformed(String)

	var description: String {
		switch self {
			case .missing(let path): "Missing test resource \(path)"
			case .malformed(let detail): "Malformed test resource: \(detail)"
		}
	}
}
