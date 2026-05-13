//
//  KlipyProvider.swift
//  iOS-GIF-Selector
//
//  Created by Fernando Sulzbach on 13/05/26.
//

import Foundation

// MARK: - KLIPY PROVIDER

final class KlipyProvider: GIFProvider {

    // https://klipy.com/developers
    private let apiKey = Env.klipyAPIKey

    // MARK: - Response Models

    struct Response: Codable {
        let result: Bool
        let data: PageData
    }

    struct PageData: Codable {
        let data: [GIFData]
    }

    struct GIFData: Codable {
        let id: Int
        let title: String
        let file: FileFormats
    }

    struct FileFormats: Codable {
        let sm: MediaFormat
    }

    struct MediaFormat: Codable {
        let gif: MediaFile
    }

    struct MediaFile: Codable {
        let url: String
    }

    // MARK: - Search

    func search(query: String) async throws -> [GIFItem] {

        let encoded = query.addingPercentEncoding(
            withAllowedCharacters: .urlQueryAllowed
        ) ?? ""

        let urlString =
            "https://api.klipy.com/api/v1/\(apiKey)/gifs/search?q=\(encoded)&page=1&per_page=20&locale=br"

        guard let url = URL(string: urlString) else {
            return []
        }

        var request = URLRequest(url: url)
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        let (data, _) = try await URLSession.shared.data(for: request)

        let response = try JSONDecoder().decode(Response.self, from: data)

        return response.data.data.map {
            GIFItem(
                id: String($0.id),
                title: $0.title,
                url: $0.file.sm.gif.url
            )
        }
    }
}
