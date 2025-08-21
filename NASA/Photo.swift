//
//  Photo.swift
//  Places
//
//  Created by José Manuel Sánchez Pérez on 21/08/25.
//

import Foundation

struct Photo: Identifiable, Decodable {
    // Stable-ish id from date + url
    var id: String { date + (url ?? UUID().uuidString) }

    let date: String
    let explanation: String
    let media_type: String
    let title: String
    let url: String?
    let hdurl: String?
}
