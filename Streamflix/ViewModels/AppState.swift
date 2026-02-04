import SwiftUI
import Combine

// MARK: - UserDefaults Keys
private enum UserDefaultsKeys {
    static let registeredUsers = "registeredUsers"
    static let isLoggedIn = "isLoggedIn"
    static let currentUserEmail = "currentUserEmail"
    static let rememberMe = "rememberMe"
    static let savedEmail = "savedEmail"
    static let savedPassword = "savedPassword"
    static let hasCompletedOnboarding = "hasCompletedOnboarding"
}

// MARK: - Registered User (for storage)
struct RegisteredUser: Codable, Equatable {
    let name: String
    let email: String
    let password: String
}

// MARK: - App State
class AppState: ObservableObject {
    @Published var isLoggedIn: Bool = false
    @Published var hasCompletedOnboarding: Bool = false
    @Published var currentUser: User?
    @Published var selectedProfile: Profile?
    @Published var showProfileSelector: Bool = false
    
    // Auth state
    @Published var authError: String?
    @Published var registeredUsers: [RegisteredUser] = []
    
    // Navigation
    @Published var selectedTab: Tab = .home
    
    // Content
    @Published var myList: [ContentItem] = []
    @Published var downloads: [Movie] = []
    @Published var continueWatching: [ContentItem] = []
    @Published var searchResults: [ContentItem] = []
    
    // Notifications
    @Published var notifications: [AppNotification] = SampleData.notifications
    @Published var unreadNotificationCount: Int = 2
    
    enum Tab: Int, CaseIterable {
        case home = 0
        case search
        case comingSoon
        case downloads
        case more
        
        var title: String {
            switch self {
            case .home: return "Home"
            case .search: return "Search"
            case .comingSoon: return "Coming Soon"
            case .downloads: return "Downloads"
            case .more: return "More"
            }
        }
        
        var icon: String {
            switch self {
            case .home: return "house.fill"
            case .search: return "magnifyingglass"
            case .comingSoon: return "play.rectangle.on.rectangle"
            case .downloads: return "arrow.down.circle"
            case .more: return "line.3.horizontal"
            }
        }
    }
    
    init() {
        loadPersistedState()
        
        // Initialize with sample data
        continueWatching = [
            .movie(SampleData.movies[0]),
            .tvShow(SampleData.tvShows[0]),
            .movie(SampleData.movies[1]),
            .tvShow(SampleData.tvShows[1])
        ]
    }
    
    // MARK: - Persistence
    private func loadPersistedState() {
        let defaults = UserDefaults.standard
        
        // Load registered users
        if let data = defaults.data(forKey: UserDefaultsKeys.registeredUsers),
           let users = try? JSONDecoder().decode([RegisteredUser].self, from: data) {
            registeredUsers = users
        }
        
        // Load onboarding state
        hasCompletedOnboarding = defaults.bool(forKey: UserDefaultsKeys.hasCompletedOnboarding)
        
        // Check if user was logged in (auto-login)
        if defaults.bool(forKey: UserDefaultsKeys.isLoggedIn),
           let email = defaults.string(forKey: UserDefaultsKeys.currentUserEmail),
           let user = registeredUsers.first(where: { $0.email == email }) {
            // Auto-login the user
            currentUser = User(name: user.name, email: user.email, profiles: SampleData.profiles)
            isLoggedIn = true
            showProfileSelector = true
        }
    }
    
    private func saveRegisteredUsers() {
        if let data = try? JSONEncoder().encode(registeredUsers) {
            UserDefaults.standard.set(data, forKey: UserDefaultsKeys.registeredUsers)
        }
    }
    
    // MARK: - Saved Credentials (Remember Me)
    func getSavedCredentials() -> (email: String, password: String)? {
        let defaults = UserDefaults.standard
        if defaults.bool(forKey: UserDefaultsKeys.rememberMe),
           let email = defaults.string(forKey: UserDefaultsKeys.savedEmail),
           let password = defaults.string(forKey: UserDefaultsKeys.savedPassword) {
            return (email, password)
        }
        return nil
    }
    
    func saveCredentials(email: String, password: String, rememberMe: Bool) {
        let defaults = UserDefaults.standard
        defaults.set(rememberMe, forKey: UserDefaultsKeys.rememberMe)
        if rememberMe {
            defaults.set(email, forKey: UserDefaultsKeys.savedEmail)
            defaults.set(password, forKey: UserDefaultsKeys.savedPassword)
        } else {
            defaults.removeObject(forKey: UserDefaultsKeys.savedEmail)
            defaults.removeObject(forKey: UserDefaultsKeys.savedPassword)
        }
    }
    
    func clearSavedCredentials() {
        let defaults = UserDefaults.standard
        defaults.removeObject(forKey: UserDefaultsKeys.rememberMe)
        defaults.removeObject(forKey: UserDefaultsKeys.savedEmail)
        defaults.removeObject(forKey: UserDefaultsKeys.savedPassword)
    }
    
