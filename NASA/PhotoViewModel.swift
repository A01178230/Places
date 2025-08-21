//
//  PhotoViewModel.swift
//  Places
//
//  Created by José Manuel Sánchez Pérez on 21/08/25.
//

import Foundation

@MainActor
final class PhotoViewModel: ObservableObject {
    @Published var photos: [Photo] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let service = NasaService()

    func load() async {
        isLoading = true
        errorMessage = nil
        do {
            photos = try await service.fetch()
        } catch {
            errorMessage = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
        }
        isLoading = false
    }
}

