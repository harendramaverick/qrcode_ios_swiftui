//
//  qrcodeApp.swift
//  qrcode
//
//  Created by Harendra on 31/01/26.
//

import SwiftUI

@main
struct qrcodeApp: App {
    @State private var isLoggedIn = false
    var body: some Scene {
        WindowGroup {
            if isLoggedIn {
                MainTabView(isLoggedIn: $isLoggedIn)
            } else {
                LoginView(isLoggedIn: $isLoggedIn)
            }
        }
    }
}
