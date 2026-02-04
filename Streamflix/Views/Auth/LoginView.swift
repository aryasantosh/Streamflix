import SwiftUI

struct LoginView: View {
    @EnvironmentObject var appState: AppState
    @State private var email = ""
    @State private var password = ""
    @State private var showPassword = false
    @State private var showSignUp = false
    @State private var showForgotPassword = false
    @State private var isLoading = false
    @State private var rememberMe = true
    @State private var showError = false
    @State private var errorMessage = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                // Background decoration
                VStack {
                    Circle()
                        .fill(StreamflixTheme.primary.opacity(0.1))
                        .frame(width: 300, height: 300)
                        .blur(radius: 100)
                        .offset(x: 150, y: -100)
                    Spacer()
                }
                .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 28) {
                        // Logo
                        VStack(spacing: 16) {
                            ZStack {
                                Circle()
                                    .fill(StreamflixTheme.primary.opacity(0.2))
                                    .frame(width: 90, height: 90)
                                
                                Image(systemName: "play.fill")
                                    .font(.system(size: 40))
                                    .foregroundColor(StreamflixTheme.primary)
                            }
                            
                            Text("STREAMFLIX")
                                .font(.system(size: 26, weight: .black))
                                .foregroundColor(.white)
                                .tracking(2)
                        }
                        .padding(.top, 50)
                        
                        // Title
                        VStack(spacing: 8) {
                            Text("Welcome Back!")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)
                            
                            Text("Sign in to continue watching")
                                .font(.system(size: 15))
                                .foregroundColor(StreamflixTheme.textSecondary)
                        }
                        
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
                        
                        // Form
                        VStack(spacing: 18) {
                            // Email field
                            CustomTextField(
                                icon: "envelope.fill",
                                placeholder: "Email address",
                                text: $email,
                                keyboardType: .emailAddress
                            )
                            
                            // Password field
                            CustomSecureField(
                                icon: "lock.fill",
                                placeholder: "Password",
                                text: $password,
                                showPassword: $showPassword
                            )
                            
                            // Remember me & Forgot password
                            HStack {
                                Button(action: { rememberMe.toggle() }) {
                                    HStack(spacing: 8) {
                                        Image(systemName: rememberMe ? "checkmark.square.fill" : "square")
                                            .foregroundColor(rememberMe ? StreamflixTheme.primary : StreamflixTheme.textMuted)
                                        Text("Remember me")
                                            .font(.system(size: 14))
                                            .foregroundColor(StreamflixTheme.textSecondary)
                                    }
                                }
                                
                                Spacer()
                                
                                Button("Forgot Password?") {
                                    showForgotPassword = true
                                }
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(StreamflixTheme.primary)
                            }
                        }
                        .padding(.horizontal, 24)
                        
                        // Login button
                        VStack(spacing: 16) {
                            Button(action: login) {
                                ZStack {
                                    if isLoading {
                                        ProgressView()
                                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                    } else {
                                        Text("Sign In")
                                            .font(.system(size: 17, weight: .bold))
                                    }
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 18)
                                .background(
                                    LinearGradient(
                                        colors: canLogin ? [StreamflixTheme.primary, StreamflixTheme.primaryDark] : [StreamflixTheme.textMuted, StreamflixTheme.textMuted],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .cornerRadius(12)
                                .shadow(color: canLogin ? StreamflixTheme.primary.opacity(0.4) : Color.clear, radius: 10, x: 0, y: 5)
                            }
                            .disabled(!canLogin || isLoading)
                            
                            // Biometric login
                            Button(action: biometricLogin) {
                                HStack(spacing: 12) {
                                    Image(systemName: "faceid")
                                        .font(.system(size: 22))
                                    Text("Sign in with Face ID")
                                        .font(.system(size: 16, weight: .semibold))
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 16)
                                .background(StreamflixTheme.surfaceBackground)
                                .cornerRadius(12)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(StreamflixTheme.textMuted.opacity(0.3), lineWidth: 1)
                                )
                            }
                        }
                        .padding(.horizontal, 24)
                        
                        // Divider
                        HStack(spacing: 16) {
                            Rectangle()
                                .fill(StreamflixTheme.textMuted.opacity(0.3))
                                .frame(height: 1)
                            Text("or continue with")
                                .font(.system(size: 13))
                                .foregroundColor(StreamflixTheme.textMuted)
                            Rectangle()
                                .fill(StreamflixTheme.textMuted.opacity(0.3))
                                .frame(height: 1)
                        }
                        .padding(.horizontal, 24)
                        
                        // Social login
                        HStack(spacing: 16) {
                            SocialLoginButton(icon: "apple.logo", name: "Apple") {}
                            SocialLoginButton(icon: "g.circle.fill", name: "Google") {}
                        }
                        .padding(.horizontal, 24)
                        
                        // Sign up link
                        HStack(spacing: 4) {
                            Text("Don't have an account?")
                                .foregroundColor(StreamflixTheme.textSecondary)
                            Button("Sign Up") {
                                showSignUp = true
                            }
                            .foregroundColor(StreamflixTheme.primary)
                            .fontWeight(.bold)
                        }
                        .font(.system(size: 15))
                        .padding(.bottom, 40)
                    }
                }
            }
            .navigationDestination(isPresented: $showSignUp) {
                SignUpView()
            }
            .sheet(isPresented: $showForgotPassword) {
                ForgotPasswordView()
            }
            .onAppear {
                loadSavedCredentials()
            }
            .onChange(of: email) { _, _ in
                showError = false
            }
            .onChange(of: password) { _, _ in
                showError = false
            }
        }
    }
    
    private var canLogin: Bool {
        !email.isEmpty && email.contains("@") && password.count >= 4
    }
    
    private func loadSavedCredentials() {
        if let saved = appState.getSavedCredentials() {
            email = saved.email
            password = saved.password
            rememberMe = true
        }
    }
    
    private func login() {
        showError = false
        isLoading = true
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            let success = appState.login(email: email, password: password, rememberMe: rememberMe)
            isLoading = false
            
            if !success {
                errorMessage = appState.authError ?? "Login failed. Please try again."
                showError = true
            }
        }
    }
    
    private func biometricLogin() {
        // Use saved credentials for biometric login
        if let saved = appState.getSavedCredentials() {
            isLoading = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                let success = appState.login(email: saved.email, password: saved.password, rememberMe: true)
                isLoading = false
                
                if !success {
                    errorMessage = "No saved credentials. Please login with email and password first."
                    showError = true
                }
            }
        } else {
            errorMessage = "No saved credentials. Please login with email and password first."
            showError = true
        }
    }
}

