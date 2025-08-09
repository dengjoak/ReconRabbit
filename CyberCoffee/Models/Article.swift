import Foundation

struct Article: Identifiable, Codable {
    let id: UUID
    let title: String
    let content: String
    let author: String
    let publishDate: Date
    let tags: [String]
    let imageURL: String?
    let sourceURL: String?
    let readTime: Int // in minutes
    var likes: Int
    var likesCount: Int // Add this property
    var isLiked: Bool
    var isBookmarked: Bool
    var bookmarksCount: Int // Add this property
    
    init(
        id: UUID = UUID(),
        title: String,
        content: String,
        author: String,
        publishDate: Date = Date(),
        tags: [String],
        imageURL: String? = nil,
        sourceURL: String? = nil,
        readTime: Int,
        likes: Int = 0,
        likesCount: Int = 0, // Add this parameter
        isLiked: Bool = false,
        isBookmarked: Bool = false,
        bookmarksCount: Int = 0 // Add this parameter
    ) {
        self.id = id
        self.title = title
        self.content = content
        self.author = author
        self.publishDate = publishDate
        self.tags = tags
        self.imageURL = imageURL
        self.sourceURL = sourceURL
        self.readTime = readTime
        self.likes = likes
        self.likesCount = likesCount // Initialize the new property
        self.isLiked = isLiked
        self.isBookmarked = isBookmarked
        self.bookmarksCount = bookmarksCount // Initialize the new property
    }
}

