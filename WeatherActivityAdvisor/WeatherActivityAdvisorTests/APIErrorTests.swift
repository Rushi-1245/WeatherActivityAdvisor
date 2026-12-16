//
//  APIErrorTests.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import XCTest
@testable import WeatherActivityAdvisor

final class APIErrorTests: XCTestCase {

    func testInvalidURLErrorDescription() {
        XCTAssertEqual(
            APIError.invalidURL.errorDescription,
            "Unable to create the API request."
        )
    }

    func testInvalidResponseErrorDescription() {
        XCTAssertEqual(
            APIError.invalidResponse.errorDescription,
            "The server returned an invalid response."
        )
    }

    func testRequestFailedErrorDescription() {
        XCTAssertEqual(
            APIError.requestFailed.errorDescription,
            "Unable to connect. Please check your internet connection."
        )
    }

    func testDecodingFailedErrorDescription() {
        XCTAssertEqual(
            APIError.decodingFailed.errorDescription,
            "Unable to process the server response."
        )
    }
}
