import SwiftUI

struct ErrorView: View {
    let errorCode: String
    let title: String
    let message: String
    var retryAction: (() -> Void)?
    var goBackAction: (() -> Void)?
    
    init(
        errorCode: String = "404",
        title: String = "Not Found",
        message: String = "The content you're looking for doesn't exist or has been removed.",
        retryAction: (() -> Void)? = nil,
        goBackAction: (() -> Void)? = nil
    ) {
        self.errorCode = errorCode
        self.title = title
        self.message = message
        self.retryAction = retryAction
        self.goBackAction = goBackAction
    }
    
    var body: some View {
        ZStack {
            StreamflixTheme.background
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                Spacer()
                
                // Error icon
                ZStack {
                    Circle()
                        .fill(StreamflixTheme.primary.opacity(0.1))
                        .frame(width: 150, height: 150)
                    
                    Circle()
                        .fill(StreamflixTheme.primary.opacity(0.2))
                        .frame(width: 120, height: 120)
                    
                    VStack(spacing: 4) {
                        Text(errorCode)
                            .font(.system(size: 40, weight: .bold))
                            .foregroundColor(StreamflixTheme.primary)
                    }
                }
                
                // Error text
                VStack(spacing: 12) {
                    Text(title)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text(message)
                        .font(.system(size: 14))
                        .foregroundColor(StreamflixTheme.textSecondary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                }
                
                Spacer()
                
                // Action buttons
                VStack(spacing: 12) {
                    if let retryAction = retryAction {
                        Button(action: retryAction) {
                            Text("Try Again")
                        }
                        .buttonStyle(PrimaryButtonStyle())
                    }
                    
                    if let goBackAction = goBackAction {
                        Button(action: goBackAction) {
                            Text("Go Back")
                        }
                        .buttonStyle(SecondaryButtonStyle())
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
    }
}

// MARK: - Network Error View
struct NetworkErrorView: View {
    var retryAction: (() -> Void)?
    
    var body: some View {
        ErrorView(
            errorCode: "!",
            title: "No Connection",
            message: "Please check your internet connection and try again.",
            retryAction: retryAction
        )
    }
}

// MARK: - Server Error View
struct ServerErrorView: View {
    var retryAction: (() -> Void)?
    
    var body: some View {
        ErrorView(
            errorCode: "500",
            title: "Server Error",
            message: "Something went wrong on our end. Please try again later.",
            retryAction: retryAction
        )
    }
}

// MARK: - Content Unavailable View
struct ContentUnavailableView: View {
    var goBackAction: (() -> Void)?
    
    var body: some View {
        ErrorView(
            errorCode: "🔒",
            title: "Content Unavailable",
            message: "This content is not available in your region or has been removed.",
            goBackAction: goBackAction
        )
    }
}

#Preview("404 Error") {
    ErrorView()
}

#Preview("Network Error") {
    NetworkErrorView()
}

#Preview("Server Error") {
    ServerErrorView()
}
