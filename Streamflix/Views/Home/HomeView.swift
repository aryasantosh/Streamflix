import SwiftUI

struct HomeView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedCategory = "All"
    @State private var showNotifications = false
    @State private var showAIAssistant = false
    @State private var selectedItem: ContentItem?
    @State private var scrollOffset: CGFloat = 0
    
    let categories = ["All", "TV Shows", "Movies", "My List"]
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        // Spacer for nav bar
                        Color.clear.frame(height: 140)
                        
                        // Featured content (different for each category)
                        if selectedCategory != "My List" {
                            FeaturedCard(item: featuredItem)
                                .environmentObject(appState)
                        }
                        
                        // Continue Watching Section (only for All)
                        if selectedCategory == "All" && !appState.continueWatching.isEmpty {
                            ContinueWatchingSection(items: appState.continueWatching) { item in
                                selectedItem = item
                            }
                            .padding(.top, 20)
                        }
                        
                        // My List empty state
                        if selectedCategory == "My List" && appState.myList.isEmpty {
                            VStack(spacing: 20) {
                                Spacer().frame(height: 100)
                                Image(systemName: "plus.square.on.square")
                                    .font(.system(size: 60))
                                    .foregroundColor(StreamflixTheme.textMuted)
                                Text("Your list is empty")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(.white)
                                Text("Add movies and TV shows to your list to watch them later")
                                    .font(.system(size: 14))
                                    .foregroundColor(StreamflixTheme.textSecondary)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 40)
                                Spacer().frame(height: 100)
                            }
                        }
                        
                        // Content rows
                        LazyVStack(spacing: 28) {
                            ForEach(Array(filteredCategories.enumerated()), id: \.element.id) { index, category in
                                if !category.items.isEmpty {
                                    ContentRow(
                                        category: category,
                                        isTopTen: category.title.contains("Top 10")
                                    ) { item in
                                        selectedItem = item
                                    }
                                }
                            }
                        }
                        .padding(.vertical, 24)
                        .padding(.bottom, 80)
                    }
                }
                .ignoresSafeArea(edges: .top)
                
                // Top navigation overlay
                VStack {
                    HomeNavBar(
                        selectedCategory: $selectedCategory,
                        categories: categories,
                        showNotifications: $showNotifications,
                        showAIAssistant: $showAIAssistant,
                        notificationCount: appState.unreadNotificationCount
                    )
                    Spacer()
                }
                .ignoresSafeArea(edges: .top)
            }
            .navigationBarHidden(true)
            .sheet(isPresented: $showNotifications) {
                NotificationsView()
            }
            .sheet(isPresented: $showAIAssistant) {
                StreamflixChatView()
            }
            .sheet(item: $selectedItem) { item in
                ContentDetailView(item: item)
                    .environmentObject(appState)
            }
        }
    }
    
    // Featured item based on selected category
    private var featuredItem: ContentItem {
        switch selectedCategory {
        case "TV Shows":
            return .tvShow(SampleData.tvShows[0]) // Friends
        case "Movies":
            return .movie(SampleData.movies[0]) // The Dark Knight
        default:
            return SampleData.featuredContent
        }
    }
    
    private var filteredCategories: [ContentCategory] {
        switch selectedCategory {
        case "TV Shows":
            // Show only TV show specific categories
            return [
                ContentCategory(title: "Popular TV Shows", items: SampleData.tvShows.map { .tvShow($0) }),
                ContentCategory(title: "Top 10 TV Shows", items: SampleData.tvShows.prefix(4).map { .tvShow($0) }),
                ContentCategory(title: "Binge-Worthy Series", items: SampleData.tvShows.shuffled().prefix(6).map { .tvShow($0) }),
                ContentCategory(title: "Drama Series", items: SampleData.tvShows.filter { $0.genres.contains("Drama") }.map { .tvShow($0) })
            ]
        case "Movies":
            // Show only movie specific categories
            return [
                ContentCategory(title: "Popular Movies", items: SampleData.movies.map { .movie($0) }),
                ContentCategory(title: "Top 10 Movies", items: SampleData.movies.prefix(4).map { .movie($0) }),
                ContentCategory(title: "Action Blockbusters", items: SampleData.movies.filter { $0.genres.contains("Action") }.map { .movie($0) }),
                ContentCategory(title: "Sci-Fi Adventures", items: SampleData.movies.filter { $0.genres.contains("Sci-Fi") }.map { .movie($0) }),
                ContentCategory(title: "Award Winners", items: SampleData.movies.filter { $0.matchPercentage > 93 }.map { .movie($0) })
            ]
        case "My List":
            if appState.myList.isEmpty {
                return []
            }
            return [ContentCategory(title: "My List", items: appState.myList)]
        default:
            // All - show mixed content
            return SampleData.homeCategories
        }
    }
}

