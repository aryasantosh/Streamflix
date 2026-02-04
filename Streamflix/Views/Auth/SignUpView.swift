import SwiftUI

struct SignUpView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState
    
    @State private var name = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var showPassword = false
    @State private var agreeToTerms = false
    @State private var isLoading = false
    @State private var currentStep = 1
    @State private var showError = false
    @State private var errorMessage = ""
    
    var body: some View {
        ZStack {
            StreamflixTheme.background
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Progress indicator
                    HStack(spacing: 8) {
                        ForEach(1...3, id: \.self) { step in
                            Capsule()
                                .fill(step <= currentStep ? StreamflixTheme.primary : StreamflixTheme.surfaceBackground)
                                .frame(height: 4)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.top, 20)
                    
                    // Title
                    VStack(spacing: 8) {
                        Text("Create your")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                        Text("account")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .padding(.top, 20)
                    
                    // Error message
                    if showError {
                        HStack(spacing: 8) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(StreamflixTheme.error)
                            Text(errorMessage)
                                .font(.system(size: 14))
                                .foregroundColor(StreamflixTheme.error)
                        }
                        .padding(12)
                        .frame(maxWidth: .infinity)
                        .background(StreamflixTheme.error.opacity(0.15))
                        .cornerRadius(8)
                        .padding(.horizontal, 24)
                    }
                    
                    // Form based on step
                    VStack(spacing: 16) {
                        if currentStep == 1 {
                            // Name field
                            FormField(title: "Full Name", placeholder: "Enter your name", text: $name)
                            
                            // Email field
                            FormField(title: "Email", placeholder: "Enter your email", text: $email, keyboardType: .emailAddress)
                        } else if currentStep == 2 {
                            // Password field
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Password")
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
                            
                            // Password strength indicator
                            PasswordStrengthView(password: password)
                            
                            // Confirm password
                            FormField(title: "Confirm Password", placeholder: "Re-enter password", text: $confirmPassword, isSecure: true)
                            
                            if !confirmPassword.isEmpty && password != confirmPassword {
                                Text("Passwords don't match")
                                    .font(.system(size: 12))
                                    .foregroundColor(StreamflixTheme.error)
                            }
                        } else {
                            // Terms and conditions
                            VStack(spacing: 20) {
                                Image(systemName: "checkmark.shield.fill")
                                    .font(.system(size: 60))
                                    .foregroundColor(StreamflixTheme.success)
                                
                                Text("Almost there!")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.white)
                                
                                Toggle(isOn: $agreeToTerms) {
                                    Text("I agree to the Terms of Service and Privacy Policy")
                                        .font(.system(size: 14))
                                        .foregroundColor(StreamflixTheme.textSecondary)
                                }
                                .toggleStyle(CheckboxToggleStyle())
                            }
                            .padding(.vertical, 40)
                        }
                    }
                    .padding(.horizontal, 24)
                    
                    Spacer(minLength: 40)
                    
                    // Action buttons
                    VStack(spacing: 12) {
                        Button(action: nextStep) {
                            if isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            } else {
                                Text(currentStep < 3 ? "Continue" : "Create Account")
                            }
                        }
                        .buttonStyle(PrimaryButtonStyle())
                        .disabled(!canProceed || isLoading)
                        .opacity(canProceed ? 1.0 : 0.6)
                        
                        if currentStep > 1 {
                            Button("Back") {
                                withAnimation {
                                    currentStep -= 1
                                }
                            }
                            .foregroundColor(StreamflixTheme.textSecondary)
                        }
                    }
                    .padding(.horizontal, 24)
                    .padding(.bottom, 40)
                }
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
        .onChange(of: email) { _, _ in
            showError = false
        }
    }
    
    private var canProceed: Bool {
        switch currentStep {
        case 1:
            return !name.isEmpty && !email.isEmpty && email.contains("@")
        case 2:
            return password.count >= 6 && password == confirmPassword
        case 3:
            return agreeToTerms
        default:
            return false
        }
    }
    
    private func nextStep() {
        showError = false
        
        if currentStep < 3 {
            withAnimation {
                currentStep += 1
            }
        } else {
            createAccount()
        }
    }
    
    private func createAccount() {
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            let success = appState.signUp(name: name, email: email, password: password)
            isLoading = false
            
            if !success {
                errorMessage = appState.authError ?? "Sign up failed. Please try again."
                showError = true
                // Go back to step 1 if email already exists
                if appState.authError?.contains("already exists") == true {
                    withAnimation {
                        currentStep = 1
                    }
                }
            }
        }
    }
}

struct FormField: View {
    let title: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    var isSecure: Bool = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 14))
                .foregroundColor(StreamflixTheme.textSecondary)
            
            if isSecure {
                SecureField("", text: $text)
                    .padding(16)
                    .background(StreamflixTheme.surfaceBackground)
                    .cornerRadius(8)
                    .foregroundColor(.white)
                    .placeholder(when: text.isEmpty) {
                        Text(placeholder)
                            .foregroundColor(StreamflixTheme.textMuted)
                            .padding(.leading, 16)
                    }
            } else {
                TextField("", text: $text)
                    .padding(16)
                    .background(StreamflixTheme.surfaceBackground)
                    .cornerRadius(8)
                    .foregroundColor(.white)
                    .keyboardType(keyboardType)
                    .autocapitalization(.none)
                    .placeholder(when: text.isEmpty) {
                        Text(placeholder)
                            .foregroundColor(StreamflixTheme.textMuted)
                            .padding(.leading, 16)
                    }
            }
        }
    }
}

struct PasswordStrengthView: View {
    let password: String
    
    private var strength: Int {
        var score = 0
        if password.count >= 6 { score += 1 }
        if password.count >= 8 { score += 1 }
        if password.rangeOfCharacter(from: .uppercaseLetters) != nil { score += 1 }
        if password.rangeOfCharacter(from: .decimalDigits) != nil { score += 1 }
        return score
    }
    
    private var strengthText: String {
        switch strength {
        case 0: return "Very Weak"
        case 1: return "Weak"
        case 2: return "Fair"
        case 3: return "Good"
        case 4: return "Strong"
        default: return ""
        }
    }
    
    private var strengthColor: Color {
        switch strength {
        case 0, 1: return StreamflixTheme.error
        case 2: return StreamflixTheme.warning
        case 3, 4: return StreamflixTheme.success
        default: return StreamflixTheme.textMuted
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 4) {
                ForEach(0..<4, id: \.self) { index in
                    Capsule()
                        .fill(index < strength ? strengthColor : StreamflixTheme.surfaceBackground)
                        .frame(height: 4)
                }
            }
            
            if !password.isEmpty {
                Text(strengthText)
                    .font(.system(size: 12))
                    .foregroundColor(strengthColor)
            }
        }
    }
}

struct CheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Button(action: { configuration.isOn.toggle() }) {
                Image(systemName: configuration.isOn ? "checkmark.square.fill" : "square")
                    .font(.system(size: 22))
                    .foregroundColor(configuration.isOn ? StreamflixTheme.primary : StreamflixTheme.textMuted)
            }
            configuration.label
        }
    }
}

#Preview {
    NavigationStack {
        SignUpView()
            .environmentObject(AppState())
    }
}
