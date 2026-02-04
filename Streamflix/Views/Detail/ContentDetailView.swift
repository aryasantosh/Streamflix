import SwiftUI

struct ContentDetailView: View {
    let item: ContentItem
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var appState: AppState
    @State private var selectedSeason = 1
    @State private var showShareSheet = false
    @State private var showPlayer = false
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    // Hero section
                    heroSection
                    
                    // Content info
                    VStack(alignment: .leading, spacing: 20) {
                        // Action buttons
                        actionButtons
                        
                        // Match & Meta info
                        metaInfoSection
                        
                        // Description
                        Text(getDescription())
                            .font(.system(size: 14))
                            .foregroundColor(StreamflixTheme.textSecondary)
                            .lineSpacing(4)
                            .fixedSize(horizontal: false, vertical: true)
                        
                        // Cast & Crew
                        castSection
                        
                        // Episodes (for TV Shows)
                        if case .tvShow(let show) = item {
                            episodesSection(show: show)
                        }
                        
                        // More Like This
                        moreLikeThisSection
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 16)
                    .padding(.bottom, 100)
                }
            }
            .scrollIndicators(.hidden)
            .background(StreamflixTheme.background)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 32, height: 32)
                            .background(StreamflixTheme.surfaceBackground.opacity(0.9))
                            .clipShape(Circle())
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showShareSheet = true }) {
                        Image(systemName: "square.and.arrow.up")
                            .font(.system(size: 16))
                            .foregroundColor(.white)
                    }
                }
            }
            .toolbarBackground(.hidden, for: .navigationBar)
            .fullScreenCover(isPresented: $showPlayer) {
                VideoPlayerView(item: item)
            }
        }
    }
    
    // MARK: - Hero Section
    private var heroSection: some View {
        ZStack(alignment: .bottom) {
            // Background image
            RemoteImage(url: item.backdropImage)
                .frame(height: 280)
                .clipped()
            
            // Gradient overlay
            LinearGradient(
                colors: [
                    Color.clear,
                    StreamflixTheme.background.opacity(0.5),
                    StreamflixTheme.background
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            
            // Poster and title
            HStack(alignment: .bottom, spacing: 16) {
                // Mini poster
                RemoteImage(url: item.posterImage)
                    .frame(width: 100, height: 150)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
                    .shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: 5)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(item.title)
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                        .shadow(color: .black, radius: 3, x: 0, y: 1)
                    
                    // Quick info
                    HStack(spacing: 8) {
                        Text(getYear())
                        Text("•")
                        Text(getRating())
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(StreamflixTheme.surfaceBackground)
                            .cornerRadius(4)
                        Text("•")
                        Text(getDuration())
                    }
                    .font(.system(size: 12))
                    .foregroundColor(StreamflixTheme.textSecondary)
                }
                
                Spacer()
            }
            .padding(16)
        }
    }
    
    // MARK: - Meta Info Section
    private var metaInfoSection: some View {
        HStack(spacing: 12) {
            // Match percentage
            Text("\(getMatchPercentage())% Match")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(StreamflixTheme.success)
            
            // HD badge
            Text("HD")
                .font(.system(size: 10, weight: .bold))
                .foregroundColor(.white)
                .padding(.horizontal, 6)
                .padding(.vertical, 3)
                .overlay(
                    RoundedRectangle(cornerRadius: 3)
                        .stroke(StreamflixTheme.textMuted, lineWidth: 1)
                )
            
            // 5.1 audio
            HStack(spacing: 2) {
                Image(systemName: "speaker.wave.3.fill")
                    .font(.system(size: 8))
                Text("5.1")
                    .font(.system(size: 10, weight: .bold))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 6)
            .padding(.vertical, 3)
            .overlay(
                RoundedRectangle(cornerRadius: 3)
                    .stroke(StreamflixTheme.textMuted, lineWidth: 1)
            )
            
            Spacer()
        }
    }
    
    // MARK: - Action Buttons
    private var actionButtons: some View {
        VStack(spacing: 10) {
            // Play button
            Button(action: { showPlayer = true }) {
                HStack(spacing: 10) {
                    Image(systemName: "play.fill")
                        .font(.system(size: 18))
                    Text("Play")
                        .font(.system(size: 16, weight: .bold))
                }
                .foregroundColor(.black)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(Color.white)
                .cornerRadius(6)
            }
            
            // Download button
            Button(action: {
                if case .movie(let movie) = item {
                    appState.downloadMovie(movie)
                }
            }) {
                HStack(spacing: 10) {
                    Image(systemName: "arrow.down.to.line")
                        .font(.system(size: 16))
                    Text("Download")
                        .font(.system(size: 16, weight: .semibold))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
                .background(StreamflixTheme.surfaceBackground)
                .cornerRadius(6)
            }
            
            // Secondary actions
            HStack(spacing: 0) {
                Spacer()
                
                // My List
                ActionButton(
                    icon: appState.isInMyList(item) ? "checkmark" : "plus",
                    title: "My List"
                ) {
                    appState.toggleMyList(item)
                }
                
                Spacer()
                
                // Rate
                ActionButton(icon: "hand.thumbsup", title: "Rate") {}
                
                Spacer()
                
                // Share
                ActionButton(icon: "paperplane", title: "Share") {
                    showShareSheet = true
                }
                
                Spacer()
            }
            .padding(.top, 8)
        }
    }
    
    // MARK: - Cast Section
    private var castSection: some View {
        Group {
            if case .movie(let movie) = item {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Cast: \(movie.cast.joined(separator: ", "))")
                        .foregroundColor(StreamflixTheme.textSecondary)
                    
                    Text("Director: \(movie.director)")
                        .foregroundColor(StreamflixTheme.textSecondary)
                    
                    Text("Genres: \(movie.genres.joined(separator: ", "))")
                        .foregroundColor(StreamflixTheme.textSecondary)
                }
                .font(.system(size: 13))
                .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }
    
    // MARK: - Episodes Section
    private func episodesSection(show: TVShow) -> some View {
        VStack(alignment: .leading, spacing: 16) {
            // Season picker
            HStack {
                Text("Episodes")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Menu {
                    ForEach(1...show.seasons, id: \.self) { season in
                        Button("Season \(season)") {
                            selectedSeason = season
                        }
                    }
                } label: {
                    HStack(spacing: 6) {
                        Text("Season \(selectedSeason)")
                            .font(.system(size: 14, weight: .medium))
                        Image(systemName: "chevron.down")
                            .font(.system(size: 12))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(StreamflixTheme.surfaceBackground)
                    .cornerRadius(6)
                }
            }
            
            // Episode list
            ForEach(show.episodes) { episode in
                EpisodeRow(episode: episode)
            }
        }
        .padding(.top, 8)
    }
    
    // MARK: - More Like This
    private var moreLikeThisSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("More Like This")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
            
            LazyVGrid(columns: [
                GridItem(.flexible(), spacing: 10),
                GridItem(.flexible(), spacing: 10),
                GridItem(.flexible(), spacing: 10)
            ], spacing: 10) {
                ForEach(SampleData.movies.shuffled().prefix(6)) { movie in
                    RemoteImage(url: movie.posterImage)
                        .frame(height: 160)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                }
            }
        }
        .padding(.top, 24)
    }
    
    // MARK: - Helper Methods
    private func getDescription() -> String {
        switch item {
        case .movie(let movie): return movie.description
        case .tvShow(let show): return show.description
        }
    }
    
    private func getMatchPercentage() -> Int {
        switch item {
        case .movie(let movie): return movie.matchPercentage
        case .tvShow(let show): return show.matchPercentage
        }
    }
    
    private func getYear() -> String {
        switch item {
        case .movie(let movie): return String(movie.year)
        case .tvShow(let show): return String(show.year)
        }
    }
    
    private func getRating() -> String {
        switch item {
        case .movie(let movie): return movie.rating
        case .tvShow(let show): return show.rating
        }
    }
    
    private func getDuration() -> String {
        switch item {
        case .movie(let movie): return movie.duration
        case .tvShow(let show): return "\(show.seasons) Seasons"
        }
    }
}

