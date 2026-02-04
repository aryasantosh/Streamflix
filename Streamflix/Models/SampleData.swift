import Foundation

struct SampleData {
    
    // MARK: - Sample Movies with Real Poster URLs
    static let movies: [Movie] = [
        Movie(
            title: "The Dark Knight",
            posterImage: "https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/nMKdUUepR0i5zn0y1T4CsSB5chy.jpg",
            year: 2024,
            rating: "PG-13",
            duration: "2h 32m",
            genres: ["Action", "Crime", "Drama"],
            description: "When the menace known as the Joker wreaks havoc and chaos on the people of Gotham, Batman must accept one of the greatest psychological and physical tests of his ability to fight injustice.",
            cast: ["Christian Bale", "Heath Ledger", "Aaron Eckhart"],
            director: "Christopher Nolan",
            matchPercentage: 98
        ),
        Movie(
            title: "Inception",
            posterImage: "https://image.tmdb.org/t/p/w500/ljsZTbVsrQSqZgWeep2B1QiDKuh.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/8ZTVqvKDQ8emSGUEMjsS4yHAwrp.jpg",
            year: 2023,
            rating: "PG-13",
            duration: "2h 28m",
            genres: ["Action", "Sci-Fi", "Thriller"],
            description: "A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O.",
            cast: ["Leonardo DiCaprio", "Joseph Gordon-Levitt", "Elliot Page"],
            director: "Christopher Nolan",
            matchPercentage: 96
        ),
        Movie(
            title: "Interstellar",
            posterImage: "https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/xJHokMbljvjADYdit5fK5VQsXEG.jpg",
            year: 2024,
            rating: "PG-13",
            duration: "2h 49m",
            genres: ["Adventure", "Drama", "Sci-Fi"],
            description: "A team of explorers travel through a wormhole in space in an attempt to ensure humanity's survival.",
            cast: ["Matthew McConaughey", "Anne Hathaway", "Jessica Chastain"],
            director: "Christopher Nolan",
            matchPercentage: 94
        ),
        Movie(
            title: "The Matrix",
            posterImage: "https://image.tmdb.org/t/p/w500/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/fNG7i7RqMErkcqhohV2a6cV1Ehy.jpg",
            year: 2023,
            rating: "R",
            duration: "2h 16m",
            genres: ["Action", "Sci-Fi"],
            description: "A computer hacker learns from mysterious rebels about the true nature of his reality and his role in the war against its controllers.",
            cast: ["Keanu Reeves", "Laurence Fishburne", "Carrie-Anne Moss"],
            director: "The Wachowskis",
            matchPercentage: 92
        ),
        Movie(
            title: "Gladiator",
            posterImage: "https://image.tmdb.org/t/p/w500/ty8TGRuvJLPUmAR1H1nRIsgwvim.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/Ar7QuJdHgSEHQyiGhTEHFB6mDMQ.jpg",
            year: 2024,
            rating: "R",
            duration: "2h 35m",
            genres: ["Action", "Adventure", "Drama"],
            description: "A former Roman General sets out to exact vengeance against the corrupt emperor who murdered his family and sent him into slavery.",
            cast: ["Russell Crowe", "Joaquin Phoenix", "Connie Nielsen"],
            director: "Ridley Scott",
            matchPercentage: 91
        ),
        Movie(
            title: "Avatar",
            posterImage: "https://image.tmdb.org/t/p/w500/kyeqWdyUXW608qlYkRqosgbbJyK.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/o0s4XsEDfDlvit5pDRKjzXR4pp2.jpg",
            year: 2024,
            rating: "PG-13",
            duration: "2h 42m",
            genres: ["Action", "Adventure", "Fantasy"],
            description: "A paraplegic Marine dispatched to the moon Pandora on a unique mission becomes torn between following his orders and protecting the world he feels is his home.",
            cast: ["Sam Worthington", "Zoe Saldana", "Sigourney Weaver"],
            director: "James Cameron",
            matchPercentage: 89
        ),
        Movie(
            title: "The Avengers",
            posterImage: "https://image.tmdb.org/t/p/w500/RYMX2wcKCBAr24UyPD7xwmjaTn.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/9BBTo63ANSmhC4e6r62OJFuK2GL.jpg",
            year: 2023,
            rating: "PG-13",
            duration: "2h 23m",
            genres: ["Action", "Adventure", "Sci-Fi"],
            description: "Earth's mightiest heroes must come together and learn to fight as a team to stop the mischievous Loki and his alien army from enslaving humanity.",
            cast: ["Robert Downey Jr.", "Chris Evans", "Scarlett Johansson"],
            director: "Joss Whedon",
            matchPercentage: 93
        ),
        Movie(
            title: "Dune",
            posterImage: "https://image.tmdb.org/t/p/w500/d5NXSklXo0qyIYkgV94XAgMIckC.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/jYEW5xZkZk2WTrdbMGAPFuBqbDc.jpg",
            year: 2024,
            rating: "PG-13",
            duration: "2h 35m",
            genres: ["Action", "Adventure", "Drama"],
            description: "Feature adaptation of Frank Herbert's science fiction novel about the son of a noble family entrusted with the protection of the most valuable asset in the galaxy.",
            cast: ["Timothée Chalamet", "Rebecca Ferguson", "Zendaya"],
            director: "Denis Villeneuve",
            matchPercentage: 95
        ),
        Movie(
            title: "John Wick",
            posterImage: "https://image.tmdb.org/t/p/w500/fZPSd91yGE9fCcCe6OoQr6E3Bev.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/umC04Cozevu8nn3JTDJ1pc7PVTn.jpg",
            year: 2023,
            rating: "R",
            duration: "1h 41m",
            genres: ["Action", "Thriller"],
            description: "An ex-hit-man comes out of retirement to track down the gangsters that killed his dog and took everything from him.",
            cast: ["Keanu Reeves", "Michael Nyqvist", "Alfie Allen"],
            director: "Chad Stahelski",
            matchPercentage: 90
        ),
        Movie(
            title: "Spider-Man: No Way Home",
            posterImage: "https://image.tmdb.org/t/p/w500/1g0dhYtq4irTY1GPXvft6k4YLjm.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/14QbnygCuTO0vl7CAFmPf1fgZfV.jpg",
            year: 2024,
            rating: "PG-13",
            duration: "2h 28m",
            genres: ["Action", "Adventure", "Fantasy"],
            description: "With Spider-Man's identity now revealed, Peter asks Doctor Strange for help. When a spell goes wrong, dangerous foes from other worlds start to appear.",
            cast: ["Tom Holland", "Zendaya", "Benedict Cumberbatch"],
            director: "Jon Watts",
            matchPercentage: 97
        )
    ]
    
