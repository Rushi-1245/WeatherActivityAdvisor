//
//  GenerateRecommendationsUseCase.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation

final class GenerateRecommendationsUseCase {
    private let repository: WeatherRepositoryProtocol
    private let scoringEngine: ActivityScoringProtocol

    init(
        repository: WeatherRepositoryProtocol,
        scoringEngine: ActivityScoringProtocol = ActivityScoringEngine()
    ) {
        self.repository = repository
        self.scoringEngine = scoringEngine
    }

    func execute(for city: City) async throws -> ActivityAnalysis {
        let weather = try await repository.fetchWeather(for: city)

        let recommendations = scoringEngine.generateRecommendations(
            from: weather
        )

        return ActivityAnalysis(
            forecast: weather,
            recommendations: recommendations
        )
    }
}
