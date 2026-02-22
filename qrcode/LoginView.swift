//
//  LoginView.swift
//  qrcode
//
//  Created by Harendra on 31/01/26.
//


import SwiftUI

struct LoginView: View {

    @Binding var isLoggedIn: Bool
    
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var passwordVisible: Bool = false

    // Push navigation state (Bool)
    @State private var showDashboard = false
    
    @State private var showDetails = false
    
    var body: some View {
        NavigationStack
        {
            VStack {
                Spacer().frame(height: 32)
                
                // App Icon
                ZStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.blueCustom)
                        .frame(width: 72, height: 72)
                    
                    Image(systemName: "tram.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 36, height: 36)
                        .foregroundColor(.white)
                }
                
                Spacer().frame(height: 24)
                
                Text("Welcome back")
                    .font(.system(size: 28, weight: .bold))
                
                Spacer().frame(height: 8)
                
                Text("Ready for your next journey?")
                    .font(.system(size: 16))
                    .foregroundColor(.gray)
                
                Spacer().frame(height: 32)
                
                // Email / Mobile
                TextField("Email / Mobile Number", text: $email)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled()
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.4))
                    )
                
                Spacer().frame(height: 16)
                
                // Password
                HStack {
                    Group {
                        if passwordVisible {
                            TextField("Password", text: $password)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled()
                        } else {
                            SecureField("Password", text: $password)
                                .textInputAutocapitalization(.never)
                                .autocorrectionDisabled()
                        }
                    }
                    
                    Button {
                        passwordVisible.toggle()
                    } label: {
                        Image(systemName: passwordVisible ? "eye.fill" : "eye.slash.fill")
                            .foregroundColor(.gray)
                    }
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.4))
                )
                
                Spacer().frame(height: 8)
                
                // Forgot Password
                HStack {
                    Spacer()
                    Button("Forgot Password?") {
                        showDetails = true
                    }
                    .foregroundColor(.blueCustom)
                    .font(.system(size: 14))
                }
                
                Spacer().frame(height: 24)
                
                // Login Button
                Button {
                    // Perform validation/auth if needed, then navigate
                    isLoggedIn = true
                } label: {
                    HStack {
                        Text("Login")
                            .font(.system(size: 18, weight: .medium))
                        Image(systemName: "arrow.right")
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, minHeight: 56)
                    .background(Color.blueCustom)
                    .cornerRadius(14)
                }
                
                Spacer().frame(height: 32)
                
                // Divider
                HStack(alignment: .center) {
                    Rectangle()
                        .fill(Color.gray.opacity(0.4))
                        .frame(height: 1)
                        .frame(maxWidth: .infinity)
                    
                    Text("New Commuter?")
                        .foregroundColor(.gray)
                        .font(.system(size: 14))
                    
                    
                    Rectangle()
                        .fill(Color.gray.opacity(0.4))
                        .frame(height: 1)
                        .frame(maxWidth: .infinity)
                }
                
                Spacer().frame(height: 16)
                
                // Create Account
                Button {
                    // Navigate to Signup
                } label: {
                    Text("Create an Account")
                        .foregroundColor(.blueCustom)
                        .frame(maxWidth: .infinity, minHeight: 56)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.gray.opacity(0.4))
                        )
                }
                
                Spacer()
            }
            
            .padding(.horizontal, 24)
            .background(Color.white)
            .ignoresSafeArea(edges: .bottom)
            .navigationDestination(isPresented: $showDetails) {
                ChangePasswordView()
            }
        }
    }
}



#Preview("Logged In") {
    LoginView(isLoggedIn: .constant(false))
}