    // MARK: - Sample TV Shows with Real Poster URLs
    static let tvShows: [TVShow] = [
        TVShow(
            title: "Friends",
            posterImage: "https://image.tmdb.org/t/p/w500/f496cm9enuEsZkSPzCwnTESEK5s.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/2koX1xLkpTQM4IZebYvKysFW1Nh.jpg",
            year: 1994,
            rating: "TV-14",
            seasons: 10,
            genres: ["Comedy", "Romance"],
            description: "Follows the personal and professional lives of six twenty to thirty year-old friends living in the Manhattan borough of New York City.",
            episodes: friendsEpisodes,
            matchPercentage: 96
        ),
        TVShow(
            title: "Stranger Things",
            posterImage: "https://image.tmdb.org/t/p/w500/49WJfeN0moxb9IPfGn8AIqMGskD.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/56v2KjBlU4XaOv9rVYEQypROD7P.jpg",
            year: 2024,
            rating: "TV-14",
            seasons: 4,
            genres: ["Drama", "Fantasy", "Horror"],
            description: "When a young boy disappears, his mother, a police chief and his friends must confront terrifying supernatural forces in order to get him back.",
            episodes: generateEpisodes(count: 8),
            matchPercentage: 97
        ),
        TVShow(
            title: "Dark",
            posterImage: "https://image.tmdb.org/t/p/w500/apbrbWs8M9lyOpJYU5WXrpFbk1Z.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/75GFqrnbNKcpBVMJpHzMHLF5P5.jpg",
            year: 2023,
            rating: "TV-MA",
            seasons: 3,
            genres: ["Crime", "Drama", "Mystery"],
            description: "A family saga with a supernatural twist, set in a German town where the disappearance of two young children exposes the relationships among four families.",
            episodes: generateEpisodes(count: 10),
            matchPercentage: 98
        ),
        TVShow(
            title: "Gullak",
            posterImage: "https://image.tmdb.org/t/p/w500/4EYPN5mVIhKLfxGruy7Dy41dTVn.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/4EYPN5mVIhKLfxGruy7Dy41dTVn.jpg",
            year: 2024,
            rating: "TV-PG",
            seasons: 4,
            genres: ["Comedy", "Drama", "Family"],
            description: "A heartwarming story of the Mishra family, capturing the essence of middle-class Indian life with humor and warmth.",
            episodes: generateEpisodes(count: 5),
            matchPercentage: 95
        ),
        TVShow(
            title: "The Witcher",
            posterImage: "https://image.tmdb.org/t/p/w500/7vjaCdMw15FEbXyLQTVa04URsPm.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/jBJWaqoSCiARWtfV0GlqHrcdidd.jpg",
            year: 2023,
            rating: "TV-MA",
            seasons: 3,
            genres: ["Action", "Adventure", "Drama"],
            description: "Geralt of Rivia, a solitary monster hunter, struggles to find his place in a world where people often prove more wicked than beasts.",
            episodes: generateEpisodes(count: 8),
            matchPercentage: 94
        ),
        TVShow(
            title: "Breaking Bad",
            posterImage: "https://image.tmdb.org/t/p/w500/ggFHVNu6YYI5L9pCfOacjizRGt.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/tsRy63Mu5cu8etL1X7ZLyf7UP1M.jpg",
            year: 2023,
            rating: "TV-MA",
            seasons: 5,
            genres: ["Crime", "Drama", "Thriller"],
            description: "A high school chemistry teacher diagnosed with inoperable lung cancer turns to manufacturing and selling methamphetamine.",
            episodes: generateEpisodes(count: 13),
            matchPercentage: 99
        ),
        TVShow(
            title: "Game of Thrones",
            posterImage: "https://image.tmdb.org/t/p/w500/1XS1oqL89opfnbLl8WnZY1O1uJx.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/suopoADq0k8YZr4dQXcU6pToj6s.jpg",
            year: 2024,
            rating: "TV-MA",
            seasons: 8,
            genres: ["Action", "Adventure", "Drama"],
            description: "Nine noble families fight for control over the lands of Westeros, while an ancient enemy returns after being dormant for millennia.",
            episodes: generateEpisodes(count: 10),
            matchPercentage: 93
        ),
        TVShow(
            title: "Wednesday",
            posterImage: "https://image.tmdb.org/t/p/w500/9PFonBhy4cQy7Jz20NpMygczOkv.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/iHSwvRVsRyxpX7FE7GbviaDvgGZ.jpg",
            year: 2024,
            rating: "TV-14",
            seasons: 1,
            genres: ["Comedy", "Crime", "Fantasy"],
            description: "Wednesday Addams is sent to Nevermore Academy, where she attempts to master her psychic powers and solve a mystery.",
            episodes: generateEpisodes(count: 8),
            matchPercentage: 95
        ),
        TVShow(
            title: "The Last of Us",
            posterImage: "https://image.tmdb.org/t/p/w500/uKvVjHNqB5VmOrdxqAt2F7J78ED.jpg",
            backdropImage: "https://image.tmdb.org/t/p/w1280/uDgy6hyPd82kOHh6I95FLtLnj6p.jpg",
            year: 2024,
            rating: "TV-MA",
            seasons: 1,
            genres: ["Action", "Adventure", "Drama"],
            description: "Joel and Ellie, a pair connected through the harshness of the world they live in, must survive in a post-apocalyptic America.",
            episodes: generateEpisodes(count: 9),
            matchPercentage: 98
        )
    ]
    
