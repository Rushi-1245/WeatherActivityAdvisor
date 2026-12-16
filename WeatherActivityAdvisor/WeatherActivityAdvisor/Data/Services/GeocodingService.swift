//
//  GeocodingService.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import Foundation

protocol GeocodingServiceProtocol {
    func searchCities(query: String) async throws -> [City]
}

final class GeocodingService: GeocodingServiceProtocol {
    private let session: URLSession

    init(session: URLSession = .shared) {
        self.session = session
    }

    func searchCities(query: String) async throws -> [City] {
        var components = URLComponents(
            string: "https://geocoding-api.open-meteo.com/v1/search"
        )

        components?.queryItems = [
            URLQueryItem(name: "name", value: query),
            URLQueryItem(name: "count", value: "10"),
            URLQueryItem(name: "language", value: "en"),
            URLQueryItem(name: "format", value: "json")
        ]

        guard let url = components?.url else {
            throw APIError.invalidURL
        }

        do {
            let (data, response) = try await session.data(from: url)

            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                throw APIError.invalidResponse
            }

            let result = try JSONDecoder().decode(
                GeocodingResponseDTO.self,
                from: data
            )

            return result.results?.map { $0.toDomain() } ?? []
        } catch let error as APIError {
            throw error
        } catch is CancellationError {
            throw CancellationError()
        } catch let error as URLError where error.code == .cancelled {
            throw CancellationError()
        } catch is DecodingError {
            throw APIError.decodingFailed
        } catch {
            throw APIError.requestFailed
        }
    }
}
