//
//  City.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation

struct City: Identifiable, Codable, Equatable {
    let id: Int
    let name: String
    let country: String
    let latitude: Double
    let longitude: Double
    let timezone: String?
}