    // MARK: - Friends Episodes (Season 1)
    private static let friendsEpisodes: [Episode] = [
        Episode(
            number: 1,
            title: "The One Where Monica Gets a Roommate",
            duration: "22m",
            thumbnail: "https://image.tmdb.org/t/p/w300/2koX1xLkpTQM4IZebYvKysFW1Nh.jpg",
            description: "Monica's old friend Rachel moves in after leaving her fiancé at the altar. Ross reveals his feelings for Rachel."
        ),
        Episode(
            number: 2,
            title: "The One with the Sonogram at the End",
            duration: "22m",
            thumbnail: "https://image.tmdb.org/t/p/w300/2koX1xLkpTQM4IZebYvKysFW1Nh.jpg",
            description: "Ross finds out his ex-wife is pregnant. Rachel returns her engagement ring to Barry."
        ),
        Episode(
            number: 3,
            title: "The One with the Thumb",
            duration: "22m",
            thumbnail: "https://image.tmdb.org/t/p/w300/2koX1xLkpTQM4IZebYvKysFW1Nh.jpg",
            description: "Phoebe finds a thumb in her soda and gets compensated. Chandler starts smoking again."
        ),
        Episode(
            number: 4,
            title: "The One with George Stephanopoulos",
            duration: "22m",
            thumbnail: "https://image.tmdb.org/t/p/w300/2koX1xLkpTQM4IZebYvKysFW1Nh.jpg",
            description: "The girls spy on George Stephanopoulos. Ross is depressed on the anniversary of his first time with Carol."
        ),
        Episode(
            number: 5,
            title: "The One with the East German Laundry Detergent",
            duration: "22m",
            thumbnail: "https://image.tmdb.org/t/p/w300/2koX1xLkpTQM4IZebYvKysFW1Nh.jpg",
            description: "Ross helps Rachel do laundry. Joey and Monica pretend to be a couple to help Joey's ex."
        ),
        Episode(
            number: 6,
            title: "The One with the Butt",
            duration: "22m",
            thumbnail: "https://image.tmdb.org/t/p/w300/2koX1xLkpTQM4IZebYvKysFW1Nh.jpg",
            description: "Joey gets a role as Al Pacino's butt double. Chandler dates a woman who's already in a relationship."
        ),
        Episode(
            number: 7,
            title: "The One with the Blackout",
            duration: "22m",
            thumbnail: "https://image.tmdb.org/t/p/w300/2koX1xLkpTQM4IZebYvKysFW1Nh.jpg",
            description: "A citywide blackout occurs. Ross tries to tell Rachel how he feels but a cat attacks him."
        ),
        Episode(
            number: 8,
            title: "The One Where Nana Dies Twice",
            duration: "22m",
            thumbnail: "https://image.tmdb.org/t/p/w300/2koX1xLkpTQM4IZebYvKysFW1Nh.jpg",
            description: "Ross and Monica's grandmother dies. Everyone thinks Chandler is gay."
        ),
        Episode(
            number: 9,
            title: "The One Where Underdog Gets Away",
            duration: "22m",
            thumbnail: "https://image.tmdb.org/t/p/w300/2koX1xLkpTQM4IZebYvKysFW1Nh.jpg",
            description: "The gang gets locked out during Thanksgiving while watching the Underdog balloon escape."
        ),
        Episode(
            number: 10,
            title: "The One with the Monkey",
            duration: "22m",
            thumbnail: "https://image.tmdb.org/t/p/w300/2koX1xLkpTQM4IZebYvKysFW1Nh.jpg",
            description: "Ross gets a monkey named Marcel. The gang makes a pact to not have dates on New Year's Eve."
        )
    ]
    