// MARK: - Action Button
struct ActionButton: View {
    let icon: String
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.system(size: 24))
                Text(title)
                    .font(.system(size: 11))
            }
            .foregroundColor(.white)
            .frame(width: 80)
        }
    }
}

// MARK: - Episode Row
struct EpisodeRow: View {
    let episode: Episode
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 12) {
                // Thumbnail
                ZStack {
                    RemoteImage(url: episode.thumbnail)
                        .frame(width: 130, height: 75)
                        .clipShape(RoundedRectangle(cornerRadius: 6))
                    
                    Image(systemName: "play.circle.fill")
                        .font(.system(size: 32))
                        .foregroundColor(.white.opacity(0.9))
                        .shadow(color: .black.opacity(0.5), radius: 3, x: 0, y: 1)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(episode.number). \(episode.title)")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Text(episode.duration)
                        .font(.system(size: 12))
                        .foregroundColor(StreamflixTheme.textMuted)
                }
                
                Spacer()
                
                Button(action: {}) {
                    Image(systemName: "arrow.down.to.line")
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                }
            }
            
            Text(episode.description)
                .font(.system(size: 13))
                .foregroundColor(StreamflixTheme.textSecondary)
                .lineLimit(2)
        }
        .padding(.vertical, 10)
    }
}

#Preview {
    ContentDetailView(item: .movie(SampleData.movies[0]))
        .environmentObject(AppState())
}
