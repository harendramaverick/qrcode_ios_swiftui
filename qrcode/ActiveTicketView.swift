//
//  ActiveTicketView.swift
//  qrcode
//
//  Created by Harendra on 31/01/26.
//

import SwiftUI

struct ActiveTicketView: View {

    // Binding to the main tab selection so we can switch to Dashboard
    @Environment(AppRouter.self) private var router

    // Simple local model for past journeys
    struct PastJourney: Identifiable {
        enum Status {
            case used
            case expired

            var title: String {
                switch self {
                case .used: return "USED"
                case .expired: return "EXPIRED"
                }
            }

            var color: Color {
                switch self {
                case .used: return .gray
                case .expired: return .red
                }
            }

            var background: Color {
                color.opacity(0.12)
            }
        }

        let id = UUID()
        let title: String
        let dateString: String
        let timeString: String
        let status: Status
    }

    // Mock data for the past 4 journeys
    private let pastJourneys: [PastJourney] = [
        .init(title: "North Gate to City Center", dateString: "Oct 24, 2023", timeString: "08:30 AM", status: .used),
        .init(title: "City Center to West Park", dateString: "Oct 23, 2023", timeString: "05:20 PM", status: .used),
        .init(title: "South Station to North Gate", dateString: "Oct 21, 2023", timeString: "09:45 AM", status: .expired),
        .init(title: "West Park to City Center", dateString: "Oct 21, 2023", timeString: "12:15 PM", status: .used)
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {

                // Current Journey Section
                VStack(alignment: .leading, spacing: 12) {
                    Text("CURRENT JOURNEY")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.grayText)

                    CurrentJourneyCard()
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)

                // Past journeys header
                VStack(alignment: .leading, spacing: 8) {
                    Text("PAST 4 JOURNEYS")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.grayText)

                    VStack(spacing: 10) {
                        ForEach(pastJourneys) { item in
                            PastJourneyRow(item: item)
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 8)

                // View full history button
                Button {
                    // Navigate to TripHistoryView if desired
                    // This button intentionally left without navigation to keep it simple.
                } label: {
                    Text("View Full History")
                        .fontWeight(.semibold)
                        .foregroundColor(.blueCustom)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.white)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.cardStroke, lineWidth: 1)
                        )
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 16)
            }
        }
        .background(Color.appBackground.ignoresSafeArea())
        .navigationTitle("Recent Tickets")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    // Switch back to the Home tab
                    router.selectedTab = .home
                } label: {
                    Image(systemName: "chevron.left")
                        .imageScale(.medium)
                }
                .accessibilityLabel("Back to Home")
            }
        }
    }
}

// MARK: - Current Journey Card

private struct CurrentJourneyCard: View {
    var body: some View {
        HStack(alignment: .center, spacing: 12) {

            // Left icon circle
            ZStack {
                Circle()
                    .fill(Color.blueCustom.opacity(0.12))
                    .frame(width: 36, height: 36)
                Image(systemName: "tram.fill")
                    .foregroundColor(.blueCustom)
            }

            VStack(alignment: .leading, spacing: 8) {
                // Top: Status + route title
                HStack(alignment: .firstTextBaseline) {
                    StatusPillActive()
                    Spacer(minLength: 8)
                }

                Text("Central Station to Airport T3")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
                    .lineLimit(2)

                // Date/time + zone info
                Text("Today, 10:45 AM · Zone 1-3")
                    .font(.system(size: 13))
                    .foregroundColor(.grayText)

                // View Ticket button
                Button {
                    // Navigate to actual ticket details view / QR page
                } label: {
                    HStack(spacing: 8) {
                        Text("View Ticket")
                            .font(.system(size: 14, weight: .semibold))
                        Image(systemName: "chevron.right")
                            .font(.system(size: 12, weight: .bold))
                    }
                    .foregroundColor(.blueCustom)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.white)
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.cardStroke, lineWidth: 1)
                    )
                }
                .buttonStyle(.plain)
                .padding(.top, 2)
            }

            Spacer()

            // Ticket thumbnail (placeholder as per mock)
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.gray.opacity(0.15))
                .frame(width: 64, height: 64)
                .overlay(
                    Image(systemName: "qrcode")
                        .font(.system(size: 28))
                        .foregroundColor(.grayText)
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

private struct StatusPillActive: View {
    var body: some View {
        HStack(spacing: 6) {
            Circle()
                .fill(Color.green)
                .frame(width: 6, height: 6)
            Text("ACTIVE")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(.green)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(
            Capsule()
                .fill(Color.green.opacity(0.12))
        )
    }
}

// MARK: - Past Journey Row

private struct PastJourneyRow: View {
    let item: ActiveTicketView.PastJourney

    var body: some View {
        HStack(spacing: 12) {
            // Leading icon circle
            ZStack {
                Circle()
                    .fill(Color.gray.opacity(0.12))
                    .frame(width: 36, height: 36)
                Image(systemName: "tram.fill")
                    .foregroundColor(.gray)
            }

            VStack(alignment: .leading, spacing: 6) {
                Text(item.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.primary)
                    .lineLimit(1)

                HStack(spacing: 10) {
                    HStack(spacing: 6) {
                        Image(systemName: "calendar")
                            .foregroundColor(.grayText)
                        Text(item.dateString)
                            .foregroundColor(.grayText)
                    }
                    .font(.system(size: 12))

                    HStack(spacing: 6) {
                        Image(systemName: "clock")
                            .foregroundColor(.grayText)
                        Text(item.timeString)
                            .foregroundColor(.grayText)
                    }
                    .font(.system(size: 12))
                }
            }

            Spacer()

            StatusPill(status: item.status)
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

private struct StatusPill: View {
    let status: ActiveTicketView.PastJourney.Status

    var body: some View {
        Text(status.title)
            .font(.system(size: 12, weight: .semibold))
            .foregroundColor(status.color)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(status.background)
            )
    }
}


#Preview {
    NavigationStack {
        ActiveTicketView()
    }
    .environment(AppRouter())
}