// MARK: - Custom Text Field
struct CustomTextField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(StreamflixTheme.textMuted)
                .frame(width: 24)
            
            TextField("", text: $text)
                .placeholder(when: text.isEmpty) {
                    Text(placeholder)
                        .foregroundColor(StreamflixTheme.textMuted)
                }
                .foregroundColor(.white)
                .keyboardType(keyboardType)
                .autocapitalization(.none)
                .disableAutocorrection(true)
        }
        .padding(18)
        .background(StreamflixTheme.surfaceBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(StreamflixTheme.textMuted.opacity(0.2), lineWidth: 1)
        )
    }
}

// MARK: - Custom Secure Field
struct CustomSecureField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    @Binding var showPassword: Bool
    
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundColor(StreamflixTheme.textMuted)
                .frame(width: 24)
            
            Group {
                if showPassword {
                    TextField("", text: $text)
                } else {
                    SecureField("", text: $text)
                }
            }
            .placeholder(when: text.isEmpty) {
                Text(placeholder)
                    .foregroundColor(StreamflixTheme.textMuted)
            }
            .foregroundColor(.white)
            
            Button(action: { showPassword.toggle() }) {
                Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                    .font(.system(size: 16))
                    .foregroundColor(StreamflixTheme.textMuted)
            }
        }
        .padding(18)
        .background(StreamflixTheme.surfaceBackground)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(StreamflixTheme.textMuted.opacity(0.2), lineWidth: 1)
        )
    }
}

// MARK: - Social Login Button
struct SocialLoginButton: View {
    let icon: String
    let name: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: 20))
                Text(name)
                    .font(.system(size: 15, weight: .medium))
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(StreamflixTheme.surfaceBackground)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(StreamflixTheme.textMuted.opacity(0.3), lineWidth: 1)
            )
        }
    }
}

// Placeholder modifier
extension View {
    func placeholder<Content: View>(
        when shouldShow: Bool,
        alignment: Alignment = .leading,
        @ViewBuilder placeholder: () -> Content
    ) -> some View {
        ZStack(alignment: alignment) {
            placeholder().opacity(shouldShow ? 1 : 0)
            self
        }
    }
}

#Preview {
    LoginView()
        .environmentObject(AppState())
}
