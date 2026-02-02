import Foundation

struct Article: Identifiable, Codable {
    let id: Int
    let title: String
    let content: String?
    let sourceUrl: String?
    let source: String?
    let publishedAt: Date?
    let createdAt: Date
    let updatedAt: Date?
    let tags: [String]
    let author: String?
    let category: String?
    let readTime: Int?
    let likesCount: Int?
    let bookmarksCount: Int?
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case content
        case sourceUrl = "source_url" // Database field name
        case source
        case publishedAt = "published_at" // Database field name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case tags
        case author
        case category
        case readTime = "read_time"
        case likesCount = "likes_count"
        case bookmarksCount = "bookmarks_count"
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        id = try container.decode(Int.self, forKey: .id)
        title = try container.decode(String.self, forKey: .title)
        content = try container.decodeIfPresent(String.self, forKey: .content)
        sourceUrl = try container.decodeIfPresent(String.self, forKey: .sourceUrl)
        source = try container.decodeIfPresent(String.self, forKey: .source)
        tags = try container.decodeIfPresent([String].self, forKey: .tags) ?? []
        author = try container.decodeIfPresent(String.self, forKey: .author)
        category = try container.decodeIfPresent(String.self, forKey: .category)
        readTime = try container.decodeIfPresent(Int.self, forKey: .readTime)
        likesCount = try container.decodeIfPresent(Int.self, forKey: .likesCount)
        bookmarksCount = try container.decodeIfPresent(Int.self, forKey: .bookmarksCount)
        
        // Handle date parsing more robustly
        if let pubDateString = try container.decodeIfPresent(String.self, forKey: .publishedAt) {
            publishedAt = ISO8601DateFormatter().date(from: pubDateString) ?? 
                         DateFormatter.yyyyMMdd.date(from: pubDateString)
        } else {
            publishedAt = nil
        }
        
        if let createdDateString = try container.decodeIfPresent(String.self, forKey: .createdAt) {
            createdAt = ISO8601DateFormatter().date(from: createdDateString) ?? 
                       DateFormatter.yyyyMMdd.date(from: createdDateString) ?? Date()
        } else {
            createdAt = Date()
        }
        
        if let updatedDateString = try container.decodeIfPresent(String.self, forKey: .updatedAt) {
            updatedAt = ISO8601DateFormatter().date(from: updatedDateString) ?? 
                       DateFormatter.yyyyMMdd.date(from: updatedDateString)
        } else {
            updatedAt = nil
        }
    }
    
    init(
        id: Int,
        title: String,
        content: String? = nil,
        sourceUrl: String? = nil,
        source: String? = nil,
        publishedAt: Date? = nil,
        createdAt: Date = Date(),
        updatedAt: Date? = nil,
        tags: [String] = [],
        author: String? = nil,
        category: String? = nil,
        readTime: Int? = nil,
        likesCount: Int? = nil,
        bookmarksCount: Int? = nil
    ) {
        self.id = id
        self.title = title
        self.content = content
        self.sourceUrl = sourceUrl
        self.source = source
        self.publishedAt = publishedAt
        self.createdAt = createdAt
        self.updatedAt = updatedAt
        self.tags = tags
        self.author = author
        self.category = category
        self.readTime = readTime
        self.likesCount = likesCount
        self.bookmarksCount = bookmarksCount
    }
}

// Date formatter extension for handling various date formats
extension DateFormatter {
    static let yyyyMMdd: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.calendar = Calendar(identifier: .iso8601)
        formatter.timeZone = TimeZone(secondsFromGMT: 0)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()
}

