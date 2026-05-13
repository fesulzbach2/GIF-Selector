//
//  ContentView.swift
//  iOS-GIF-Selector
//
//  Created by Fernando Sulzbach on 13/05/26.
//

import SwiftUI
import SDWebImageSwiftUI

// MARK: - VIEW

struct ContentView: View {

    @State private var vm = GIFViewModel()

    var body: some View {

        NavigationView {

            VStack(spacing: 0) {

                // MARK: Provider Picker

                Picker(
                    "Provider",
                    selection: $vm.selectedProvider
                ) {

                    ForEach(
                        GIFViewModel.ProviderType.allCases,
                        id: \.self
                    ) {
                        Text($0.rawValue)
                    }
                }
                .pickerStyle(.segmented)
                .padding()

                // MARK: Search Bar

                HStack {

                    TextField(
                        "Search GIFs...",
                        text: $vm.searchText
                    )
                    .textFieldStyle(.roundedBorder)
                    .onSubmit {
                        Task {
                            await vm.search()
                        }
                    }

                    Button {
                        Task {
                            await vm.search()
                        }
                    } label: {
                        Image(systemName: "magnifyingglass")
                            .font(.title3)
                            .foregroundColor(.white)
                            .padding(8)
                            .background(Color.accentColor)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 8)

                // MARK: Content

                if vm.isLoading {

                    Spacer()

                    ProgressView("Searching...")
                        .padding()

                    Spacer()

                } else if let error = vm.errorMessage {

                    Spacer()

                    VStack(spacing: 12) {

                        Image(systemName: "exclamationmark.triangle")
                            .font(.largeTitle)
                            .foregroundColor(.orange)

                        Text(error)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }

                    Spacer()

                } else if vm.gifs.isEmpty {

                    Spacer()

                    VStack(spacing: 12) {

                        Image(systemName: "photo.on.rectangle.angled")
                            .font(.largeTitle)
                            .foregroundColor(.secondary)

                        Text("No GIFs found.\nTry a different search term.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }

                    Spacer()

                } else {

                    // MARK: GIF List

                    ScrollView {

                        LazyVStack(spacing: 16) {

                            ForEach(vm.gifs) { gif in

                                VStack(alignment: .leading, spacing: 0) {

                                    WebImage(url: URL(string: gif.url)) { image in
                                        image
                                            .resizable()
                                            .scaledToFit()
                                    } placeholder: {
                                        HStack {
                                            Spacer()
                                            ProgressView()
                                                .padding(40)
                                            Spacer()
                                        }
                                    }

                                    if !gif.title.isEmpty {
                                        Text(gif.title)
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                            .lineLimit(1)
                                            .padding(.horizontal, 12)
                                            .padding(.vertical, 8)
                                    }
                                }
                                .background(Color(.secondarySystemBackground))
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .padding(.horizontal)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                }
            }
            .navigationTitle("GIF Search")
            .onChange(of: vm.selectedProvider) { _ in
                Task {
                    await vm.search()
                }
            }
            .task {
                await vm.search()
            }
        }
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
