//
//  TripHistoryView.swift
//  qrcode
//
//  Created by Harendra on 31/01/26.
//

import SwiftUI

struct TripHistoryView: View {
    @Environment(AppRouter.self) private var router
    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                // Info line
                Text("Last 10 metro trips")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(.grayText)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
                    .padding(.top, 8)

                // Trip cards
                VStack(spacing: 12) {
                    ForEach(Trip.sample) { trip in
                        TripCard(trip: trip)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 4)

                // Footer note
                Text("Showing last 10 trips. Visit our website for full history.")
                    .font(.system(size: 13))
                    .foregroundColor(.grayText)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
                    .padding(.top, 16)

                // View full statement button
                Button {
                    // Open full statement
                } label: {
                    Text("View Full Statement")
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
                .padding(.bottom, 24)
            }
        }
        .background(Color.appBackground.ignoresSafeArea())
        .navigationTitle("Trip History")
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

// MARK: - Trip Card

private struct TripCard: View {
    let trip: Trip

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Leading icon
            ZStack {
                Circle()
                    .fill(Color.blueCustom.opacity(0.12))
                    .frame(width: 36, height: 36)
                Image(systemName: "tram.fill")
                    .foregroundColor(.blueCustom)
            }
            .padding(.top, 4)

            VStack(alignment: .leading, spacing: 8) {
                // Route + Fare
                HStack(alignment: .firstTextBaseline) {
                    Text("\(trip.source) – \(trip.destination)")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.primary)
                        .lineLimit(1)

                    Spacer(minLength: 8)

                    Text(trip.fareString)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(trip.status.color)
                }

                // Date + Time + Status pill
                HStack(alignment: .center, spacing: 10) {
                    HStack(spacing: 6) {
                        Image(systemName: "calendar")
                            .foregroundColor(.grayText)
                        Text(trip.dateString)
                            .foregroundColor(.grayText)
                    }
                    .font(.system(size: 12))

                    HStack(spacing: 6) {
                        Image(systemName: "clock")
                            .foregroundColor(.grayText)
                        Text(trip.timeString)
                            .foregroundColor(.grayText)
                    }
                    .font(.system(size: 12))

                    Spacer()

                    StatusPill(status: trip.status)
                }
            }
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
    let status: Trip.Status

    var body: some View {
        Text(status.title)
            .font(.system(size: 12, weight: .semibold))
            .foregroundColor(status.color)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(
                Capsule()
                    .fill(status.color.opacity(0.12))
            )
    }
}

// MARK: - Model

private struct Trip: Identifiable {
    let id = UUID()
    let source: String
    let destination: String
    let date: Date
    let fare: Double
    let status: Status

    enum Status {
        case completed
        case adjusted
        case refunded
        case pending

        var title: String {
            switch self {
            case .completed: return "Completed"
            case .adjusted:  return "Adjusted"
            case .refunded:  return "Refunded"
            case .pending:   return "Pending"
            }
        }

        var color: Color {
            switch self {
            case .completed: return .green
            case .adjusted:  return .orange
            case .refunded:  return .red
            case .pending:   return .gray
            }
        }
    }

    var fareString: String {
        "$" + String(format: "%.2f", fare)
    }

    var dateString: String {
        Trip.dateFormatter.string(from: date)
    }

    var timeString: String {
        Trip.timeFormatter.string(from: date)
    }

    static let dateFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "MMM dd, yyyy"
        return f
    }()

    static let timeFormatter: DateFormatter = {
        let f = DateFormatter()
        f.dateFormat = "hh:mm a"
        return f
    }()

    // Sample data to match the mock
    static let sample: [Trip] = [
        .init(source: "Central Station", destination: "North Park", date: Trip.makeDate("2025-02-26 08:15"), fare: 2.75, status: .completed),
        .init(source: "West End", destination: "Downtown", date: Trip.makeDate("2025-02-25 18:05"), fare: 3.25, status: .completed),
        .init(source: "Airport", destination: "Central Station", date: Trip.makeDate("2025-02-23 09:45"), fare: 3.50, status: .completed),
        .init(source: "University", destination: "Library Plaza", date: Trip.makeDate("2025-02-22 11:50"), fare: 1.50, status: .completed),
        .init(source: "East Harbor", destination: "Downtown", date: Trip.makeDate("2025-02-21 08:35"), fare: 2.25, status: .completed),
        .init(source: "Downtown", destination: "West End", date: Trip.makeDate("2025-02-20 19:10"), fare: 3.50, status: .adjusted),
        .init(source: "Central Station", destination: "Airport", date: Trip.makeDate("2025-02-18 07:20"), fare: 3.25, status: .completed),
        .init(source: "East Harbor", destination: "Central Station", date: Trip.makeDate("2025-02-17 17:55"), fare: 2.00, status: .completed),
        .init(source: "Library Plaza", destination: "University", date: Trip.makeDate("2025-02-15 10:30"), fare: 1.50, status: .completed),
        .init(source: "Stadium", destination: "Central Station", date: Trip.makeDate("2025-02-12 19:45"), fare: 1.75, status: .completed)
    ]

    private static func makeDate(_ string: String) -> Date {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd HH:mm"
        f.timeZone = .current
        return f.date(from: string) ?? Date()
    }
}


#Preview {
    NavigationStack {
        TripHistoryView()
    }
    .environment(AppRouter())
}