// MARK: - Continue Watching Section
struct ContinueWatchingSection: View {
    let items: [ContentItem]
    var onItemTap: ((ContentItem) -> Void)?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Continue Watching")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white)
                
                Spacer()
                
                Button(action: {}) {
                    Image(systemName: "chevron.right")
                        .foregroundColor(StreamflixTheme.textMuted)
                }
            }
            .padding(.horizontal, 16)
            
            ScrollView(.horizontal, showsIndicators: false) {
                LazyHStack(spacing: 12) {
                    ForEach(items) { item in
                        Button(action: { onItemTap?(item) }) {
                            LargePosterCard(item: item, progress: Double.random(in: 0.2...0.8))
                        }
                    }
                }
                .padding(.horizontal, 16)
            }
        }
    }
}

// MARK: - Home Navigation Bar
struct HomeNavBar: View {
    @Binding var selectedCategory: String
    let categories: [String]
    @Binding var showNotifications: Bool
    @Binding var showAIAssistant: Bool
    var notificationCount: Int
    
    var body: some View {
        VStack(spacing: 0) {
            // Gradient background
            LinearGradient(
                colors: [
                    StreamflixTheme.background,
                    StreamflixTheme.background.opacity(0.9),
                    StreamflixTheme.background.opacity(0.7),
                    Color.clear
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 150)
            .overlay(
                VStack(spacing: 16) {
                    // Top row
                    HStack {
                        // Logo
                        HStack(spacing: 8) {
                            Image(systemName: "play.fill")
                                .font(.system(size: 28))
                                .foregroundColor(StreamflixTheme.primary)
                            
                            Text("STREAMFLIX")
                                .font(.system(size: 20, weight: .black))
                                .foregroundColor(.white)
                                .tracking(1)
                        }
                        
                        Spacer()
                        
                        // Actions
                        HStack(spacing: 18) {
                            // AI Assistant button
                            Button(action: { showAIAssistant = true }) {
                                ZStack {
                                    Circle()
                                        .fill(
                                            LinearGradient(
                                                colors: [Color.purple, Color.blue],
                                                startPoint: .topLeading,
                                                endPoint: .bottomTrailing
                                            )
                                        )
                                        .frame(width: 32, height: 32)
                                    
                                    Image(systemName: "sparkles")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(.white)
                                }
                            }
                            
                            Button(action: { showNotifications = true }) {
                                ZStack(alignment: .topTrailing) {
                                    Image(systemName: "bell")
                                        .font(.system(size: 22))
                                        .foregroundColor(.white)
                                    
                                    if notificationCount > 0 {
                                        Circle()
                                            .fill(StreamflixTheme.primary)
                                            .frame(width: 18, height: 18)
                                            .overlay(
                                                Text("\(notificationCount)")
                                                    .font(.system(size: 10, weight: .bold))
                                                    .foregroundColor(.white)
                                            )
                                            .offset(x: 8, y: -8)
                                    }
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 55)
                    
                    // Category tabs
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(categories, id: \.self) { category in
                                CategoryPill(
                                    title: category,
                                    isSelected: selectedCategory == category
                                ) {
                                    withAnimation(.easeInOut(duration: 0.2)) {
                                        selectedCategory = category
                                    }
                                }
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                }
            )
        }
    }
}

struct CategoryPill: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: isSelected ? .semibold : .regular))
                .foregroundColor(.white)
                .padding(.vertical, 8)
                .padding(.horizontal, 18)
                .background(
                    Capsule()
                        .fill(isSelected ? StreamflixTheme.surfaceBackground : Color.clear)
                        .overlay(
                            Capsule()
                                .stroke(
                                    isSelected ? Color.clear : StreamflixTheme.textMuted.opacity(0.5),
                                    lineWidth: 1
                                )
                        )
                )
        }
    }
}

// MARK: - AI Assistant View
struct AIAssistantView: View {
    @Environment(\.dismiss) var dismiss
    @State private var messageText = ""
    @State private var messages: [AIMessage] = [
        AIMessage(isUser: false, text: "Hi! I'm your Streamflix AI assistant. I can help you find movies, get recommendations, or answer questions about shows. What would you like to watch today?")
    ]
    @FocusState private var isInputFocused: Bool
    