extension Article {
    static let mockArticles: [Article] = [
        Article(
            title: "Google Confirms Data Breach Exposed Potential Google Ads Customers' Info",
            content: "Google has confirmed a significant data breach that exposed sensitive information belonging to potential Google Ads customers. The breach, which occurred through a third-party vendor, has compromised customer data including names, email addresses, and potentially financial information.\n\nThe incident was discovered during routine security audits and has affected thousands of businesses that were considering or in the process of setting up Google Ads accounts. Google has notified affected customers and is working with law enforcement to investigate the breach.\n\nThis breach highlights the growing risks associated with third-party vendor relationships in digital advertising and the importance of robust security measures in protecting customer data. Google has implemented additional security protocols and is offering free credit monitoring services to affected customers.\n\nSecurity experts recommend that businesses review their Google Ads accounts for any suspicious activity and consider implementing additional authentication measures.",
            author: "BleepingComputer",
            tags: ["Data Breach", "Google Ads", "Third-Party Risk", "Customer Data"],
            imageURL: "https://images.unsplash.com/photo-1551288049-bebda4e38f71?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80",
            sourceURL: "https://www.bleepingcomputer.com/news/security/google-confirms-data-breach-exposed-potential-google-ads-customers-info/",
            readTime: 6,
            likes: 42,
            likesCount: 42,
            isLiked: false,
            isBookmarked: false,
            bookmarksCount: 8
        ),
        Article(
            title: "Zero-Day Exploit in Popular Password Manager",
            content: "A critical vulnerability has been discovered in one of the most widely used password managers, potentially exposing millions of users' credentials to attackers. The zero-day exploit allows unauthorized access to stored passwords and could lead to widespread account compromise across multiple platforms.",
            author: "SecurityWeek",
            tags: ["Zero-Day", "Password Security", "Critical Vulnerability"],
            imageURL: "https://images.unsplash.com/photo-1555949963-ff9fe0c870eb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80",
            sourceURL: "https://www.securityweek.com/zero-day-exploit-password-manager/",
            readTime: 5,
            likes: 28,
            likesCount: 28,
            isLiked: false,
            isBookmarked: false,
            bookmarksCount: 5
        ),
        Article(
            title: "AI-Powered Phishing Attacks on the Rise",
            content: "Cybercriminals are leveraging artificial intelligence to create increasingly sophisticated phishing campaigns that can bypass traditional security measures. These AI-generated attacks are becoming more convincing and harder to detect, posing a significant threat to organizations worldwide.",
            author: "Dark Reading",
            tags: ["AI", "Phishing", "Social Engineering"],
            imageURL: "https://images.unsplash.com/photo-1677442136019-21780ecad995?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80",
            sourceURL: "https://www.darkreading.com/ai-powered-phishing-attacks-rise",
            readTime: 4,
            likes: 35,
            likesCount: 35,
            isLiked: false,
            isBookmarked: false,
            bookmarksCount: 12
        ),
        Article(
            title: "Supply Chain Attack Targets Software Development Tools",
            content: "A sophisticated supply chain attack has compromised several popular software development tools, potentially affecting thousands of developers and their projects. The attack highlights the growing risk of supply chain vulnerabilities in the software development ecosystem.",
            author: "The Hacker News",
            tags: ["Supply Chain", "Development Tools", "Compromise"],
            imageURL: "https://images.unsplash.com/photo-1558494949-ef010cbdcc31?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80",
            sourceURL: "https://thehackernews.com/supply-chain-attack-software-tools",
            readTime: 6,
            likes: 19,
            likesCount: 19,
            isLiked: false,
            isBookmarked: false,
            bookmarksCount: 3
        ),
        Article(
            title: "Quantum Computing Threat to Current Encryption",
            content: "As quantum computing advances, current encryption standards may become vulnerable to attacks. Organizations need to start planning their migration to quantum-resistant cryptographic algorithms to protect sensitive data in the future.",
            author: "CSO Online",
            tags: ["Quantum Computing", "Encryption", "Future Security"],
            imageURL: "https://images.unsplash.com/photo-1635070041078-e363dbe005cb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80",
            sourceURL: "https://www.csoonline.com/quantum-computing-encryption-threat",
            readTime: 7,
            likes: 56,
            likesCount: 56,
            isLiked: false,
            isBookmarked: false,
            bookmarksCount: 15
        ),
        Article(
            title: "Ransomware-as-a-Service Market Expansion",
            content: "The ransomware-as-a-service market is expanding rapidly, making sophisticated attack tools accessible to less skilled cybercriminals. This democratization of ransomware capabilities is leading to an increase in attacks against small and medium-sized businesses.",
            author: "ThreatPost",
            tags: ["Ransomware", "Cybercrime", "SMB Security"],
            imageURL: "https://images.unsplash.com/photo-1558618666-fcd25c85cd64?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80",
            sourceURL: "https://threatpost.com/ransomware-as-a-service-expansion/",
            readTime: 5,
            likes: 31,
            likesCount: 31,
            isLiked: false,
            isBookmarked: false,
            bookmarksCount: 7
        ),
        Article(
            title: "Critical Vulnerability Found in Popular VPN Software",
            content: "Security researchers have discovered a critical vulnerability in widely-used VPN software that could allow attackers to bypass encryption and intercept user traffic. The flaw affects millions of users worldwide and has prompted urgent security updates from vendors.\n\nThe vulnerability, classified as a zero-day exploit, was found during routine security audits and has been actively exploited in the wild. Users are advised to update their VPN software immediately and verify their connections are secure.",
            author: "ZDNet",
            tags: ["VPN", "Zero-Day", "Encryption", "Critical"],
            imageURL: "https://images.unsplash.com/photo-1563986768609-322da13575f3?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80",
            sourceURL: "https://www.zdnet.com/vpn-software-critical-vulnerability",
            readTime: 4,
            likes: 47,
            likesCount: 47,
            isLiked: false,
            isBookmarked: false,
            bookmarksCount: 11
        ),
        Article(
            title: "New Social Engineering Tactics Target Remote Workers",
            content: "As remote work continues to be prevalent, cybercriminals are developing increasingly sophisticated social engineering tactics specifically designed to exploit the unique vulnerabilities of distributed workforces. These attacks often involve impersonating IT support or company executives to gain access to corporate networks.\n\nThe tactics include sophisticated phishing emails, fake software updates, and social media reconnaissance to gather information about employees and their work patterns. Organizations are implementing new security training programs to combat these threats.",
            author: "Infosecurity Magazine",
            tags: ["Social Engineering", "Remote Work", "Phishing", "Corporate Security"],
            imageURL: "https://images.unsplash.com/photo-1551434678-e076c223a692?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80",
            sourceURL: "https://www.infosecurity-magazine.com/social-engineering-remote-workers",
            readTime: 5,
            likes: 39,
            likesCount: 39,
            isLiked: false,
            isBookmarked: false,
            bookmarksCount: 9
        )
    ]
}