    // MARK: - Helper Functions
    private static func generateEpisodes(count: Int) -> [Episode] {
        let episodeThumbs = [
            "https://image.tmdb.org/t/p/w300/9zcbqSxdsRMZWHYtyCd1nXPr2xq.jpg",
            "https://image.tmdb.org/t/p/w300/zaulpwl355dlKkvtAiSBE5LaoWA.jpg",
            "https://image.tmdb.org/t/p/w300/4Y8rPk2IvPDcpLwbpBPL0hkF4r.jpg"
        ]
        
        return (1...count).map { num in
            Episode(
                number: num,
                title: "Episode \(num)",
                duration: "\(Int.random(in: 42...58))m",
                thumbnail: episodeThumbs[num % episodeThumbs.count],
                description: "An exciting episode that continues the story with unexpected twists and turns that will keep you on the edge of your seat."
            )
        }
    }
    
    // MARK: - Content Categories
    static var homeCategories: [ContentCategory] {
        [
            ContentCategory(title: "Trending Now", items: movies.prefix(5).map { .movie($0) }),
            ContentCategory(title: "Popular TV Shows", items: tvShows.map { .tvShow($0) }),
            ContentCategory(title: "New Releases", items: movies.suffix(5).map { .movie($0) }),
            ContentCategory(title: "Action & Adventure", items: movies.filter { $0.genres.contains("Action") }.prefix(6).map { .movie($0) }),
            ContentCategory(title: "Sci-Fi Favorites", items: movies.filter { $0.genres.contains("Sci-Fi") }.map { .movie($0) }),
            ContentCategory(title: "Top 10 in Your Country", items: tvShows.prefix(4).map { .tvShow($0) }), // Friends, Stranger Things, Dark, Gullak
            ContentCategory(title: "Award Winners", items: movies.filter { $0.matchPercentage > 93 }.map { .movie($0) })
        ]
    }
    
