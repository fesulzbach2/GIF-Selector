//
//  GIFItem.swift
//  iOS-GIF-Selector
//
//  Created by Fernando Sulzbach on 13/05/26.
//

import Foundation

// MARK: - MODEL

struct GIFItem: Identifiable, Codable {
    let id: String
    let title: String
    let url: String
}
