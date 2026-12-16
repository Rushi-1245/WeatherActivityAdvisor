//
//  ContentView.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = WeatherActivityViewModel()

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    CitySearchSection(viewModel: viewModel) { city in
                        Task {
                            await viewModel.selectCity(city)
                        }
                    }

                    if let city = viewModel.selectedCity {
                        HStack {
                            Text("Selected destination")
                                .font(.subheadline)
                                .foregroundColor(.secondary)

                            Spacer()
                        }

                        if let firstDay = viewModel.forecast.first {
                            WeatherSummaryCard(
                                city: city,
                                weather: firstDay
                            )
                        }

                        if !viewModel.forecast.isEmpty {
                            DailyForecastSection(
                                forecast: viewModel.forecast
                            )
                        }
                    }

                    ActivityStateView(
                        state: viewModel.state,
                        onRetry: {
                            Task {
                                await viewModel.loadRecommendations()
                            }
                        }
                    )

                    if case .loaded = viewModel.state {
                        WeatherDisclaimerView()
                    }
                }
                .padding()
            }
            .navigationTitle("Activity Advisor")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}


#Preview {
    ContentView()
}
