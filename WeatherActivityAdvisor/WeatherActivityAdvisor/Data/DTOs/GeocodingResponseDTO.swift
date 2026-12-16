//
//  GeocodingResponseDTO.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation

struct GeocodingResponseDTO: Decodable {
    let results: [CityDTO]?
}

struct CityDTO: Decodable {
    let id: Int
    let name: String
    let country: String
    let latitude: Double
    let longitude: Double
    let timezone: String?

    func toDomain() -> City {
        City(
            id: id,
            name: name,
            country: country,
            latitude: latitude,
            longitude: longitude,
            timezone: timezone ?? "auto"
        )
    }
}
