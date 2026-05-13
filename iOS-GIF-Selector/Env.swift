//
//  Env.swift
//  iOS-GIF-Selector
//
//  Created by Fernando Sulzbach on 13/05/26.
//

import Foundation

// MARK: - ENVIRONMENT

enum Env {

    private static let values: [String: String] = {
        guard let url = Bundle.main.url(forResource: ".env", withExtension: nil),
              let contents = try? String(contentsOf: url, encoding: .utf8) else {
            print(".env file not found in bundle or unreadable with UTF-8 encoding")
            return [:]
        }

        var dict: [String: String] = [:]

        for line in contents.components(separatedBy: .newlines) {

            let trimmed = line.trimmingCharacters(in: .whitespaces)

            guard !trimmed.isEmpty,
                  !trimmed.hasPrefix("#"),
                  let separatorIndex = trimmed.firstIndex(of: "=") else {
                continue
            }

            let key = String(trimmed[trimmed.startIndex..<separatorIndex])
                .trimmingCharacters(in: .whitespaces)

            let value = String(trimmed[trimmed.index(after: separatorIndex)...])
                .trimmingCharacters(in: .whitespaces)
                .trimmingCharacters(in: CharacterSet(charactersIn: "\"'"))

            dict[key] = value
        }

        return dict
    }()

    static func get(_ key: String) -> String {
        guard let value = values[key], !value.isEmpty else {
            fatalError("Missing environment variable: \(key). Check your .env file.")
        }
        return value
    }

    // MARK: - Keys

    static var giphyAPIKey: String {
        return get("GIPHY_API_KEY")
    }

    static var klipyAPIKey: String {
        return get("KLIPY_API_KEY")
    }
}
