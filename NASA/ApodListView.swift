//
//  ApodListView.swift
//  Places
//
//  Created by José Manuel Sánchez Pérez on 21/08/25.
//

import SwiftUI

struct ApodListView: View {
    @StateObject private var vm = PhotoViewModel()

    var body: some View {
        NavigationStack {
            Group {
                if vm.isLoading {
                    ProgressView("Loading NASA APOD…")
                } else if let msg = vm.errorMessage {
                    VStack(spacing: 12) {
                        Text(msg).multilineTextAlignment(.center)
                        Button("Retry") { Task { await vm.load() } }
                            .buttonStyle(.borderedProminent)
                    }
                    .padding()
                } else {
                    List(vm.photos) { p in
                        VStack(alignment: .leading, spacing: 8) {
                            Text(p.title).font(.headline)
                            Text(p.date).font(.subheadline).foregroundStyle(.secondary)

                            if p.media_type == "image",
                               let s = p.hdurl ?? p.url,
                               let url = URL(string: s) {
                                AsyncImage(url: url) { phase in
                                    switch phase {
                                    case .empty: ProgressView()
                                    case .success(let img): img.resizable().scaledToFit().clipShape(.rect(cornerRadius: 12))
                                    case .failure: Image(systemName: "photo")
                                    @unknown default: EmptyView()
                                    }
                                }
                            }
                            Text(p.explanation).font(.footnote).lineLimit(4).foregroundStyle(.secondary)
                        }
                        .padding(.vertical, 6)
                    }
                }
            }
            .navigationTitle("NASA APOD")
        }
        .task { await vm.load() }
    }
}
