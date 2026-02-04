import SwiftUI

struct ComingSoonView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedItem: ContentItem?
    @State private var notifyList: Set<UUID> = []
    
    let upcomingContent: [(movie: Movie, releaseDate: String, month: String, day: String)] = [
        (SampleData.movies[7], "Coming March 15", "MAR", "15"),
        (SampleData.movies[0], "Coming March 22", "MAR", "22"),
        (SampleData.movies[1], "Coming April 5", "APR", "5"),
        (SampleData.movies[2], "Coming April 12", "APR", "12"),
        (SampleData.movies[3], "Coming April 20", "APR", "20"),
        (SampleData.movies[4], "Coming May 1", "MAY", "1")
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        // Header
                        HStack {
                            Text("Coming Soon")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            HStack(spacing: 16) {
                                Button(action: {}) {
                                    Image(systemName: "bell")
                                        .font(.system(size: 22))
                                        .foregroundColor(.white)
                                }
                                
                                Button(action: {}) {
                                    Image(systemName: "info.circle")
                                        .font(.system(size: 22))
                                        .foregroundColor(.white)
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.top, 60)
                        .padding(.bottom, 24)
                        
                        // Content list
                        LazyVStack(spacing: 28) {
                            ForEach(Array(upcomingContent.enumerated()), id: \.element.movie.id) { index, item in
                                ComingSoonCard(
                                    movie: item.movie,
                                    releaseDate: item.releaseDate,
                                    month: item.month,
                                    day: item.day,
                                    isNotified: notifyList.contains(item.movie.id),
                                    onNotifyToggle: {
                                        toggleNotify(item.movie.id)
                                    },
                                    onTap: {
                                        selectedItem = .movie(item.movie)
                                    }
                                )
                            }
                        }
                        .padding(.horizontal, 16)
                        .padding(.bottom, 100)
                    }
                }
            }
            .navigationBarHidden(true)
            .sheet(item: $selectedItem) { item in
                ContentDetailView(item: item)
                    .environmentObject(appState)
            }
        }
    }
    
    private func toggleNotify(_ id: UUID) {
        if notifyList.contains(id) {
            notifyList.remove(id)
        } else {
            notifyList.insert(id)
        }
    }
}

struct ComingSoonCard: View {
    let movie: Movie
    let releaseDate: String
    let month: String
    let day: String
    let isNotified: Bool
    let onNotifyToggle: () -> Void
    let onTap: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            // Preview image
            ZStack(alignment: .center) {
                RemoteImage(url: movie.backdropImage)
                    .frame(height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                
                // Play button overlay
                Button(action: onTap) {
                    ZStack {
                        Circle()
                            .fill(Color.black.opacity(0.5))
                            .frame(width: 60, height: 60)
                        
                        Image(systemName: "play.fill")
                            .font(.system(size: 24))
                            .foregroundColor(.white)
                    }
                }
                
                // Mute button
                VStack {
                    HStack {
                        Spacer()
                        Button(action: {}) {
                            Image(systemName: "speaker.wave.2.fill")
                                .font(.system(size: 14))
                                .foregroundColor(.white)
                                .frame(width: 36, height: 36)
                                .background(StreamflixTheme.surfaceBackground.opacity(0.8))
                                .clipShape(Circle())
                        }
                    }
                    Spacer()
                }
                .padding(12)
            }
            
            // Info section
            HStack(alignment: .top, spacing: 16) {
                // Date
                VStack(spacing: 0) {
                    Text(month)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(StreamflixTheme.textMuted)
                    Text(day)
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.white)
                }
                .frame(width: 50)
                
                // Details
                VStack(alignment: .leading, spacing: 10) {
                    // Title and actions row
                    HStack(alignment: .top) {
                        Text(movie.title)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        // Actions
                        HStack(spacing: 20) {
                            Button(action: onNotifyToggle) {
                                VStack(spacing: 4) {
                                    Image(systemName: isNotified ? "bell.fill" : "bell")
                                        .font(.system(size: 22))
                                        .foregroundColor(isNotified ? StreamflixTheme.primary : .white)
                                    Text("Remind Me")
                                        .font(.system(size: 9))
                                        .foregroundColor(StreamflixTheme.textSecondary)
                                }
                            }
                            
                            Button(action: onTap) {
                                VStack(spacing: 4) {
                                    Image(systemName: "info.circle")
                                        .font(.system(size: 22))
                                        .foregroundColor(.white)
                                    Text("Info")
                                        .font(.system(size: 9))
                                        .foregroundColor(StreamflixTheme.textSecondary)
                                }
                            }
                        }
                    }
                    
                    Text(releaseDate)
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(StreamflixTheme.primary)
                    
                    Text(movie.description)
                        .font(.system(size: 13))
                        .foregroundColor(StreamflixTheme.textSecondary)
                        .lineLimit(3)
                        .lineSpacing(2)
                    
                    // Genres
                    HStack(spacing: 8) {
                        ForEach(movie.genres.prefix(3), id: \.self) { genre in
                            Text(genre)
                                .font(.system(size: 11, weight: .medium))
                                .foregroundColor(.white)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(StreamflixTheme.surfaceBackground)
                                .cornerRadius(4)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    ComingSoonView()
        .environmentObject(AppState())
}
