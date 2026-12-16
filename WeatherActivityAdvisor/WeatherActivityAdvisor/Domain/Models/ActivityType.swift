//
//  ActivityType.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//


import Foundation

enum ActivityType: String, CaseIterable, Identifiable {
    case skiing = "Skiing"
    case surfing = "Surfing"
    case outdoorSightseeing = "Outdoor Sightseeing"
    case indoorSightseeing = "Indoor Sightseeing"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .skiing: return "figure.skiing.downhill"
        case .surfing: return "figure.surfing"
        case .outdoorSightseeing: return "figure.walk"
        case .indoorSightseeing: return "building.2"
        }
    }
}
