import Foundation

// MARK: - User Model
struct User: Identifiable, Codable {
    let id: UUID
    var name: String
    var email: String
    var avatarName: String
    var profiles: [Profile]
    
    init(id: UUID = UUID(), name: String, email: String, avatarName: String = "person.circle.fill", profiles: [Profile] = []) {
        self.id = id
        self.name = name
        self.email = email
        self.avatarName = avatarName
        self.profiles = profiles
    }
}

struct Profile: Identifiable, Codable, Hashable {
    let id: UUID
    var name: String
    var avatarColor: String
    var isKids: Bool
    
    init(id: UUID = UUID(), name: String, avatarColor: String = "red", isKids: Bool = false) {
        self.id = id
        self.name = name
        self.avatarColor = avatarColor
        self.isKids = isKids
    }
}

// MARK: - Content Models
struct Movie: Identifiable, Hashable {
    let id: UUID
    let title: String
    let posterImage: String
    let backdropImage: String
    let year: Int
    let rating: String
    let duration: String
    let genres: [String]
    let description: String
    let cast: [String]
    let director: String
    let matchPercentage: Int
    var isInMyList: Bool
    var downloadProgress: Double?
    
    init(id: UUID = UUID(), title: String, posterImage: String, backdropImage: String = "", year: Int, rating: String, duration: String, genres: [String], description: String, cast: [String] = [], director: String = "", matchPercentage: Int = 95, isInMyList: Bool = false, downloadProgress: Double? = nil) {
        self.id = id
        self.title = title
        self.posterImage = posterImage
        self.backdropImage = backdropImage.isEmpty ? posterImage : backdropImage
        self.year = year
        self.rating = rating
        self.duration = duration
        self.genres = genres
        self.description = description
        self.cast = cast
        self.director = director
        self.matchPercentage = matchPercentage
        self.isInMyList = isInMyList
        self.downloadProgress = downloadProgress
    }
}

struct TVShow: Identifiable, Hashable {
    let id: UUID
    let title: String
    let posterImage: String
    let backdropImage: String
    let year: Int
    let rating: String
    let seasons: Int
    let genres: [String]
    let description: String
    let episodes: [Episode]
    let matchPercentage: Int
    var isInMyList: Bool
    
    init(id: UUID = UUID(), title: String, posterImage: String, backdropImage: String = "", year: Int, rating: String, seasons: Int, genres: [String], description: String, episodes: [Episode] = [], matchPercentage: Int = 92, isInMyList: Bool = false) {
        self.id = id
        self.title = title
        self.posterImage = posterImage
        self.backdropImage = backdropImage.isEmpty ? posterImage : backdropImage
        self.year = year
        self.rating = rating
        self.seasons = seasons
        self.genres = genres
        self.description = description
        self.episodes = episodes
        self.matchPercentage = matchPercentage
        self.isInMyList = isInMyList
    }
}

struct Episode: Identifiable, Hashable {
    let id: UUID
    let number: Int
    let title: String
    let duration: String
    let thumbnail: String
    let description: String
    
    init(id: UUID = UUID(), number: Int, title: String, duration: String, thumbnail: String, description: String) {
        self.id = id
        self.number = number
        self.title = title
        self.duration = duration
        self.thumbnail = thumbnail
        self.description = description
    }
}

// MARK: - Content Category
struct ContentCategory: Identifiable {
    let id: UUID
    let title: String
    let items: [ContentItem]
    
    init(id: UUID = UUID(), title: String, items: [ContentItem]) {
        self.id = id
        self.title = title
        self.items = items
    }
}

enum ContentItem: Identifiable, Hashable {
    case movie(Movie)
    case tvShow(TVShow)
    
    var id: UUID {
        switch self {
        case .movie(let movie): return movie.id
        case .tvShow(let show): return show.id
        }
    }
    
    var title: String {
        switch self {
        case .movie(let movie): return movie.title
        case .tvShow(let show): return show.title
        }
    }
    
    var posterImage: String {
        switch self {
        case .movie(let movie): return movie.posterImage
        case .tvShow(let show): return show.posterImage
        }
    }
    
    var backdropImage: String {
        switch self {
        case .movie(let movie): return movie.backdropImage
        case .tvShow(let show): return show.backdropImage
        }
    }
}

// MARK: - Notification Model
struct AppNotification: Identifiable {
    let id: UUID
    let title: String
    let message: String
    let image: String
    let date: Date
    var isRead: Bool
    
    init(id: UUID = UUID(), title: String, message: String, image: String, date: Date = Date(), isRead: Bool = false) {
        self.id = id
        self.title = title
        self.message = message
        self.image = image
        self.date = date
        self.isRead = isRead
    }
}
