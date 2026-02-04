import SwiftUI

struct ForgotPasswordView: View {
    @Environment(\.dismiss) var dismiss
    @State private var email = ""
    @State private var isLoading = false
    @State private var showSuccess = false
    @State private var showOTPView = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                VStack(spacing: 32) {
                    // Icon
                    ZStack {
                        Circle()
                            .fill(StreamflixTheme.primary.opacity(0.1))
                            .frame(width: 120, height: 120)
                        
                        Image(systemName: "lock.rotation")
                            .font(.system(size: 50))
                            .foregroundColor(StreamflixTheme.primary)
                    }
                    .padding(.top, 40)
                    
                    // Title
                    VStack(spacing: 12) {
                        Text("Forgot Password?")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Enter your email address and we'll send you a code to reset your password.")
                            .font(.system(size: 14))
                            .foregroundColor(StreamflixTheme.textSecondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    
                    // Email field
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Email")
                            .font(.system(size: 14))
                            .foregroundColor(StreamflixTheme.textSecondary)
                        
                        TextField("", text: $email)
                            .padding(16)
                            .background(StreamflixTheme.surfaceBackground)
                            .cornerRadius(8)
                            .foregroundColor(.white)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .placeholder(when: email.isEmpty) {
                                Text("Enter your email")
                                    .foregroundColor(StreamflixTheme.textMuted)
                                    .padding(.leading, 16)
                            }
                    }
                    .padding(.horizontal, 24)
                    
                    Spacer()
                    
                    // Submit button
                    Button(action: sendResetCode) {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Text("Send Reset Code")
                        }
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(email.isEmpty || !email.contains("@") || isLoading)
                    .opacity(email.isEmpty || !email.contains("@") ? 0.6 : 1.0)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 40)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                    }
                }
            }
            .navigationDestination(isPresented: $showOTPView) {
                OTPVerificationView(email: email)
            }
        }
    }
    
    private func sendResetCode() {
        isLoading = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isLoading = false
            showOTPView = true
        }
    }
}

struct OTPVerificationView: View {
    let email: String
    @Environment(\.dismiss) var dismiss
    @State private var otpCode = ["", "", "", ""]
    @State private var isLoading = false
    @State private var showNewPassword = false
    @FocusState private var focusedField: Int?
    
    var body: some View {
        ZStack {
            StreamflixTheme.background
                .ignoresSafeArea()
            
            VStack(spacing: 32) {
                // Icon
                ZStack {
                    Circle()
                        .fill(StreamflixTheme.primary.opacity(0.1))
                        .frame(width: 120, height: 120)
                    
                    Image(systemName: "envelope.badge")
                        .font(.system(size: 50))
                        .foregroundColor(StreamflixTheme.primary)
                }
                .padding(.top, 40)
                
                // Title
                VStack(spacing: 12) {
                    Text("Enter Verification Code")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("We've sent a 4-digit code to\n\(email)")
                        .font(.system(size: 14))
                        .foregroundColor(StreamflixTheme.textSecondary)
                        .multilineTextAlignment(.center)
                }
                
                // OTP Fields
                HStack(spacing: 16) {
                    ForEach(0..<4, id: \.self) { index in
                        OTPTextField(text: $otpCode[index], index: index, focusedField: $focusedField) {
                            if index < 3 {
                                focusedField = index + 1
                            }
                        }
                    }
                }
                .padding(.horizontal, 40)
                
                // Resend code
                HStack(spacing: 4) {
                    Text("Didn't receive code?")
                        .foregroundColor(StreamflixTheme.textSecondary)
                    Button("Resend") {
                        // Resend logic
                    }
                    .foregroundColor(StreamflixTheme.primary)
                    .fontWeight(.semibold)
                }
                .font(.system(size: 14))
                
                Spacer()
                
                // Verify button
                Button(action: verifyCode) {
                    if isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    } else {
                        Text("Verify")
                    }
                }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(otpCode.joined().count < 4 || isLoading)
                .opacity(otpCode.joined().count < 4 ? 0.6 : 1.0)
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.white)
                }
            }
        }
        .navigationDestination(isPresented: $showNewPassword) {
            NewPasswordView()
        }
        .onAppear {
            focusedField = 0
        }
    }
    
    private func verifyCode() {
        isLoading = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            isLoading = false
            showNewPassword = true
        }
    }
}

