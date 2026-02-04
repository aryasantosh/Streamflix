import SwiftUI

// MARK: - Async Image with Placeholder
struct RemoteImage: View {
    let url: String
    var contentMode: ContentMode = .fill
    
    var body: some View {
        AsyncImage(url: URL(string: url)) { phase in
            switch phase {
            case .empty:
                ShimmerView()
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: contentMode)
            case .failure:
                ZStack {
                    StreamflixTheme.cardBackground
                    Image(systemName: "film")
                        .font(.system(size: 30))
                        .foregroundColor(StreamflixTheme.textMuted)
                }
            @unknown default:
                ShimmerView()
            }
        }
    }
}

// MARK: - Shimmer Loading Effect
struct ShimmerView: View {
    @State private var isAnimating = false
    
    var body: some View {
        LinearGradient(
            colors: [
                StreamflixTheme.cardBackground,
                StreamflixTheme.surfaceBackground,
                StreamflixTheme.cardBackground
            ],
            startPoint: .leading,
            endPoint: .trailing
        )
        .mask(Rectangle())
        .offset(x: isAnimating ? 200 : -200)
        .animation(
            Animation.linear(duration: 1.5).repeatForever(autoreverses: false),
            value: isAnimating
        )
        .onAppear {
            isAnimating = true
        }
    }
}

// MARK: - Content Poster Card
struct PosterCard: View {
    let item: ContentItem
    var width: CGFloat = 120
    var showTitle: Bool = false
    var showRank: Int? = nil
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ZStack(alignment: .bottomLeading) {
                HStack(alignment: .bottom, spacing: -15) {
                    // Rank number (for Top 10) - positioned at bottom left
                    if let rank = showRank {
                        Text("\(rank)")
                            .font(.system(size: 100, weight: .black))
                            .foregroundStyle(
                                .linearGradient(
                                    colors: [
                                        StreamflixTheme.textMuted.opacity(0.8),
                                        StreamflixTheme.background
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .shadow(color: .black, radius: 1, x: 1, y: 1)
                            .offset(y: 15)
                    }
                    
                    // Poster image
                    ZStack(alignment: .topLeading) {
                        RemoteImage(url: item.posterImage)
                            .frame(width: showRank != nil ? width * 0.9 : width, height: (showRank != nil ? width * 0.9 : width) * 1.5)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                        
                        // Netflix "N" badge for originals
                        if Int.random(in: 0...2) == 0 {
                            Text("N")
                                .font(.system(size: 14, weight: .black))
                                .foregroundColor(StreamflixTheme.primary)
                                .padding(4)
                                .background(Color.black.opacity(0.7))
                                .cornerRadius(4)
                                .padding(6)
                        }
                    }
                    .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 3)
                }
            }
            
            if showTitle {
                Text(item.title)
                    .font(.system(size: 12))
                    .foregroundColor(StreamflixTheme.textSecondary)
                    .lineLimit(1)
                    .frame(width: width, alignment: .leading)
            }
        }
    }
}

// MARK: - Large Poster Card (for Continue Watching)
struct LargePosterCard: View {
    let item: ContentItem
    var progress: Double = 0.3
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack(alignment: .center) {
                RemoteImage(url: item.backdropImage)
                    .frame(width: 280, height: 160)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                
                // Play button overlay
                Circle()
                    .fill(Color.black.opacity(0.6))
                    .frame(width: 50, height: 50)
                    .overlay(
                        Image(systemName: "play.fill")
                            .foregroundColor(.white)
                            .font(.system(size: 20))
                    )
                
                // Info button
                VStack {
                    HStack {
                        Spacer()
                        Image(systemName: "info.circle")
                            .foregroundColor(.white)
                            .padding(8)
                            .background(Color.black.opacity(0.5))
                            .clipShape(Circle())
                    }
                    Spacer()
                }
                .padding(8)
            }
            
            // Progress bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(StreamflixTheme.surfaceBackground)
                        .frame(height: 3)
                    
