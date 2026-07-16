//
//  FilterView.swift
//  ProfileCardView
//
//  Created by Pankaj Rana on 16/07/26.
//

/// A standard iOS filter sheet: grouped list, single-select rows with a
/// checkmark (like Settings pickers), toggle rows, a destructive reset
/// row, and the normal Cancel / Done navigation bar. Presented as a
/// resizable sheet with a drag indicator, same as Apple's own filter
/// sheets (Maps, Photos, Mail).

//
//  FilterView.swift
//  ProfileCardView
//

import SwiftUI

struct FilterView: View {
    @Environment(\.dismiss) private var dismiss

    @Binding var filters: FilterOptions
    @State private var draft: FilterOptions

    init(filters: Binding<FilterOptions>) {
        self._filters = filters
        self._draft = State(initialValue: filters.wrappedValue)
    }

    var body: some View {
        ZStack {
            Color.cardBG
                .ignoresSafeArea()

            VStack(spacing: 0) {

                // MARK: Header
                HStack {
                    Button("Cancel") {
                        dismiss()
                    }
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(.white.opacity(0.65))

                    Spacer()

                    Text("Filters")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.white)

                    Spacer()

                    Button("Done") {
                        filters = draft
                        dismiss()
                    }
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.white)
                }
                .padding(.horizontal, 24)
                .padding(.top, 18)

                // MARK: Drag Indicator
                Capsule()
                    .fill(Color.white.opacity(0.35))
                    .frame(width: 72, height: 6)
                    .padding(.top, 20)
                    .padding(.bottom, 34)

                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 34) {

                        // MARK: Sort By
                        VStack(alignment: .leading, spacing: 16) {
                            sectionTitle("SORT BY")

                            LazyVGrid(
                                columns: [
                                    GridItem(.flexible(), spacing: 12),
                                    GridItem(.flexible(), spacing: 12)
                                ],
                                spacing: 12
                            ) {
                                ForEach(SortOption.allCases) { option in
                                    sortButton(option)
                                }
                            }
                        }

                        // MARK: Show Only
                        VStack(alignment: .leading, spacing: 16) {
                            sectionTitle("SHOW ONLY")

                            VStack(spacing: 0) {
                                filterToggle(
                                    title: "Verified Profiles",
                                    icon: "checkmark.seal.fill",
                                    isOn: $draft.verifiedOnly
                                )

                                Divider()
                                    .background(Color.white.opacity(0.12))

                                filterToggle(
                                    title: "Has Creations",
                                    icon: "sparkles",
                                    isOn: $draft.hasCreations
                                )
                            }
                            .padding(.horizontal, 20)
                            .background(Color.cardBGSecondary)
                            .clipShape(RoundedRectangle(cornerRadius: 24))
                            .overlay {
                                RoundedRectangle(cornerRadius: 24)
                                    .stroke(
                                        Color.white.opacity(0.10),
                                        lineWidth: 1
                                    )
                            }
                        }

                        // MARK: Reset
                        Button {
                            withAnimation(.spring(response: 0.3)) {
                                draft = FilterOptions()
                            }
                        } label: {
                            Text("Reset Filters")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundStyle(.white.opacity(0.65))
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 18)
                                .background(Color.white.opacity(0.06))
                                .clipShape(Capsule())
                                .overlay {
                                    Capsule()
                                        .stroke(
                                            Color.white.opacity(0.14),
                                            lineWidth: 1
                                        )
                                }
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 36)
                }
            }
        }
        .preferredColorScheme(.dark)
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.hidden)
        .presentationBackground(Color.cardBG)
    }

    // MARK: - Section Title

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.system(size: 13, weight: .bold))
            .tracking(1.4)
            .foregroundStyle(Color.dimText)
    }

    // MARK: - Sort Button

    @ViewBuilder
    private func sortButton(_ option: SortOption) -> some View {
        let isSelected = draft.sortOption == option

        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                draft.sortOption = option
            }
        } label: {
            HStack(spacing: 10) {
                Text(option.rawValue)
                    .font(.system(size: 16, weight: .semibold))

                Spacer()

                if isSelected {
                    Image(systemName: "checkmark")
                        .font(.system(size: 13, weight: .bold))
                }
            }
            .foregroundStyle(isSelected ? .black : .white)
            .padding(.horizontal, 18)
            .frame(height: 58)
            .background {
                if isSelected {
                    Color.white
                } else {
                    Color.cardBGSecondary
                }
            }
            .clipShape(Capsule())
            .overlay {
                if !isSelected {
                    Capsule()
                        .stroke(
                            Color.white.opacity(0.14),
                            lineWidth: 1
                        )
                }
            }
        }
        .buttonStyle(.plain)
    }

    // MARK: - Toggle Row

    @ViewBuilder
    private func filterToggle(
        title: String,
        icon: String,
        isOn: Binding<Bool>
    ) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 19, weight: .medium))
                .foregroundStyle(.white)
                .frame(width: 34)

            Text(title)
                .font(.system(size: 17, weight: .medium))
                .foregroundStyle(.white)

            Spacer()

            Toggle("", isOn: isOn)
                .labelsHidden()
                .toggleStyle(WhiteToggleStyle())
        }
        .padding(.vertical, 18)
    }
}

// MARK: - Custom White Toggle

struct WhiteToggleStyle: ToggleStyle {

    func makeBody(configuration: Configuration) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                configuration.isOn.toggle()
            }
        } label: {
            Capsule()
                .fill(
                    configuration.isOn
                    ? Color.white
                    : Color.white.opacity(0.16)
                )
                .frame(width: 52, height: 30)
                .overlay {
                    HStack {
                        if configuration.isOn {
                            Spacer()
                        }

                        Circle()
                            .fill(
                                configuration.isOn
                                ? Color.black
                                : Color.white.opacity(0.65)
                            )
                            .frame(width: 24, height: 24)
                            .padding(3)

                        if !configuration.isOn {
                            Spacer()
                        }
                    }
                }
        }
        .buttonStyle(.plain)
    }
}
