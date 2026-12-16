# Weather Activity Advisor

A native iOS application that recommends suitable activities based on the seven-day weather forecast for a selected city.

Users can search for cities and get ranked recommendations for Skiing, Surfing, Outdoor Sightseeing, and Indoor Sightseeing, with suitability scores from 0–100.

## Features

- Automatic city search with suggestions.
- Seven-day weather forecast.
- Ranked activity recommendations.
- Suitability score and best day for each activity.
- Weather summary with temperature, wind, and precipitation.
- Loading, empty, and error state handling.

## Tech Stack

- **Language:** Swift
- **UI:** SwiftUI
- **Architecture:** MVVM + Repository Pattern
- **Networking:** URLSession
- **Concurrency:** async/await
- **Testing:** XCTest
- **Minimum iOS Version:** iOS 16.0
- **Weather Provider:** Open-Meteo

## Architecture

The project follows a separation of responsibilities:

- **Presentation:** SwiftUI views and ViewModel for UI state and user interactions.
- **Domain:** Models, protocols, use cases, and activity scoring logic.
- **Data:** API services, response DTOs, and repository implementation.

Dependencies are injected through protocols to keep business logic testable and independent of networking.

## API Integration

The application uses two Open-Meteo APIs:

1. **Geocoding API:** Searches cities and provides their coordinates and time zones.
2. **Forecast API:** Retrieves daily weather information for the next seven days.

Weather parameters include maximum/minimum temperature, precipitation, precipitation probability, snowfall, wind speed, and weather codes.

Documentation:
- [Geocoding API](https://open-meteo.com/en/docs/geocoding-api)
- [Forecast API](https://open-meteo.com/en/docs)

No API key or custom backend is required.

## Recommendation Logic

Each activity receives a daily suitability score between 0 and 100 based on weighted weather conditions.

| Activity | Scoring Factors |
|---|---|
| Skiing | Snowfall (40%), Temperature (35%), Weather (25%) |
| Surfing | Wind (50%), Precipitation probability (25%), Weather (25%) |
| Outdoor Sightseeing | Temperature (30%), Precipitation probability (25%), Precipitation amount (20%), Wind (15%), Weather (10%) |
| Indoor Sightseeing | Precipitation probability (35%), Precipitation amount (25%), Temperature (20%), Weather (20%) |

The final score is the average of the available daily scores. Activities are ranked in descending order, and the most suitable day is displayed for each activity.

**Note:** Scoring thresholds are heuristic assumptions for this assignment, not scientifically validated safety recommendations.

## Assumptions and Limitations

- Surfing suitability uses wind and precipitation as approximate indicators because the selected API does not provide wave height or swell information.
- Skiing recommendations use snowfall and temperature but do not account for actual snow depth or resort availability.
- Indoor sightseeing recommendations are inferred from outdoor weather conditions.
- Recommendations indicate relative weather suitability, not guaranteed activity availability or safety.

## Error Handling

- Search requests are debounced to reduce unnecessary API calls.
- Previous search tasks are cancelled when new input is entered.
- Empty search results and network errors are handled separately.
- Invalid API responses and incomplete forecast data are handled without crashing the application.
- Users can retry failed searches.

## Running the Project

**Requirements:** Xcode 16 or later and iOS 16.0 or later.

1. Clone the repository:

```bash
git clone <https://github.com/Rushi-1245/WeatherActivityAdvisor>
```

2. Open `WeatherActivityAdvisor.xcodeproj` in Xcode.
3. Select the `WeatherActivityAdvisor` scheme and an iOS simulator.
4. Build and run the application.

## Testing

The project uses XCTest to validate business logic and application behaviour, including weather condition mapping, activity scoring, recommendation ranking, API decoding, repository behaviour, and ViewModel state handling.

Run tests using **Command + U** in Xcode.

## Future Improvements

- Weather data caching and retry mechanisms.
- More accurate activity scoring using specialized weather data.
- Marine weather integration for surfing.
- Snow-depth and ski-resort data for skiing.
- Additional accessibility and localization support.

