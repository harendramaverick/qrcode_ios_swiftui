//
//  ProfileView.swift
//  qrcode
//
//  Created by Harendra on 31/01/26.
//

import SwiftUI

struct ProfileView: View {
    @Environment(AppRouter.self) private var router
    
    @Binding var isLoggedIn: Bool
    
    struct Row: Identifiable {
        let id = UUID()
        let icon: String
        let iconTint: Color
        let title: String
        let action: () -> Void
    }

    private var rows: [Row] {
        [
            Row(icon: "person.text.rectangle", iconTint: .blueCustom, title: "Personal Information") {},
            Row(icon: "creditcard.fill", iconTint: .blueCustom, title: "Payment Methods") {},
            Row(icon: "chart.bar.fill", iconTint: .blueCustom, title: "Trip Statistics") {},
            Row(icon: "bell.badge.fill", iconTint: .blueCustom, title: "Notification Settings") {},
            Row(icon: "lock.fill", iconTint: .blueCustom, title: "Security & Password") {},
            Row(icon: "questionmark.circle.fill", iconTint: .blueCustom, title: "Support") {}
        ]
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                header

                // Settings list
                VStack(spacing: 12) {
                    ForEach(rows) { row in
                        Button {
                            row.action()
                        } label: {
                            HStack(spacing: 12) {
                                ZStack {
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.blueCustom.opacity(0.12))
                                        .frame(width: 40, height: 40)
                                    Image(systemName: row.icon)
                                        .foregroundColor(row.iconTint)
                                }

                                Text(row.title)
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.primary)

                                Spacer()

                                Image(systemName: "chevron.right")
                                    .font(.system(size: 14, weight: .semibold))
                                    .foregroundColor(.grayText)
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
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)

                // Logout button card
                Button {
                    // Handle logout
                    isLoggedIn = false
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "rectangle.portrait.and.arrow.right")
                        Text("Logout")
                            .font(.system(size: 16, weight: .semibold))
                    }
                    .foregroundColor(.red)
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
                    .padding(.horizontal, 16)
                }
                .padding(.top, 4)

                // Footer version
                Text("MetroPass iOS v2.4.1")
                    .font(.system(size: 12))
                    .foregroundColor(.grayText)
                    .padding(.top, 8)
                    .padding(.bottom, 24)
            }
        }
        .background(Color.appBackground.ignoresSafeArea())
        .navigationTitle("Profile")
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

    private var header: some View {
        VStack(spacing: 12) {
            // Avatar
            ZStack {
                Circle()
                    .fill(Color.white)
                    .frame(width: 90, height: 90)
                    .overlay(
                        Circle()
                            .stroke(Color.cardStroke, lineWidth: 1)
                    )

                // Placeholder avatar (use AsyncImage if you have a URL later)
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .scaledToFit()
                    .foregroundColor(.blueCustom.opacity(0.8))
                    .frame(width: 84, height: 84)
            }

            // Name
            Text("Alex Johnson")
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(.primary)

            // Badge
            Text("Frequent Commuter")
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.blueCustom)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(Color.blueCustom.opacity(0.12))
                )
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 24)
        .padding(.bottom, 8)
    }
}


#Preview {
    NavigationStack {
        ProfileView(isLoggedIn: .constant(false))
    }
    .environment(AppRouter())
}
