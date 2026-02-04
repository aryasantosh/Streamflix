import SwiftUI

struct OnboardingView: View {
    @State private var currentPage = 0
    @State private var showLogin = false
    
    let pages: [OnboardingPage] = [
        OnboardingPage(
            image: "film.stack.fill",
            title: "Unlimited\nmovies, TV\nshows & more",
            description: "Watch anywhere. Cancel anytime.",
            gradient: [Color.red, Color.orange]
        ),
        OnboardingPage(
            image: "tv.fill",
            title: "Watch on any\ndevice",
            description: "Stream on your phone, tablet, laptop, and TV without paying more.",
            gradient: [Color.blue, Color.purple]
        ),
        OnboardingPage(
            image: "arrow.down.circle.fill",
            title: "Download &\nwatch offline",
            description: "Save your favorites easily and always have something to watch.",
            gradient: [Color.green, Color.teal]
        )
    ]
    
    var body: some View {
        ZStack {
            StreamflixTheme.background
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Skip button
                HStack {
                    Spacer()
                    if currentPage < pages.count - 1 {
                        Button("Skip") {
                            showLogin = true
                        }
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(StreamflixTheme.textSecondary)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 10)
                    }
                }
                .frame(height: 50)
                .padding(.top, 50)
                
                // Page content
                TabView(selection: $currentPage) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        OnboardingPageView(page: pages[index])
                            .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                
                // Bottom section
                VStack(spacing: 24) {
                    // Page indicators
                    HStack(spacing: 10) {
                        ForEach(0..<pages.count, id: \.self) { index in
                            Capsule()
                                .fill(currentPage == index ? StreamflixTheme.primary : StreamflixTheme.textMuted.opacity(0.5))
                                .frame(width: currentPage == index ? 24 : 8, height: 8)
                                .animation(.easeInOut(duration: 0.3), value: currentPage)
                        }
                    }
                    
                    // Action button
                    Button(action: {
                        if currentPage < pages.count - 1 {
                            withAnimation(.easeInOut(duration: 0.3)) {
                                currentPage += 1
                            }
                        } else {
                            showLogin = true
                        }
                    }) {
                        HStack(spacing: 8) {
                            Text(currentPage < pages.count - 1 ? "Next" : "Get Started")
                                .font(.system(size: 17, weight: .bold))
                            
                            if currentPage == pages.count - 1 {
                                Image(systemName: "arrow.right")
                                    .font(.system(size: 14, weight: .bold))
                            }
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 18)
                        .background(
                            LinearGradient(
                                colors: [StreamflixTheme.primary, StreamflixTheme.primaryDark],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(12)
                        .shadow(color: StreamflixTheme.primary.opacity(0.4), radius: 10, x: 0, y: 5)
                    }
                    .padding(.horizontal, 24)
                }
                .padding(.bottom, 50)
            }
        }
        .fullScreenCover(isPresented: $showLogin) {
            LoginView()
        }
    }
}

struct OnboardingPage {
    let image: String
    let title: String
    let description: String
    let gradient: [Color]
}

struct OnboardingPageView: View {
    let page: OnboardingPage
    @State private var isAnimating = false
    
    var body: some View {
        VStack(spacing: 50) {
            Spacer()
            
            // Icon with animated background
            ZStack {
                // Outer ring
                Circle()
                    .stroke(
                        LinearGradient(
                            colors: page.gradient.map { $0.opacity(0.3) },
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 2
                    )
                    .frame(width: 220, height: 220)
                    .scaleEffect(isAnimating ? 1.1 : 1.0)
                
                // Middle ring
                Circle()
                    .fill(
                        LinearGradient(
                            colors: page.gradient.map { $0.opacity(0.1) },
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 180, height: 180)
                
                // Inner circle
                Circle()
                    .fill(
                        LinearGradient(
                            colors: page.gradient.map { $0.opacity(0.2) },
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 140, height: 140)
                
                // Icon
                Image(systemName: page.image)
                    .font(.system(size: 65))
                    .foregroundStyle(
                        LinearGradient(
                            colors: page.gradient,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .shadow(color: page.gradient[0].opacity(0.5), radius: 10, x: 0, y: 5)
            }
            .onAppear {
                withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
                    isAnimating = true
                }
            }
            
            // Text content
            VStack(spacing: 16) {
                Text(page.title)
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                
                Text(page.description)
                    .font(.system(size: 16))
                    .foregroundColor(StreamflixTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .lineSpacing(4)
            }
            
            Spacer()
            Spacer()
        }
    }
}

#Preview {
    OnboardingView()
}
