//
//  ActivityRecommendation.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//


import Foundation

struct ActivityRecommendation: Identifiable {
    let activity: ActivityType
    let score: Int
    let bestDay: Date

    var id: ActivityType { activity }

    var suitability: String {
        switch score {
        case 80...100: return "Excellent"
        case 60..<80: return "Good"
        case 40..<60: return "Moderate"
        default: return "Poor"
        }
    }
}
