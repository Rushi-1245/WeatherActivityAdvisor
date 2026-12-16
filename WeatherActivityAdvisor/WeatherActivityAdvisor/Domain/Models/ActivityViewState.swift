//
//  ActivityViewState.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation

enum ActivityViewState {
    case idle
    case loading
    case loaded([ActivityRecommendation])
    case empty
    case error(String)
}
