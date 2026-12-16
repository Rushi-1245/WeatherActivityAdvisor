//
//  WeatherActivityViewModel.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation
import Combine

@MainActor
final class WeatherActivityViewModel: ObservableObject {

    @Published var searchText = ""
    @Published private(set) var cities: [City] = []
    @Published private(set) var selectedCity: City?
    @Published private(set) var forecast: [DailyWeather] = []
    @Published private(set) var state: ActivityViewState = .idle
    @Published private(set) var isSearching = false
    @Published private(set) var searchErrorMessage: String?
    @Published private(set) var hasCompletedSearch = false

    private let repository: WeatherRepositoryProtocol
    private let recommendationsUseCase: GenerateRecommendationsUseCase

    init(
        repository: WeatherRepositoryProtocol = WeatherRepository(),
        scoringEngine: ActivityScoringProtocol = ActivityScoringEngine()
    ) {
        self.repository = repository
        self.recommendationsUseCase = GenerateRecommendationsUseCase(
            repository: repository,
            scoringEngine: scoringEngine
        )
    }

    func searchTextDidChange(_ newValue: String) {
        if let selectedCity {
            let selectedText = "\(selectedCity.name), \(selectedCity.country)"

            if newValue != selectedText {
                self.selectedCity = nil
                forecast = []
                state = .idle
            }
        }
    }
    
    func searchCities(debounce: Bool = true) async {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        guard selectedCity == nil else { return }

        guard query.count >= 2 else {
            cities = []
            isSearching = false
            searchErrorMessage = nil
            hasCompletedSearch = false
            return
        }

        isSearching = true
        searchErrorMessage = nil
        hasCompletedSearch = false

        defer {
            isSearching = false
        }

        do {
            //MARK: Wait briefly so we don't call the API for every keystroke.
            if debounce {
                try await Task.sleep(nanoseconds: 450_000_000)
            }

            try Task.checkCancellation()

            guard query == searchText.trimmingCharacters(in: .whitespacesAndNewlines) else {
                return
            }

            let results = try await repository.searchCities(query: query)

            try Task.checkCancellation()

            guard query == searchText.trimmingCharacters(in: .whitespacesAndNewlines) else {
                return
            }

            cities = results
            hasCompletedSearch = true

        } catch is CancellationError {
            // A newer search has started. Ignore this result.

        } catch {
            guard !Task.isCancelled else { return }

            cities = []
            searchErrorMessage = error.localizedDescription
            hasCompletedSearch = true
        }
    }

    func selectCity(_ city: City) async {
        selectedCity = city
        cities = []
        forecast = []
        searchText = "\(city.name), \(city.country)"

        await loadRecommendations()
    }

    func loadRecommendations() async {
        guard let city = selectedCity else {
            return
        }

        state = .loading

        do {
            let analysis = try await recommendationsUseCase.execute(
                for: city
            )

            forecast = analysis.forecast

            state = analysis.recommendations.isEmpty
                ? .empty
                : .loaded(analysis.recommendations)

        } catch {
            forecast = []
            state = .error(error.localizedDescription)
        }
    }

    func clearSearch() {
        searchText = ""
        cities = []
        forecast = []
        selectedCity = nil
        searchErrorMessage = nil
        hasCompletedSearch = false
        isSearching = false
        state = .idle
    }
}
