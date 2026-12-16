//
//  APIError.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation

enum APIError: LocalizedError {
    case invalidURL
    case invalidResponse
    case requestFailed
    case decodingFailed

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Unable to create the API request."
        case .invalidResponse:
            return "The server returned an invalid response."
        case .requestFailed:
            return "Unable to connect. Please check your internet connection."
        case .decodingFailed:
            return "Unable to process the server response."
        }
    }
}
