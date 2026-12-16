//
//  RecommendationListView.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import SwiftUI

struct RecommendationListView: View {
    let recommendations: [ActivityRecommendation]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recommended Activities")
                .font(.title3.bold())

            Text("Ranked by suitability over the next 7 days.")
                .font(.subheadline)
                .foregroundColor(.secondary)

            if let topRecommendation = recommendations.first {
                VStack(alignment: .leading, spacing: 10) {
                    Text("TOP RECOMMENDATION")
                        .font(.caption.weight(.semibold))
                        .foregroundColor(.secondary)

                    ActivityRecommendationRow(
                        recommendation: topRecommendation,
                        isFeatured: true
                    )
                }
            }

            ForEach(Array(recommendations.dropFirst())) { recommendation in
                ActivityRecommendationRow(
                    recommendation: recommendation
                )
            }
        }
    }
}