                    Rectangle()
                        .fill(StreamflixTheme.primary)
                        .frame(width: geo.size.width * progress, height: 3)
                }
            }
            .frame(height: 3)
            .clipShape(RoundedRectangle(cornerRadius: 2))
        }
        .frame(width: 280)
    }
}

// MARK: - Featured Content Card
struct FeaturedCard: View {
    let item: ContentItem
    @EnvironmentObject var appState: AppState
    @State private var isAnimating = false
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .bottom) {
                // Background image
                RemoteImage(url: item.backdropImage)
                    .frame(width: geometry.size.width, height: geometry.size.height)
                    .clipped()
                
                // Gradient overlay
                LinearGradient(
                    colors: [
                        Color.clear,
                        StreamflixTheme.background.opacity(0.3),
                        StreamflixTheme.background.opacity(0.8),
                        StreamflixTheme.background
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                
                // Content
                VStack(spacing: 16) {
                    Spacer()
                    
                    // Genre tags
                    HStack(spacing: 8) {
                        ForEach(getGenres().prefix(3), id: \.self) { genre in
                            HStack(spacing: 4) {
                                if genre == getGenres().first {
                                    Circle()
                                        .fill(StreamflixTheme.primary)
                                        .frame(width: 4, height: 4)
                                }
                                Text(genre)
                                    .font(.system(size: 12, weight: .medium))
                                    .foregroundColor(.white.opacity(0.9))
                            }
                        }
                    }
                    
                    // Action buttons
                    HStack(spacing: 12) {
                        // Play button
                        Button(action: {}) {
                            HStack(spacing: 8) {
                                Image(systemName: "play.fill")
                                    .font(.system(size: 16))
                                Text("Play")
                                    .font(.system(size: 15, weight: .bold))
                            }
                            .foregroundColor(.black)
                            .padding(.horizontal, 28)
                            .padding(.vertical, 12)
                            .background(Color.white)
                            .cornerRadius(6)
                        }
                        
                        // My List button
                        Button(action: { appState.toggleMyList(item) }) {
                            VStack(spacing: 4) {
                                Image(systemName: appState.isInMyList(item) ? "checkmark" : "plus")
                                    .font(.system(size: 22))
                                Text("My List")
                                    .font(.system(size: 10, weight: .medium))
                            }
                            .foregroundColor(.white)
                            .frame(width: 70)
                        }
                        
                        // Info button
                        Button(action: {}) {
                            VStack(spacing: 4) {
                                Image(systemName: "info.circle")
                                    .font(.system(size: 22))
                                Text("Info")
                                    .font(.system(size: 10, weight: .medium))
                            }
                            .foregroundColor(.white)
                            .frame(width: 70)
                        }
                    }
                    .padding(.bottom, 24)
                }
                .padding(.horizontal, 20)
            }
            .frame(width: geometry.size.width, height: geometry.size.height)
        }
        .frame(height: 500)
    }
    
    private func getGenres() -> [String] {
        switch item {
        case .movie(let movie):
            return movie.genres
        case .tvShow(let show):
            return show.genres
        }
    }
}

// MARK: - Content Row
struct ContentRow: View {
    let category: ContentCategory
    var isTopTen: Bool = false
    var onItemTap: ((ContentItem) -> Void)?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(category.title)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                
                if isTopTen {
                    Text("TOP 10")
                        .font(.system(size: 10, weight: .black))
                        .foregroundColor(.white)
                        .padding(.horizontal, 6)
                        .padding(.vertical, 2)
                        .background(StreamflixTheme.primary)
                        .cornerRadius(2)
                }
            }
            .padding(.horizontal, 16)
            
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: isTopTen ? 24 : 8) {
                    ForEach(Array(category.items.enumerated()), id: \.element.id) { index, item in
                        Button(action: { onItemTap?(item) }) {
                            PosterCard(
                                item: item,
                                width: isTopTen ? 100 : 120,
                                showRank: isTopTen ? index + 1 : nil
                            )
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 4)
            }
        }
    }
}

// MARK: - Profile Avatar
struct ProfileAvatar: View {
    let profile: Profile
    var size: CGFloat = 80
    var isSelected: Bool = false
    
