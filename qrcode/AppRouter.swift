//
//  AppRouter.swift
//  qrcode
//
//  Created by Harendra on 22/02/26.
//


import SwiftUI

// MARK: - Router (iOS 17+)

@Observable
class AppRouter {
    var selectedTab: Tab = .home
    
    var homePath    = NavigationPath()
    var ticketsPath = NavigationPath()
    var historyPath = NavigationPath()
    var profilePath = NavigationPath()
}

enum Tab {
    case home
    case tickets
    case history
    case profile
}

// MARK: - Main Tab View

struct MainTabView: View {
    
    @Binding var isLoggedIn: Bool
    
    @State private var router = AppRouter()
    
    var body: some View {
        
        TabView(selection: $router.selectedTab) {
            
            // HOME TAB
            NavigationStack(path: $router.homePath) {
                DashboardView()
            }
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            .tag(Tab.home)
            
            
            // TICKETS TAB
            NavigationStack(path: $router.ticketsPath) {
                ActiveTicketView()
            }
            .tabItem {
                Label("Tickets", systemImage: "ticket.fill")
            }
            .tag(Tab.tickets)
            
            
            // HISTORY TAB
            NavigationStack(path: $router.historyPath) {
                TripHistoryView()
            }
            .tabItem {
                Label("History", systemImage: "doc.text.fill")
            }
            .tag(Tab.history)
            
            
            // PROFILE TAB
            NavigationStack(path: $router.profilePath) {
                ProfileView(isLoggedIn: $isLoggedIn)
            }
            .tabItem {
                Label("Profile", systemImage: "person.fill")
            }
            .tag(Tab.profile)
        }
        .environment(router)
    }
}

#Preview {
    MainTabView(isLoggedIn: .constant(false))
}
