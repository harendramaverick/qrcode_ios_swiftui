//
//  Colors.swift
//  qrcode
//
//  Created by Harendra on 31/01/26.
//

import SwiftUI

extension Color {
    static let appBackground = Color(UIColor.systemGroupedBackground)
    static let cardBackground = Color(UIColor.secondarySystemBackground)
    static let cardStroke = Color.black.opacity(0.06)
    static let fieldBackground = Color.white
    static let grayText = Color.gray
    static let placeholderText = Color.gray.opacity(0.7)

    // Centralize blueCustom here so all files use the same definition
    static let blueCustom = Color(red: 30/255, green: 108/255, blue: 241/255)
}
