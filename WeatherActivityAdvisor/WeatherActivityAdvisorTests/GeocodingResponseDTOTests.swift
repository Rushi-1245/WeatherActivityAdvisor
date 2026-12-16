//
//  GeocodingResponseDTOTests.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import XCTest
@testable import WeatherActivityAdvisor

final class GeocodingResponseDTOTests: XCTestCase {

    func testGeocodingResponseDecodesCities() throws {
        let json = """
        {
            "results": [
                {
                    "id": 1259229,
                    "name": "Pune",
                    "latitude": 18.52,
                    "longitude": 73.85,
                    "country": "India",
                    "timezone": "Asia/Kolkata"
                }
            ]
        }
        """

        let response = try JSONDecoder().decode(
            GeocodingResponseDTO.self,
            from: Data(json.utf8)
        )

        let cities = response.results?.map { $0.toDomain() } ?? []

        XCTAssertEqual(cities.count, 1)
        XCTAssertEqual(cities.first?.name, "Pune")
        XCTAssertEqual(cities.first?.country, "India")
        XCTAssertEqual(cities.first?.timezone, "Asia/Kolkata")
    }

    func testEmptyGeocodingResponseReturnsNoCities() throws {
        let json = """
        {}
        """

        let response = try JSONDecoder().decode(
            GeocodingResponseDTO.self,
            from: Data(json.utf8)
        )

        XCTAssertTrue(response.results?.isEmpty ?? true)
    }

    func testMissingTimezoneUsesAuto() throws {
        let json = """
        {
            "id": 1,
            "name": "Pune",
            "latitude": 18.52,
            "longitude": 73.85,
            "country": "India"
        }
        """

        let cityDTO = try JSONDecoder().decode(
            CityDTO.self,
            from: Data(json.utf8)
        )

        XCTAssertEqual(cityDTO.toDomain().timezone, "auto")
    }
}
