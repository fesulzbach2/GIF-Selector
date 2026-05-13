//
//  GiphyProvider.swift
//  iOS-GIF-Selector
//
//  Created by Fernando Sulzbach on 13/05/26.
//

import Foundation

// MARK: - GIPHY PROVIDER

final class GiphyProvider: GIFProvider {

    // https://developers.giphy.com/
    private let apiKey = Env.giphyAPIKey

    // MARK: - Response Models

    struct Response: Codable {
        let data: [GIFData]
    }

    struct GIFData: Codable {
        let id: String
        let title: String
        let images: Images
    }

    struct Images: Codable {
        let fixed_width: FixedImage
    }

    struct FixedImage: Codable {
        let url: String
    }

    // MARK: - Search

    func search(query: String) async throws -> [GIFItem] {

        let encoded = query.addingPercentEncoding(
            withAllowedCharacters: .urlQueryAllowed
        ) ?? ""

        let urlString =
            "https://api.giphy.com/v1/gifs/search?q=\(encoded)&api_key=\(apiKey)&limit=20"

        guard let url = URL(string: urlString) else {
            return []
        }

        let (data, _) = try await URLSession.shared.data(from: url)

        let response = try JSONDecoder().decode(Response.self, from: data)

        return response.data.map {
            GIFItem(
                id: $0.id,
                title: $0.title,
                url: $0.images.fixed_width.url
            )
        }
    }
}