    private var avatarGradient: LinearGradient {
        let colors: [Color] = {
            switch profile.avatarColor {
            case "red": return [Color.red, Color.red.opacity(0.7)]
            case "blue": return [Color.blue, Color.cyan]
            case "green": return [Color.green, Color.mint]
            case "purple": return [Color.purple, Color.pink]
            case "orange": return [Color.orange, Color.yellow]
            default: return [Color.gray, Color.gray.opacity(0.7)]
            }
        }()
        return LinearGradient(colors: colors, startPoint: .topLeading, endPoint: .bottomTrailing)
    }
    
    var body: some View {
        VStack(spacing: 8) {
            ZStack {
                RoundedRectangle(cornerRadius: size * 0.15)
                    .fill(avatarGradient)
                    .frame(width: size, height: size)
                
                if profile.isKids {
                    Image(systemName: "face.smiling.inverse")
                        .font(.system(size: size * 0.45))
                        .foregroundColor(.white)
                } else {
                    Text(String(profile.name.prefix(1)).uppercased())
                        .font(.system(size: size * 0.4, weight: .bold))
                        .foregroundColor(.white)
                }
                
                if isSelected {
                    RoundedRectangle(cornerRadius: size * 0.15)
                        .stroke(Color.white, lineWidth: 3)
                        .frame(width: size, height: size)
                }
            }
            .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 3)
            
            Text(profile.name)
                .font(.system(size: 14, weight: isSelected ? .semibold : .regular))
                .foregroundColor(isSelected ? .white : StreamflixTheme.textSecondary)
        }
    }
}

// MARK: - Custom Tab Bar
struct CustomTabBar: View {
    @Binding var selectedTab: AppState.Tab
    
    var body: some View {
        HStack {
            ForEach(AppState.Tab.allCases, id: \.rawValue) { tab in
                Spacer()
                TabBarButton(tab: tab, isSelected: selectedTab == tab) {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        selectedTab = tab
                    }
                }
                Spacer()
            }
        }
        .padding(.vertical, 10)
        .padding(.bottom, 20)
        .background(
            LinearGradient(
                colors: [Color.clear, StreamflixTheme.background.opacity(0.95), StreamflixTheme.background],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }
}

struct TabBarButton: View {
    let tab: AppState.Tab
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: tab.icon)
                    .font(.system(size: 22))
                    .symbolVariant(isSelected ? .fill : .none)
                Text(tab.title)
                    .font(.system(size: 10, weight: isSelected ? .semibold : .regular))
            }
            .foregroundColor(isSelected ? .white : StreamflixTheme.textMuted)
            .scaleEffect(isSelected ? 1.05 : 1.0)
        }
    }
}

// MARK: - Search Bar
struct SearchBar: View {
    @Binding var text: String
    var placeholder: String = "Search"
    var onSubmit: (() -> Void)?
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(StreamflixTheme.textMuted)
                .font(.system(size: 18))
            
            TextField(placeholder, text: $text)
                .foregroundColor(.white)
                .autocapitalization(.none)
                .disableAutocorrection(true)
                .onSubmit { onSubmit?() }
            
            if !text.isEmpty {
                Button(action: { text = "" }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(StreamflixTheme.textMuted)
                }
            }
        }
        .padding(14)
        .background(StreamflixTheme.surfaceBackground)
        .cornerRadius(10)
    }
}

// MARK: - Loading View
struct LoadingView: View {
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            StreamflixTheme.background
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // Animated logo
                Image(systemName: "play.fill")
                    .font(.system(size: 50))
                    .foregroundColor(StreamflixTheme.primary)
                    .scaleEffect(isAnimating ? 1.2 : 1.0)
                    .animation(
                        Animation.easeInOut(duration: 0.8).repeatForever(autoreverses: true),
                        value: isAnimating
                    )
                
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: StreamflixTheme.primary))
                    .scaleEffect(1.2)
            }
        }
        .onAppear {
            isAnimating = true
        }
    }
}

