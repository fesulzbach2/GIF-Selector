//
//  GIFProvider.swift
//  iOS-GIF-Selector
//
//  Created by Fernando Sulzbach on 13/05/26.
//

import Foundation

// MARK: - PROVIDER PROTOCOL

protocol GIFProvider {
    func search(query: String) async throws -> [GIFItem]
}
