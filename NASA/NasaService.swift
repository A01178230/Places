//
//  NasaService.swift
//  Places
//
//  Created by José Manuel Sánchez Pérez on 21/08/25.
//

import Foundation

enum NasaError: LocalizedError { case badURL, badStatus(Int), decode(Error) }

struct NasaService {
    func fetch(count: Int = 10, apiKey: String = "DEMO_KEY") async throws -> [Photo] {
        var comps = URLComponents(string: "https://api.nasa.gov/planetary/apod")
        comps?.queryItems = [
            .init(name: "api_key", value: apiKey),
            .init(name: "count", value: String(count))
        ]
        guard let url = comps?.url else { throw NasaError.badURL }
        let (data, resp) = try await URLSession.shared.data(from: url)
        let status = (resp as? HTTPURLResponse)?.statusCode ?? -1
        guard status == 200 else { throw NasaError.badStatus(status) }
        do { return try JSONDecoder().decode([Photo].self, from: data) }
        catch { throw NasaError.decode(error) }
    }
}
