import SwiftUI

struct GenreItem: Identifiable {
    let id = UUID()
    let name: String
    let icon: String
    let colors: [Color]
}

struct SearchView: View {
    @EnvironmentObject var appState: AppState
    @State private var searchText = ""
    @State private var selectedItem: ContentItem?
    @FocusState private var isSearchFocused: Bool
    
    let topSearches = Array(SampleData.movies.prefix(8))
    let genres: [GenreItem] = [
        GenreItem(name: "Action", icon: "flame.fill", colors: [Color.red, Color.orange]),
        GenreItem(name: "Comedy", icon: "face.smiling.fill", colors: [Color.yellow, Color.orange]),
        GenreItem(name: "Drama", icon: "theatermasks.fill", colors: [Color.purple, Color.blue]),
        GenreItem(name: "Horror", icon: "moon.stars.fill", colors: [Color.black, Color.red]),
        GenreItem(name: "Sci-Fi", icon: "sparkles", colors: [Color.blue, Color.cyan]),
        GenreItem(name: "Romance", icon: "heart.fill", colors: [Color.pink, Color.red]),
        GenreItem(name: "Thriller", icon: "bolt.fill", colors: [Color.gray, Color.black]),
        GenreItem(name: "Animation", icon: "paintpalette.fill", colors: [Color.green, Color.blue])
    ]
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header
                    VStack(spacing: 16) {
                        HStack {
                            Text("Search")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)
                            Spacer()
                        }
                        
                        // Search bar
                        SearchBar(text: $searchText, placeholder: "Search movies, shows, genres...") {
                            appState.search(query: searchText)
                        }
                        .focused($isSearchFocused)
                        .onChange(of: searchText) { _, newValue in
                            appState.search(query: newValue)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 60)
                    .padding(.bottom, 16)
                    
                    if searchText.isEmpty {
                        // Default content
                        ScrollView(showsIndicators: false) {
                            VStack(alignment: .leading, spacing: 28) {
                                // Genre cards
                                genreSection
                                
                                // Top searches
                                topSearchesSection
                            }
                            .padding(.bottom, 100)
                        }
                    } else if appState.searchResults.isEmpty {
                        // No results
                        Spacer()
                        EmptyStateView(
                            icon: "magnifyingglass",
                            title: "No Results Found",
                            message: "We couldn't find anything matching '\(searchText)'. Try different keywords."
                        )
                        Spacer()
                    } else {
                        // Search results
                        ScrollView(showsIndicators: false) {
                            LazyVStack(spacing: 12) {
                                ForEach(appState.searchResults) { item in
                                    SearchResultRow(item: item)
                                        .onTapGesture {
                                            selectedItem = item
                                        }
                                }
                            }
                            .padding(16)
                            .padding(.bottom, 100)
                        }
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
    
    // MARK: - Genre Section
    private var genreSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Browse by Genre")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
                .padding(.horizontal, 16)
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                ForEach(genres) { genre in
                    GenreCard(
                        genre: genre.name,
                        icon: genre.icon,
                        colors: genre.colors
                    )
                }
            }
            .padding(.horizontal, 16)
        }
    }
    
    // MARK: - Top Searches Section
    private var topSearchesSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Top Searches")
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
                .padding(.horizontal, 16)
            
            LazyVStack(spacing: 10) {
                ForEach(topSearches) { movie in
                    TopSearchRow(movie: movie)
                        .onTapGesture {
                            selectedItem = .movie(movie)
                        }
                }
            }
            .padding(.horizontal, 16)
        }
    }
}

struct GenreCard: View {
    let genre: String
    let icon: String
    let colors: [Color]
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            RoundedRectangle(cornerRadius: 10)
                .fill(
                    LinearGradient(
                        colors: colors,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 90)
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Image(systemName: icon)
                        .font(.system(size: 20))
                    Text(genre)
                        .font(.system(size: 16, weight: .bold))
                }
                .foregroundColor(.white)
                .padding(14)
                
                Spacer()
            }
        }
        .shadow(color: colors[0].opacity(0.3), radius: 5, x: 0, y: 3)
    }
}

struct TopSearchRow: View {
    let movie: Movie
    
    var body: some View {
        HStack(spacing: 14) {
            // Thumbnail
            RemoteImage(url: movie.posterImage)
                .frame(width: 130, height: 75)
                .clipShape(RoundedRectangle(cornerRadius: 6))
            
            Text(movie.title)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(.white)
                .lineLimit(2)
            
            Spacer()
            
            ZStack {
                Circle()
                    .stroke(StreamflixTheme.textMuted, lineWidth: 2)
                    .frame(width: 36, height: 36)
                
                Image(systemName: "play.fill")
                    .font(.system(size: 12))
                    .foregroundColor(.white)
            }
        }
        .padding(10)
        .background(StreamflixTheme.cardBackground)
        .cornerRadius(10)
    }
}

struct SearchResultRow: View {
    let item: ContentItem
    
    var body: some View {
        HStack(spacing: 14) {
            // Poster
            RemoteImage(url: item.posterImage)
                .frame(width: 90, height: 130)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading, spacing: 8) {
                Text(item.title)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(.white)
                    .lineLimit(2)
                
                // Type badge
                HStack(spacing: 8) {
                    Text(getType())
                        .font(.system(size: 11, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(StreamflixTheme.primary)
                        .cornerRadius(4)
                    
                    Text(getYear())
                        .font(.system(size: 12))
                        .foregroundColor(StreamflixTheme.textMuted)
                }
                
                // Match percentage
                Text("\(getMatchPercentage())% Match")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundColor(StreamflixTheme.success)
                
                Text(getGenres())
                    .font(.system(size: 12))
                    .foregroundColor(StreamflixTheme.textSecondary)
                    .lineLimit(1)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(StreamflixTheme.textMuted)
        }
        .padding(12)
        .background(StreamflixTheme.cardBackground)
        .cornerRadius(12)
    }
    
    private func getType() -> String {
        switch item {
        case .movie: return "Movie"
        case .tvShow: return "TV Show"
        }
    }
    
    private func getYear() -> String {
        switch item {
        case .movie(let movie): return String(movie.year)
        case .tvShow(let show): return String(show.year)
        }
    }
    
    private func getMatchPercentage() -> Int {
        switch item {
        case .movie(let movie): return movie.matchPercentage
        case .tvShow(let show): return show.matchPercentage
        }
    }
    
    private func getGenres() -> String {
        switch item {
        case .movie(let movie): return movie.genres.joined(separator: " • ")
        case .tvShow(let show): return show.genres.joined(separator: " • ")
        }
    }
}

#Preview {
    SearchView()
        .environmentObject(AppState())
}
