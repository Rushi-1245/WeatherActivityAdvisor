//
//  CitySearchSection.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 16/12/26.
//


import SwiftUI

struct CitySearchSection: View {
    @ObservedObject var viewModel: WeatherActivityViewModel
    let onCitySelected: (City) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.secondary)

                TextField("Search for a city...", text: $viewModel.searchText)
                    .autocorrectionDisabled()

                if !viewModel.searchText.isEmpty {
                    Button {
                        viewModel.clearSearch()
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .padding(14)
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))

            if viewModel.selectedCity == nil {
                searchResults
            }
        }
        .onChange(of: viewModel.searchText) { newValue in
            viewModel.searchTextDidChange(newValue)
        }
        .task(id: viewModel.searchText) {
            await viewModel.searchCities()
        }
    }

    @ViewBuilder
    private var searchResults: some View {
        let query = viewModel.searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        if query.isEmpty {
            EmptyView()
        } else if query.count < 2 {
            Text("Enter at least 2 characters to search.")
                .font(.caption)
                .foregroundColor(.secondary)
        } else if viewModel.isSearching {
            HStack(spacing: 10) {
                ProgressView()
                Text("Searching cities...")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding(.vertical, 8)
        } else if let error = viewModel.searchErrorMessage {
            VStack(alignment: .leading, spacing: 8) {
                Label("Unable to search cities", systemImage: "exclamationmark.triangle")
                    .font(.subheadline)
                    .foregroundColor(.red)

                Text(error)
                    .font(.caption)
                    .foregroundColor(.secondary)

                Button("Try Again") {
                    Task {
                        await viewModel.searchCities(debounce: false)
                    }
                }
                .font(.subheadline.weight(.medium))
            }
            .padding(.vertical, 8)
        } else if viewModel.hasCompletedSearch && viewModel.cities.isEmpty {
            Label("No cities found. Try another city name.", systemImage: "mappin.slash")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .padding(.vertical, 8)
        } else {
            VStack(spacing: 0) {
                ForEach(viewModel.cities) { city in
                    Button {
                        onCitySelected(city)
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: "mappin.circle.fill")
                                .font(.title3)
                                .foregroundColor(.accentColor)

                            VStack(alignment: .leading, spacing: 3) {
                                Text(city.name)
                                    .font(.body.weight(.medium))
                                    .foregroundColor(.primary)

                                Text(city.country)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }

                            Spacer()

                            Image(systemName: "chevron.right")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        .padding(.vertical, 12)
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)

                    if city.id != viewModel.cities.last?.id {
                        Divider()
                    }
                }
            }
            .padding(.horizontal, 4)
        }
    }
}