// MARK: - Empty State View
struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String
    var actionTitle: String?
    var action: (() -> Void)?
    
    var body: some View {
        VStack(spacing: 24) {
            ZStack {
                Circle()
                    .fill(StreamflixTheme.primary.opacity(0.1))
                    .frame(width: 120, height: 120)
                
                Image(systemName: icon)
                    .font(.system(size: 50))
                    .foregroundColor(StreamflixTheme.primary.opacity(0.8))
            }
            
            VStack(spacing: 8) {
                Text(title)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.white)
                
                Text(message)
                    .font(.system(size: 14))
                    .foregroundColor(StreamflixTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            if let actionTitle = actionTitle, let action = action {
                Button(action: action) {
                    Text(actionTitle)
                }
                .buttonStyle(PrimaryButtonStyle(isFullWidth: false))
                .padding(.top, 8)
            }
        }
    }
}

// MARK: - Notification Row
struct NotificationRow: View {
    let notification: AppNotification
    
    var body: some View {
        HStack(spacing: 14) {
            RemoteImage(url: notification.image)
                .frame(width: 70, height: 70)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(notification.title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(notification.message)
                    .font(.system(size: 13))
                    .foregroundColor(StreamflixTheme.textSecondary)
                    .lineLimit(2)
                
                Text(timeAgo(from: notification.date))
                    .font(.system(size: 11))
                    .foregroundColor(StreamflixTheme.textMuted)
            }
            
            Spacer()
            
            if !notification.isRead {
                Circle()
                    .fill(StreamflixTheme.primary)
                    .frame(width: 10, height: 10)
            }
        }
        .padding(14)
        .background(notification.isRead ? Color.clear : StreamflixTheme.cardBackground.opacity(0.5))
        .cornerRadius(12)
    }
    
    private func timeAgo(from date: Date) -> String {
        let interval = Date().timeIntervalSince(date)
        if interval < 3600 {
            return "\(Int(interval / 60))m ago"
        } else if interval < 86400 {
            return "\(Int(interval / 3600))h ago"
        } else {
            return "\(Int(interval / 86400))d ago"
        }
    }
}

// MARK: - Download Row
struct DownloadRow: View {
    let movie: Movie
    var onDelete: (() -> Void)?
    
    var body: some View {
        HStack(spacing: 14) {
            // Thumbnail
            ZStack(alignment: .bottomTrailing) {
                RemoteImage(url: movie.posterImage)
                    .frame(width: 100, height: 140)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                
                // Quality badge
                Text("HD")
                    .font(.system(size: 9, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(StreamflixTheme.surfaceBackground)
                    .cornerRadius(4)
                    .padding(6)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(movie.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .lineLimit(2)
                
                Text("\(movie.duration) • \(movie.rating)")
                    .font(.system(size: 12))
                    .foregroundColor(StreamflixTheme.textSecondary)
                
                if let progress = movie.downloadProgress {
                    if progress < 1.0 {
                        VStack(alignment: .leading, spacing: 4) {
                            ProgressView(value: progress)
                                .progressViewStyle(LinearProgressViewStyle(tint: StreamflixTheme.primary))
                            Text("Downloading... \(Int(progress * 100))%")
                                .font(.system(size: 11))
                                .foregroundColor(StreamflixTheme.textMuted)
                        }
                    } else {
                        HStack(spacing: 6) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(StreamflixTheme.success)
                            Text("Downloaded")
                                .foregroundColor(StreamflixTheme.success)
                        }
                        .font(.system(size: 13, weight: .medium))
                    }
                }
            }
            
            Spacer()
            
            if movie.downloadProgress == 1.0 {
                Menu {
                    Button(action: {}) {
                        Label("Play", systemImage: "play.fill")
                    }
                    Button(role: .destructive, action: { onDelete?() }) {
                        Label("Delete Download", systemImage: "trash")
                    }
                } label: {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                        .frame(width: 44, height: 44)
                }
            }
        }
        .padding(12)
        .background(StreamflixTheme.cardBackground)
        .cornerRadius(12)
    }
}