    // MARK: - Featured Content
    static let featuredContent: ContentItem = .tvShow(tvShows[0]) // Friends
    
    // MARK: - Sample Notifications
    static let notifications: [AppNotification] = [
        AppNotification(title: "New Arrival", message: "Dune: Part Two is now available!", image: "https://image.tmdb.org/t/p/w200/d5NXSklXo0qyIYkgV94XAgMIckC.jpg", date: Date()),
        AppNotification(title: "Continue Watching", message: "Resume Stranger Things S4 E5", image: "https://image.tmdb.org/t/p/w200/49WJfeN0moxb9IPfGn8AIqMGskD.jpg", date: Date().addingTimeInterval(-3600)),
        AppNotification(title: "New Season", message: "The Witcher Season 3 is here!", image: "https://image.tmdb.org/t/p/w200/7vjaCdMw15FEbXyLQTVa04URsPm.jpg", date: Date().addingTimeInterval(-86400)),
        AppNotification(title: "Recommended", message: "Based on your taste: Inception", image: "https://image.tmdb.org/t/p/w200/ljsZTbVsrQSqZgWeep2B1QiDKuh.jpg", date: Date().addingTimeInterval(-172800))
    ]
    
    // MARK: - Sample Profiles
    static let profiles: [Profile] = [
        Profile(name: "John", avatarColor: "red", isKids: false),
        Profile(name: "Sarah", avatarColor: "blue", isKids: false),
        Profile(name: "Kids", avatarColor: "green", isKids: true),
        Profile(name: "Guest", avatarColor: "purple", isKids: false)
    ]
}