    // MARK: - Authentication
    func signUp(name: String, email: String, password: String) -> Bool {
        authError = nil
        
        // Check if user already exists
        if registeredUsers.contains(where: { $0.email.lowercased() == email.lowercased() }) {
            authError = "An account with this email already exists"
            return false
        }
        
        // Register new user
        let newUser = RegisteredUser(name: name, email: email, password: password)
        registeredUsers.append(newUser)
        saveRegisteredUsers()
        
        // Auto-login after signup
        currentUser = User(name: name, email: email, profiles: SampleData.profiles)
        isLoggedIn = true
        showProfileSelector = true
        
        // Save login state
        let defaults = UserDefaults.standard
        defaults.set(true, forKey: UserDefaultsKeys.isLoggedIn)
        defaults.set(email, forKey: UserDefaultsKeys.currentUserEmail)
        
        // Save credentials with remember me enabled by default for new signups
        saveCredentials(email: email, password: password, rememberMe: true)
        
        return true
    }
    
    func login(email: String, password: String, rememberMe: Bool = true) -> Bool {
        authError = nil
        
        // Find user with matching credentials
        guard let user = registeredUsers.first(where: { 
            $0.email.lowercased() == email.lowercased() && $0.password == password 
        }) else {
            authError = "Invalid email or password. Please sign up first if you don't have an account."
            return false
        }
        
        // Login successful
        currentUser = User(name: user.name, email: user.email, profiles: SampleData.profiles)
        isLoggedIn = true
        showProfileSelector = true
        
        // Save login state for auto-login
        let defaults = UserDefaults.standard
        defaults.set(true, forKey: UserDefaultsKeys.isLoggedIn)
        defaults.set(email, forKey: UserDefaultsKeys.currentUserEmail)
        
        // Save credentials if remember me is enabled
        saveCredentials(email: email, password: password, rememberMe: rememberMe)
        
        return true
    }
    
    func logout() {
        currentUser = nil
        selectedProfile = nil
        isLoggedIn = false
        showProfileSelector = false
        authError = nil
        
        // Clear login state (but keep saved credentials for next login)
        let defaults = UserDefaults.standard
        defaults.set(false, forKey: UserDefaultsKeys.isLoggedIn)
        defaults.removeObject(forKey: UserDefaultsKeys.currentUserEmail)
    }
    
    func completeOnboarding() {
        hasCompletedOnboarding = true
        UserDefaults.standard.set(true, forKey: UserDefaultsKeys.hasCompletedOnboarding)
    }
    
    func selectProfile(_ profile: Profile) {
        selectedProfile = profile
        showProfileSelector = false
    }
    
    // MARK: - My List
    func toggleMyList(_ item: ContentItem) {
        if let index = myList.firstIndex(where: { $0.id == item.id }) {
            myList.remove(at: index)
        } else {
            myList.append(item)
        }
    }
    
    func isInMyList(_ item: ContentItem) -> Bool {
        myList.contains(where: { $0.id == item.id })
    }
    
    // MARK: - Search
    func search(query: String) {
        guard !query.isEmpty else {
            searchResults = []
            return
        }
        
        let lowercasedQuery = query.lowercased()
        let movieResults = SampleData.movies.filter { $0.title.lowercased().contains(lowercasedQuery) }
        let showResults = SampleData.tvShows.filter { $0.title.lowercased().contains(lowercasedQuery) }
        
        searchResults = movieResults.map { .movie($0) } + showResults.map { .tvShow($0) }
    }
    
    // MARK: - Downloads
    func downloadMovie(_ movie: Movie) {
        var downloadingMovie = movie
        downloadingMovie.downloadProgress = 0.0
        downloads.append(downloadingMovie)
        
        // Simulate download progress
        simulateDownload(for: movie.id)
    }
    
    private func simulateDownload(for movieId: UUID) {
        Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] timer in
            guard let self = self,
                  let index = self.downloads.firstIndex(where: { $0.id == movieId }) else {
                timer.invalidate()
                return
            }
            
            let currentProgress = self.downloads[index].downloadProgress ?? 0
            if currentProgress >= 1.0 {
                self.downloads[index].downloadProgress = 1.0
                timer.invalidate()
            } else {
                self.downloads[index].downloadProgress = currentProgress + 0.1
            }
        }
    }
    
    func removeDownload(_ movie: Movie) {
        downloads.removeAll { $0.id == movie.id }
    }
    
    // MARK: - Notifications
    func markNotificationAsRead(_ notification: AppNotification) {
        if let index = notifications.firstIndex(where: { $0.id == notification.id }) {
            notifications[index].isRead = true
            updateUnreadCount()
        }
    }
    
    func markAllNotificationsAsRead() {
        for index in notifications.indices {
            notifications[index].isRead = true
        }
        updateUnreadCount()
    }
    
    private func updateUnreadCount() {
        unreadNotificationCount = notifications.filter { !$0.isRead }.count
    }
}
