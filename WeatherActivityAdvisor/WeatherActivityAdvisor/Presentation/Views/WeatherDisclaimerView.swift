//
//  WeatherDisclaimerView.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import SwiftUI

struct WeatherDisclaimerView: View {
    var body: some View {
        Text("""
        Activity scores are estimates based on weather forecasts and simple rules.
        Surfing scores use wind and general weather as proxies; wave height and
        swell are not included. Always check local conditions before participating.
        """)
        .font(.caption)
        .foregroundColor(.secondary)
        .padding(.vertical, 8)
    }
}
