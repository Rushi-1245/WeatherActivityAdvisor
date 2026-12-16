//
//  CitySearchView.swift
//  WeatherActivityAdvisor
//
//  Created by Rushi on 15/12/26.
//

import SwiftUI

struct CitySearchView: View {
    @ObservedObject var viewModel: WeatherActivityViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                TextField("Enter city name", text: $viewModel.searchText)
                    .textFieldStyle(.roundedBorder)
                    .textInputAutocapitalization(.words)
                    .autocorrectionDisabled()
                    .submitLabel(.search)
                    .onSubmit {
                        Task {
                            await viewModel.searchCities()
                        }
                    }

                Button {
                    Task {
                        await viewModel.searchCities()
                    }
                } label: {
                    Image(systemName: "magnifyingglass")
                        .font(.headline)
                        .frame(width: 44, height: 44)
                }
                .buttonStyle(.borderedProminent)
                .disabled(viewModel.searchText.trimmingCharacters(
                    in: .whitespacesAndNewlines
                ).isEmpty)
            }

            if viewModel.isSearching {
                ProgressView("Searching cities...")
            }

            if !viewModel.cities.isEmpty {
                VStack(spacing: 0) {
                    ForEach(viewModel.cities) { city in
                        Button {
                            Task {
                                await viewModel.selectCity(city)
                            }
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(city.name)
                                        .font(.body.weight(.medium))

                                    Text(city.country)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .foregroundColor(.secondary)
                            }
                            .padding(.vertical, 12)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)

                        Divider()
                    }
                }
                .padding(.horizontal, 12)
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
    }
}
