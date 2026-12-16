//
//  ActivityStateView.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import SwiftUI

struct ActivityStateView: View {
    let state: ActivityViewState
    let onRetry: () -> Void

    var body: some View {
        Group {
            switch state {
            case .idle:
                placeholder(
                    title: "Find Activities",
                    message: "Search for a city to discover suitable activities.",
                    icon: "sun.max"
                )

            case .loading:
                ProgressView("Loading weather forecast...")
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 40)

            case .loaded(let recommendations):
                RecommendationListView(
                    recommendations: recommendations
                )

            case .empty:
                placeholder(
                    title: "No Forecast Available",
                    message: "No weather information was found for this city.",
                    icon: "cloud"
                )

            case .error(let message):
                VStack(spacing: 12) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.largeTitle)
                        .foregroundColor(.orange)

                    Text("Something went wrong")
                        .font(.headline)

                    Text(message)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)

                    Button("Try Again", action: onRetry)
                        .buttonStyle(.borderedProminent)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 30)
            }
        }
    }

    private func placeholder(
        title: String,
        message: String,
        icon: String
    ) -> some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 36))
                .foregroundColor(.secondary)

            Text(title)
                .font(.headline)

            Text(message)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 40)
    }
}
