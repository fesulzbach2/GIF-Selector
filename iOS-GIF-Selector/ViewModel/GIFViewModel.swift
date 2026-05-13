//
//  GIFViewModel.swift
//  iOS-GIF-Selector
//
//  Created by Fernando Sulzbach on 13/05/26.
//

import Foundation
import Observation

// MARK: - VIEW MODEL

@MainActor
@Observable
final class GIFViewModel {

    var gifs: [GIFItem] = []
    var searchText = "cats"
    var isLoading = false
    var errorMessage: String?

    enum ProviderType: String, CaseIterable {
        case giphy = "GIPHY"
        case klipy = "KLIPY"
    }

    var selectedProvider: ProviderType = .giphy

    func search() async {

        isLoading = true
        errorMessage = nil

        do {

            let provider: GIFProvider

            switch selectedProvider {
            case .giphy:
                provider = GiphyProvider()

            case .klipy:
                provider = KlipyProvider()
            }

            gifs = try await provider.search(query: searchText)

        } catch {
            errorMessage = error.localizedDescription
            print(error)
        }

        isLoading = false
    }
}
