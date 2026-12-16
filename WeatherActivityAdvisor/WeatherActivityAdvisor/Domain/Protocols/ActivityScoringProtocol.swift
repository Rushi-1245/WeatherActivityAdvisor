//
//  ActivityScoringProtocol.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation

protocol ActivityScoringProtocol {
    
    func generateRecommendations(from weather: [DailyWeather]) -> [ActivityRecommendation]
    
}
