//
//  ActivityRecommendationRow.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import SwiftUI

struct ActivityRecommendationRow: View {
    let recommendation: ActivityRecommendation
    var isFeatured = false

    private var scoreColor: Color {
        switch recommendation.score {
        case 80...100: return .green
        case 60..<80: return .blue
        case 40..<60: return .orange
        default: return .red
        }
    }

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: recommendation.activity.icon)
                .font(.system(size: isFeatured ? 28 : 22))
                .foregroundColor(scoreColor)
                .frame(width: 48, height: 48)
                .background(scoreColor.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 6) {
                Text(recommendation.activity.rawValue)
                    .font(isFeatured ? .headline : .subheadline.weight(.semibold))

                Text("Best day: \(recommendation.bestDay.formatted(.dateTime.weekday(.wide)))")
                    .font(.caption)
                    .foregroundColor(.secondary)

                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        Capsule()
                            .fill(Color.secondary.opacity(0.15))

                        Capsule()
                            .fill(scoreColor)
                            .frame(
                                width: geometry.size.width *
                                    CGFloat(recommendation.score) / 100
                            )
                    }
                }
                .frame(height: 6)
            }

            Spacer(minLength: 4)

            VStack(spacing: 2) {
                Text("\(recommendation.score)")
                    .font(isFeatured ? .title.bold() : .headline.bold())
                    .foregroundColor(scoreColor)
                    .monospacedDigit()

                Text("/ 100")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
