import SwiftUI

struct VideoPlayerView: View {
    let item: ContentItem
    @Environment(\.dismiss) var dismiss
    @State private var isPlaying = true
    @State private var showControls = true
    @State private var currentTime: Double = 125
    @State private var duration: Double = 7200 // 2 hours
    @State private var isMuted = false
    @State private var brightness: Double = 0.5
    @State private var showEpisodes = false
    @State private var controlsTimer: Timer?
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Video background
                Color.black
                    .ignoresSafeArea()
                
                // Simulated video content with backdrop
                RemoteImage(url: item.backdropImage, contentMode: .fill)
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .clipped()
                    .overlay(Color.black.opacity(0.3))
                    .ignoresSafeArea()
                
                // Controls overlay
                if showControls {
                    controlsOverlay(geometry: geometry)
                        .transition(.opacity)
                }
            }
            .onTapGesture {
                withAnimation(.easeInOut(duration: 0.2)) {
                    showControls.toggle()
                }
                if showControls {
                    scheduleHideControls()
                }
            }
            .gesture(
                DragGesture(minimumDistance: 50)
                    .onEnded { value in
                        if value.translation.height > 100 {
                            dismiss()
                        }
                    }
            )
        }
        .ignoresSafeArea()
        .statusBarHidden(true)
        .onAppear {
            scheduleHideControls()
        }
        .onDisappear {
            controlsTimer?.invalidate()
        }
    }
    
    // MARK: - Controls Overlay
    private func controlsOverlay(geometry: GeometryProxy) -> some View {
        ZStack {
            // Gradient backgrounds
            VStack {
                LinearGradient(
                    colors: [Color.black.opacity(0.8), Color.clear],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 150)
                
                Spacer()
                
                LinearGradient(
                    colors: [Color.clear, Color.black.opacity(0.8)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 200)
            }
            .ignoresSafeArea()
            
            VStack {
                // Top bar
                topBar
                
                Spacer()
                
                // Center controls
                centerControls
                
                Spacer()
                
                // Bottom bar
                bottomBar(width: geometry.size.width)
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 50)
        }
    }
    
    // MARK: - Top Bar
    private var topBar: some View {
        HStack(alignment: .top) {
            Button(action: { dismiss() }) {
                Image(systemName: "chevron.down")
                    .font(.system(size: 22, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(Color.white.opacity(0.1))
                    .clipShape(Circle())
            }
            
            Spacer()
            
            VStack(spacing: 4) {
                Text(item.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                
                if case .tvShow = item {
                    Text("S1 E1 • Pilot")
                        .font(.system(size: 13))
                        .foregroundColor(StreamflixTheme.textSecondary)
                }
            }
            
            Spacer()
            
            HStack(spacing: 16) {
                Button(action: { isMuted.toggle() }) {
                    Image(systemName: isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                }
                
                Button(action: {}) {
                    Image(systemName: "airplayvideo")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                }
                
                Button(action: {}) {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                }
            }
            .frame(width: 120)
        }
    }
    
    // MARK: - Center Controls
    private var centerControls: some View {
        HStack(spacing: 70) {
            // Rewind
            Button(action: { currentTime = max(0, currentTime - 10) }) {
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.1))
                        .frame(width: 60, height: 60)
                    
                    VStack(spacing: 2) {
                        Image(systemName: "gobackward.10")
                            .font(.system(size: 26))
                    }
                    .foregroundColor(.white)
                }
            }
            
            // Play/Pause
            Button(action: { isPlaying.toggle() }) {
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.2))
                        .frame(width: 80, height: 80)
                    
                    Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                        .font(.system(size: 36))
                        .foregroundColor(.white)
                        .offset(x: isPlaying ? 0 : 3)
                }
            }
            
            // Forward
            Button(action: { currentTime = min(duration, currentTime + 10) }) {
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.1))
                        .frame(width: 60, height: 60)
                    
                    VStack(spacing: 2) {
                        Image(systemName: "goforward.10")
                            .font(.system(size: 26))
                    }
                    .foregroundColor(.white)
                }
            }
        }
    }
    
    // MARK: - Bottom Bar
    private func bottomBar(width: CGFloat) -> some View {
        VStack(spacing: 20) {
            // Progress bar
            VStack(spacing: 10) {
                // Custom slider
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        // Background track
                        Capsule()
                            .fill(Color.white.opacity(0.3))
                            .frame(height: 4)
                        
                        // Buffer track
                        Capsule()
                            .fill(Color.white.opacity(0.5))
                            .frame(width: geo.size.width * 0.7, height: 4)
                        
                        // Progress track
                        Capsule()
                            .fill(StreamflixTheme.primary)
                            .frame(width: geo.size.width * (currentTime / duration), height: 4)
                        
                        // Thumb
                        Circle()
                            .fill(StreamflixTheme.primary)
                            .frame(width: 14, height: 14)
                            .offset(x: geo.size.width * (currentTime / duration) - 7)
                            .gesture(
                                DragGesture()
                                    .onChanged { value in
                                        let newTime = (value.location.x / geo.size.width) * duration
                                        currentTime = max(0, min(duration, newTime))
                                    }
                            )
                    }
                }
                .frame(height: 14)
                
                // Time labels
                HStack {
                    Text(formatTime(currentTime))
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Text("-\(formatTime(duration - currentTime))")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.white)
                }
            }
            
            // Bottom actions
            HStack(spacing: 0) {
                // Episodes (for TV shows)
                if case .tvShow = item {
                    PlayerActionButton(icon: "list.bullet", title: "Episodes") {
                        showEpisodes = true
                    }
                }
                
                Spacer()
                
                // Subtitles
                PlayerActionButton(icon: "captions.bubble", title: "Subtitles") {}
                
                Spacer()
                
                // Audio
                PlayerActionButton(icon: "speaker.wave.3", title: "Audio") {}
                
                Spacer()
                
                // Speed
                PlayerActionButton(icon: "gauge.with.needle", title: "Speed") {}
                
                if case .tvShow = item {
                    Spacer()
                    
                    // Next episode
                    PlayerActionButton(icon: "forward.end.fill", title: "Next") {}
                }
            }
        }
    }
    
    // MARK: - Helper Methods
    private func formatTime(_ seconds: Double) -> String {
        let hours = Int(seconds) / 3600
        let mins = (Int(seconds) % 3600) / 60
        let secs = Int(seconds) % 60
        
        if hours > 0 {
            return String(format: "%d:%02d:%02d", hours, mins, secs)
        } else {
            return String(format: "%d:%02d", mins, secs)
        }
    }
    
    private func scheduleHideControls() {
        controlsTimer?.invalidate()
        controlsTimer = Timer.scheduledTimer(withTimeInterval: 4, repeats: false) { _ in
            if showControls && isPlaying {
                withAnimation(.easeInOut(duration: 0.3)) {
                    showControls = false
                }
            }
        }
    }
}

struct PlayerActionButton: View {
    let icon: String
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 22))
                Text(title)
                    .font(.system(size: 11))
            }
            .foregroundColor(.white)
            .frame(width: 70)
        }
    }
}

#Preview {
    VideoPlayerView(item: .movie(SampleData.movies[0]))
}
