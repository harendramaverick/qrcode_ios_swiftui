//
//  ChangePasswordView.swift
//  qrcode
//
//  Created by Harendra on 22/02/26.
//


import SwiftUI

struct ChangePasswordView: View {
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""
    
    @State private var showCurrent = false
    @State private var showNew = false
    @State private var showConfirm = false
    
    // MARK: - Validation
    
    var hasMinLength: Bool {
        newPassword.count >= 8
    }
    
    var hasNumber: Bool {
        newPassword.range(of: "[0-9]", options: .regularExpression) != nil
    }
    
    var hasSpecialCharacter: Bool {
        newPassword.range(of: "[^A-Za-z0-9]", options: .regularExpression) != nil
    }
    
    var passwordsMatch: Bool {
        !confirmPassword.isEmpty && confirmPassword == newPassword
    }
    
    var isFormValid: Bool {
        hasMinLength && hasNumber && hasSpecialCharacter && passwordsMatch
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            
            // MARK: - Current Password
            VStack(alignment: .leading, spacing: 8) {
                Text("Current Password")
                    .font(.subheadline)
                
                passwordField(
                    text: $currentPassword,
                    isVisible: $showCurrent,
                    placeholder: "Enter current password"
                )
                
                Button("Forgot current password?") {
                    // Handle forgot action
                }
                .font(.subheadline)
                .foregroundColor(.blue)
            }
            
            Divider()
            
            // MARK: - New Password
            VStack(alignment: .leading, spacing: 8) {
                Text("New Password")
                    .font(.subheadline)
                
                passwordField(
                    text: $newPassword,
                    isVisible: $showNew,
                    placeholder: "Create new password"
                )
            }
            
            // MARK: - Confirm Password
            VStack(alignment: .leading, spacing: 8) {
                Text("Confirm New Password")
                    .font(.subheadline)
                
                passwordField(
                    text: $confirmPassword,
                    isVisible: $showConfirm,
                    placeholder: "Repeat new password"
                )
            }
            
            // MARK: - Validation Indicators
            VStack(alignment: .leading, spacing: 10) {
                validationRow(
                    text: "At least 8 characters",
                    isValid: hasMinLength
                )
                
                validationRow(
                    text: "Include a number (0-9)",
                    isValid: hasNumber
                )
                
                validationRow(
                    text: "Include a special character",
                    isValid: hasSpecialCharacter
                )
            }
            
            Spacer()
            
            // MARK: - Update Button
            Button {
                // Update password action
            } label: {
                Text("Update Password")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, minHeight: 56)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(isFormValid ? Color.blue : Color.blue.opacity(0.4))
                    )
            }
            //.disabled(!isFormValid)
            
            Spacer(minLength: 10)
        }
        .padding(.horizontal, 24)
        .padding(.top, 16)
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Change Password")
        .navigationBarTitleDisplayMode(.large)
    }
}

// MARK: - Reusable Components

extension ChangePasswordView {
    
    func passwordField(
        text: Binding<String>,
        isVisible: Binding<Bool>,
        placeholder: String
    ) -> some View {
        HStack {
            Group {
                if isVisible.wrappedValue {
                    TextField(placeholder, text: text)
                } else {
                    SecureField(placeholder, text: text)
                }
            }
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            
            Button {
                isVisible.wrappedValue.toggle()
            } label: {
                Image(systemName: isVisible.wrappedValue ? "eye.fill" : "eye.slash.fill")
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.gray.opacity(0.4))
        )
    }
    
    func validationRow(text: String, isValid: Bool) -> some View {
        HStack(spacing: 8) {
            Image(systemName: isValid ? "checkmark.circle.fill" : "circle.fill")
                .foregroundColor(isValid ? .blue : .gray.opacity(0.6))
            
            Text(text)
                .foregroundColor(.blue.opacity(0.8))
                .font(.subheadline)
        }
    }
}

// MARK: - Preview
#Preview {
    ChangePasswordView()
}