struct OTPTextField: View {
    @Binding var text: String
    let index: Int
    var focusedField: FocusState<Int?>.Binding
    var onComplete: () -> Void
    
    var body: some View {
        TextField("", text: $text)
            .keyboardType(.numberPad)
            .multilineTextAlignment(.center)
            .font(.system(size: 24, weight: .bold))
            .foregroundColor(.white)
            .frame(width: 56, height: 56)
            .background(StreamflixTheme.surfaceBackground)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(focusedField.wrappedValue == index ? StreamflixTheme.primary : Color.clear, lineWidth: 2)
            )
            .focused(focusedField, equals: index)
            .onChange(of: text) { _, newValue in
                if newValue.count > 1 {
                    text = String(newValue.prefix(1))
                }
                if newValue.count == 1 {
                    onComplete()
                }
            }
    }
}

struct NewPasswordView: View {
    @Environment(\.dismiss) var dismiss
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var showPassword = false
    @State private var isLoading = false
    @State private var showSuccess = false
    
    var body: some View {
        ZStack {
            StreamflixTheme.background
                .ignoresSafeArea()
            
            if showSuccess {
                // Success state
                VStack(spacing: 24) {
                    ZStack {
                        Circle()
                            .fill(StreamflixTheme.success.opacity(0.1))
                            .frame(width: 120, height: 120)
                        
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 60))
                            .foregroundColor(StreamflixTheme.success)
                    }
                    
                    Text("Password Reset\nSuccessful!")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    Text("You can now login with your new password.")
                        .font(.system(size: 14))
                        .foregroundColor(StreamflixTheme.textSecondary)
                    
                    Button("Back to Login") {
                        // Navigate back to login
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .padding(.horizontal, 24)
                    .padding(.top, 20)
                }
            } else {
                VStack(spacing: 32) {
                    // Title
                    VStack(spacing: 12) {
                        Text("Create New Password")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("Your new password must be different from previously used passwords.")
                            .font(.system(size: 14))
                            .foregroundColor(StreamflixTheme.textSecondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                    }
                    .padding(.top, 40)
                    
                    // Password fields
                    VStack(spacing: 16) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("New Password")
                                .font(.system(size: 14))
                                .foregroundColor(StreamflixTheme.textSecondary)
                            
                            HStack {
                                if showPassword {
                                    TextField("", text: $password)
                                } else {
                                    SecureField("", text: $password)
                                }
                                
                                Button(action: { showPassword.toggle() }) {
                                    Image(systemName: showPassword ? "eye.slash" : "eye")
                                        .foregroundColor(StreamflixTheme.textMuted)
                                }
                            }
                            .padding(16)
                            .background(StreamflixTheme.surfaceBackground)
                            .cornerRadius(8)
                            .foregroundColor(.white)
                        }
                        
                        PasswordStrengthView(password: password)
                        
                        FormField(title: "Confirm Password", placeholder: "Re-enter password", text: $confirmPassword, isSecure: true)
                    }
                    .padding(.horizontal, 24)
                    
                    Spacer()
                    
                    // Submit button
                    Button(action: resetPassword) {
                        if isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        } else {
                            Text("Reset Password")
                        }
                    }
                    .buttonStyle(PrimaryButtonStyle())
                    .disabled(password.count < 6 || password != confirmPassword || isLoading)
                    .opacity(password.count < 6 || password != confirmPassword ? 0.6 : 1.0)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 40)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                if !showSuccess {
                    Button(action: { dismiss() }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                    }
                }
            }
        }
    }
    
    private func resetPassword() {
        isLoading = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isLoading = false
            withAnimation {
                showSuccess = true
            }
        }
    }
}

#Preview {
    ForgotPasswordView()
}
