import SwiftUI

struct SplashView: View {
    @State private var isAnimating = false
    @State private var showOnboarding = false
    @State private var logoScale: CGFloat = 0.5
    @State private var logoOpacity: Double = 0
    @State private var textOpacity: Double = 0
    @State private var glowRadius: CGFloat = 0
    
    var body: some View {
        ZStack {
            // Background
            StreamflixTheme.background
                .ignoresSafeArea()
            
            // Animated background particles
            GeometryReader { geo in
                ForEach(0..<20, id: \.self) { i in
                    Circle()
                        .fill(StreamflixTheme.primary.opacity(0.1))
                        .frame(width: CGFloat.random(in: 4...12))
                        .position(
                            x: CGFloat.random(in: 0...geo.size.width),
                            y: CGFloat.random(in: 0...geo.size.height)
                        )
                        .opacity(isAnimating ? 0.8 : 0.2)
                        .animation(
                            Animation.easeInOut(duration: Double.random(in: 1...3))
                                .repeatForever(autoreverses: true)
                                .delay(Double.random(in: 0...1)),
                            value: isAnimating
                        )
                }
            }
            
            VStack(spacing: 24) {
                // Logo
                ZStack {
                    // Outer glow
                    Circle()
                        .fill(StreamflixTheme.primary.opacity(0.2))
                        .frame(width: 160, height: 160)
                        .blur(radius: glowRadius)
                    
                    // Inner glow
                    Circle()
                        .fill(StreamflixTheme.primary.opacity(0.3))
                        .frame(width: 120, height: 120)
                        .blur(radius: glowRadius * 0.5)
                    
                    // Logo icon
                    ZStack {
                        // Background circle
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [StreamflixTheme.primary, StreamflixTheme.primaryDark],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 100, height: 100)
                            .shadow(color: StreamflixTheme.primary.opacity(0.5), radius: 20, x: 0, y: 10)
                        
                        // Play icon
                        Image(systemName: "play.fill")
                            .font(.system(size: 45))
                            .foregroundColor(.white)
                            .offset(x: 4)
                    }
                    .scaleEffect(logoScale)
                    .opacity(logoOpacity)
                }
                
                // Text
                VStack(spacing: 8) {
                    Text("STREAMFLIX")
                        .font(.system(size: 36, weight: .black, design: .rounded))
                        .foregroundColor(.white)
                        .tracking(4)
                    
                    Text("Unlimited Entertainment")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(StreamflixTheme.textSecondary)
                        .tracking(2)
                }
                .opacity(textOpacity)
            }
        }
        .onAppear {
            // Start animations
            withAnimation(.easeOut(duration: 0.8)) {
                logoScale = 1.0
                logoOpacity = 1.0
            }
            
            withAnimation(.easeOut(duration: 1.0).delay(0.3)) {
                textOpacity = 1.0
            }
            
            withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                glowRadius = 30
            }
            
            isAnimating = true
            
            // Navigate after delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                showOnboarding = true
            }
        }
        .fullScreenCover(isPresented: $showOnboarding) {
            OnboardingView()
        }
    }
}

#Preview {
    SplashView()
}