    var body: some View {
        NavigationStack {
            ZStack {
                StreamflixTheme.background
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Messages
                    ScrollViewReader { proxy in
                        ScrollView {
                            LazyVStack(spacing: 16) {
                                ForEach(messages) { message in
                                    AIMessageBubble(message: message)
                                        .id(message.id)
                                }
                            }
                            .padding(16)
                        }
                        .onChange(of: messages.count) { _, _ in
                            if let lastMessage = messages.last {
                                withAnimation {
                                    proxy.scrollTo(lastMessage.id, anchor: .bottom)
                                }
                            }
                        }
                    }
                    
                    // Input area
                    HStack(spacing: 12) {
                        TextField("Ask me anything...", text: $messageText)
                            .padding(14)
                            .background(StreamflixTheme.surfaceBackground)
                            .cornerRadius(25)
                            .foregroundColor(.white)
                            .focused($isInputFocused)
                        
                        Button(action: sendMessage) {
                            Image(systemName: "arrow.up.circle.fill")
                                .font(.system(size: 36))
                                .foregroundStyle(
                                    LinearGradient(
                                        colors: messageText.isEmpty ? [StreamflixTheme.textMuted, StreamflixTheme.textMuted] : [Color.purple, Color.blue],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                        }
                        .disabled(messageText.isEmpty)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(StreamflixTheme.cardBackground)
                }
            }
            .navigationTitle("AI Assistant")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { dismiss() }) {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                    }
                }
            }
            .toolbarBackground(StreamflixTheme.background, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
    }
    
    private func sendMessage() {
        guard !messageText.isEmpty else { return }
        
        let userMessage = AIMessage(isUser: true, text: messageText)
        messages.append(userMessage)
        let query = messageText.lowercased()
        messageText = ""
        
        // Simulate AI response
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            let response = generateResponse(for: query)
            messages.append(AIMessage(isUser: false, text: response))
        }
    }
    
    private func generateResponse(for query: String) -> String {
        if query.contains("action") {
            return "For action movies, I recommend:\n\n🎬 The Dark Knight - A masterpiece with Heath Ledger's iconic Joker\n🎬 John Wick - Non-stop action with Keanu Reeves\n🎬 The Matrix - A sci-fi action classic\n\nWould you like more details about any of these?"
        } else if query.contains("comedy") || query.contains("funny") {
            return "Looking for laughs? Check out:\n\n😂 Friends - The iconic sitcom about six friends in NYC\n😂 Wednesday - Dark comedy with a twist\n\nFriends is perfect for binge-watching!"
        } else if query.contains("recommend") || query.contains("suggest") || query.contains("watch") {
            return "Based on popular choices, I'd recommend:\n\n⭐ Stranger Things - Sci-fi thriller with 97% match\n⭐ Breaking Bad - Critically acclaimed drama\n⭐ Dune - Epic sci-fi adventure\n\nWhat genre are you in the mood for?"
        } else if query.contains("friends") {
            return "Friends is a classic! 📺\n\nIt follows six friends living in Manhattan through their careers, relationships, and hilarious adventures. With 10 seasons, it's perfect for binge-watching.\n\n96% Match for you!"
        } else if query.contains("new") || query.contains("latest") {
            return "Here's what's new on Streamflix:\n\n🆕 The Last of Us - Post-apocalyptic drama\n🆕 Wednesday - Addams Family spinoff\n🆕 Dune - Sci-fi epic\n\nAll highly rated by our viewers!"
        } else {
            return "I can help you find the perfect show or movie! Try asking me:\n\n• \"Recommend something to watch\"\n• \"Show me action movies\"\n• \"What's new on Streamflix?\"\n• \"Tell me about Friends\"\n\nWhat sounds good to you?"
        }
    }
}

struct AIMessage: Identifiable {
    let id = UUID()
    let isUser: Bool
    let text: String
}

struct AIMessageBubble: View {
    let message: AIMessage
    
    var body: some View {
        HStack {
            if message.isUser { Spacer() }
            
            HStack(alignment: .top, spacing: 10) {
                if !message.isUser {
                    // AI Avatar
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [Color.purple, Color.blue],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 32, height: 32)
                        
                        Image(systemName: "sparkles")
                            .font(.system(size: 14))
                            .foregroundColor(.white)
                    }
                }
                
                Text(message.text)
                    .font(.system(size: 15))
                    .foregroundColor(.white)
                    .padding(14)
                    .background(
                        message.isUser ?
                        AnyShapeStyle(LinearGradient(colors: [Color.purple, Color.blue], startPoint: .topLeading, endPoint: .bottomTrailing)) :
                        AnyShapeStyle(StreamflixTheme.surfaceBackground)
                    )
                    .cornerRadius(18)
            }
            
            if !message.isUser { Spacer() }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AppState())
}
