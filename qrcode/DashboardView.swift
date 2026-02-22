//
//  BookQRTicketView.swift
//  qrcode
//
//  Created by Harendra on 31/01/26.
//

import SwiftUI

struct DashboardView : View {
    
    @Environment(AppRouter.self) private var router
    
    var body: some View {
        ContentView()
            .navigationTitle("Book QR Ticket")
            .navigationBarTitleDisplayMode(.large)
    }
}

struct ContentView : View {

    @State private var sourceStation: String = "Central Station"
    @State private var destinationStation: String = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {

                // Balance card
                BalanceCard(balance: 25.50)

                // Travel route card
                TravelRouteSection(
                    source: $sourceStation,
                    destination: $destinationStation,
                    onBook: {
                        // Handle booking action
                    }
                )

                // Recent destinations
                RecentDestinationsSection()

                // Map preview
                MapPreviewCard()
            }
            .padding(16)
        }
        .background(Color.appBackground.ignoresSafeArea())
    }
}

// MARK: - Balance

struct BalanceCard: View {
    let balance: Double

    var body: some View {
        HStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Available Balance")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.grayText)

                Text("$\(String(format: "%.2f", balance))")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.primary)

                Button {
                    // Top up action
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "plus.circle.fill")
                        Text("Top Up")
                            .fontWeight(.semibold)
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .background(Color.blueCustom)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.plain)
                .padding(.top, 4)
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            // Decorative right side card
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [Color.blueCustom.opacity(0.25), Color.blueCustom.opacity(0.6)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 140, height: 96)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.blueCustom.opacity(0.2))
                )
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.cardBackground)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.cardStroke, lineWidth: 1)
        )
    }
}

// MARK: - Travel Route

struct TravelRouteSection: View {

    @Binding var source: String
    @Binding var destination: String

    var onBook: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            Text("Travel Route")
                .font(.system(size: 18, weight: .bold))

            RouteInputField(
                label: "SOURCE STATION",
                content: {
                    HStack(spacing: 12) {
                        Image(systemName: "tram.fill")
                            .foregroundColor(.blueCustom)
                        TextField("Source", text: $source)
                            .textInputAutocapitalization(.words)
                    }
                },
                trailing: {
                    Image(systemName: "record.circle")
                        .foregroundColor(.blueCustom)
                }
            )

            RouteInputField(
                label: "DESTINATION STATION",
                content: {
                    HStack(spacing: 12) {
                        Image(systemName: "mappin.and.ellipse")
                            .foregroundColor(.grayText)
                        TextField("Enter destination", text: $destination)
                            .foregroundColor(destination.isEmpty ? .placeholderText : .primary)
                            .textInputAutocapitalization(.words)
                    }
                },
                trailing: {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.grayText)
                }
            )

            Button(action: onBook) {
                HStack(spacing: 10) {
                    Image(systemName: "qrcode")
                    Text("Book QR Ticket")
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity, minHeight: 56)
            }
            .buttonStyle(.borderedProminent)
            .tint(.blueCustom)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.cardBackground)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.cardStroke, lineWidth: 1)
        )
    }
}

struct RouteInputField<Content: View, Trailing: View>: View {

    let label: String
    @ViewBuilder var content: () -> Content
    @ViewBuilder var trailing: () -> Trailing

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(label)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.grayText)

            HStack(spacing: 12) {
                content()

                Spacer()

                trailing()
            }
            .padding(14)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color.fieldBackground)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.cardStroke, lineWidth: 1)
            )
        }
    }
}

// MARK: - Recent Destinations

struct RecentDestinationsSection: View {

    struct Destination: Identifiable {
        let id = UUID()
        let title: String
        let subtitle: String
        let icon: String
    }

    private let items: [Destination] = [
        .init(title: "Airport Terminal 1", subtitle: "Last visited 2 days ago", icon: "clock.arrow.circlepath"),
        .init(title: "Downtown Heights", subtitle: "Frequently visited", icon: "house.fill")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Recent Destinations")
                .font(.system(size: 18, weight: .bold))

            ForEach(items) { item in
                HStack(spacing: 12) {
                    Image(systemName: item.icon)
                        .foregroundColor(.grayText)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(item.title)
                            .font(.system(size: 16, weight: .semibold))
                        Text(item.subtitle)
                            .font(.system(size: 12))
                            .foregroundColor(.grayText)
                    }

                    Spacer()

                    Button("Select") {
                        // select action
                    }
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(.blueCustom)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.cardStroke, lineWidth: 1)
                    )
                }
                .padding(14)
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.cardBackground)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.cardStroke, lineWidth: 1)
                )
            }
        }
        .padding(16)
        .background(Color.clear)
    }
}

// MARK: - Map Preview

struct MapPreviewCard: View {
    var body: some View {
        VStack(spacing: 12) {
            RoundedRectangle(cornerRadius: 16)
                .fill(
                    LinearGradient(
                        colors: [Color.gray.opacity(0.15), Color.gray.opacity(0.25)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(height: 160)
                .overlay(
                    Image(systemName: "map")
                        .font(.system(size: 48, weight: .regular))
                        .foregroundColor(.grayText.opacity(0.6))
                )

            Button {
                // open map
            } label: {
                HStack(spacing: 8) {
                    Text("View Full Map")
                        .fontWeight(.semibold)
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .bold))
                }
                .foregroundColor(.blueCustom)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.white)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.cardStroke, lineWidth: 1)
                )
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.cardBackground)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.cardStroke, lineWidth: 1)
        )
    }
}


#Preview {
    NavigationStack {
        DashboardView()
    }
    .environment(AppRouter())
}
