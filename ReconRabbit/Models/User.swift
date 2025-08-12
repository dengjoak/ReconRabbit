//
//  User.swift
//  ReconRabbit
//
//  Created by Deng Wuor Joak on 09/08/2025.
//


import Foundation

struct User: Identifiable, Codable, Hashable {
    let id: UUID
    let username: String
    let displayName: String
    let avatarUrl: String
    let bio: String?
    let isVerified: Bool
    let followerCount: Int
    let followingCount: Int
    let articleCount: Int
    let joinDate: Date
    let specialization: [String] // Security specializations
    let reputation: Int // Reputation score in cybersecurity community
    let badges: [UserBadge]
    
    // User preferences
    var isFollowed: Bool = false
    var notificationsEnabled: Bool = true
    var isBlocked: Bool = false
    
    enum CodingKeys: String, CodingKey {
        case id, username, displayName, bio, isVerified
        case avatarUrl = "avatar_url"
        case followerCount = "follower_count"
        case followingCount = "following_count"
        case articleCount = "article_count"
        case joinDate = "join_date"
        case specialization, reputation, badges
        case isFollowed = "is_followed"
        case notificationsEnabled = "notifications_enabled"
        case isBlocked = "is_blocked"
    }
}

// MARK: - User Badge System
struct UserBadge: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let description: String
    let iconName: String
    let color: BadgeColor
    let earnedDate: Date
    
    enum BadgeColor: String, Codable, CaseIterable {
        case gold, silver, bronze, blue, red, green, purple
        
        var color: String {
            switch self {
            case .gold: return "#FFD700"
            case .silver: return "#C0C0C0"
            case .bronze: return "#CD7F32"
            case .blue: return "#007AFF"
            case .red: return "#FF3B30"
            case .green: return "#34C759"
            case .purple: return "#AF52DE"
            }
        }
    }
}

// MARK: - Mock Data and Extensions
extension User {
    static let mockUsers = [
        User(
            id: UUID(),
            username: "@cybersec_daily",
            displayName: "CyberSec Daily",
            avatarUrl: "https://i.pravatar.cc/150?img=1",
            bio: "Breaking cybersecurity news and threat intelligence. CISSP | CISM | 15+ years in InfoSec",
            isVerified: true,
            followerCount: 124500,
            followingCount: 892,
            articleCount: 1247,
            joinDate: Date().addingTimeInterval(-86400 * 365 * 2), // 2 years ago
            specialization: ["Threat Intelligence", "Incident Response", "Malware Analysis"],
            reputation: 9850,
            badges: [
                UserBadge(
                    id: UUID(),
                    name: "Threat Hunter",
                    description: "Expert in identifying and analyzing cyber threats",
                    iconName: "scope",
                    color: .gold,
                    earnedDate: Date().addingTimeInterval(-86400 * 30)
                ),
                UserBadge(
                    id: UUID(),
                    name: "Top Contributor",
                    description: "Published 1000+ high-quality security articles",
                    iconName: "star.circle.fill",
                    color: .blue,
                    earnedDate: Date().addingTimeInterval(-86400 * 90)
                ),
                UserBadge(
                    id: UUID(),
                    name: "Verified Expert",
                    description: "Verified cybersecurity professional",
                    iconName: "checkmark.seal.fill",
                    color: .green,
                    earnedDate: Date().addingTimeInterval(-86400 * 180)
                )
            ],
            isFollowed: false
        ),
        User(
            id: UUID(),
            username: "@mobilesecswatch",
            displayName: "Mobile Security Watch",
            avatarUrl: "https://i.pravatar.cc/150?img=2",
            bio: "Mobile security researcher & iOS/Android vulnerability analyst. OWASP contributor.",
            isVerified: true,
            followerCount: 89200,
            followingCount: 445,
            articleCount: 892,
            joinDate: Date().addingTimeInterval(-86400 * 365 * 3), // 3 years ago
            specialization: ["Mobile Security", "iOS Security", "Android Security", "OWASP"],
            reputation: 8750,
            badges: [
                UserBadge(
                    id: UUID(),
                    name: "Mobile Expert",
                    description: "Specialist in mobile device security",
                    iconName: "iphone",
                    color: .silver,
                    earnedDate: Date().addingTimeInterval(-86400 * 60)
                ),
                UserBadge(
                    id: UUID(),
                    name: "Zero-Day Hunter",
                    description: "Discovered critical mobile vulnerabilities",
                    iconName: "bug.fill",
                    color: .red,
                    earnedDate: Date().addingTimeInterval(-86400 * 120)
                )
            ],
            isFollowed: true
        ),
        User(
            id: UUID(),
            username: "@cryptosecnews",
            displayName: "Crypto Security News",
            avatarUrl: "https://i.pravatar.cc/150?img=3",
            bio: "Cryptocurrency & blockchain security analyst. DeFi security researcher.",
            isVerified: true,
            followerCount: 67800,
            followingCount: 234,
            articleCount: 567,
            joinDate: Date().addingTimeInterval(-86400 * 365 * 1.5), // 1.5 years ago
            specialization: ["Blockchain Security", "DeFi", "Smart Contracts", "Cryptocurrency"],
            reputation: 7200,
            badges: [
                UserBadge(
                    id: UUID(),
                    name: "Blockchain Expert",
                    description: "Deep expertise in blockchain and DeFi security",
                    iconName: "link",
                    color: .purple,
                    earnedDate: Date().addingTimeInterval(-86400 * 45)
                ),
                UserBadge(
                    id: UUID(),
                    name: "Smart Contract Auditor",
                    description: "Certified smart contract security auditor",
                    iconName: "doc.text.magnifyingglass",
                    color: .gold,
                    earnedDate: Date().addingTimeInterval(-86400 * 75)
                )
            ],
            isFollowed: false
        )
    ]
    
    // Computed properties for display
    var formattedFollowerCount: String {
        return formatCount(followerCount)
    }
    
    var formattedFollowingCount: String {
        return formatCount(followingCount)
    }
    
    var formattedArticleCount: String {
        return formatCount(articleCount)
    }
    
    var reputationLevel: ReputationLevel {
        switch reputation {
        case 0..<1000: return .novice
        case 1000..<3000: return .intermediate
        case 3000..<6000: return .advanced
        case 6000..<9000: return .expert
        default: return .master
        }
    }
    
    var primarySpecialization: String {
        return specialization.first ?? "Cybersecurity"
    }
    
    // Helper methods
    private func formatCount(_ count: Int) -> String {
        if count >= 1000000 {
            return String(format: "%.1fM", Double(count) / 1000000.0)
        } else if count >= 1000 {
            return String(format: "%.1fK", Double(count) / 1000.0)
        } else {
            return "\(count)"
        }
    }
}

// MARK: - Reputation System
enum ReputationLevel: String, CaseIterable {
    case novice = "Novice"
    case intermediate = "Intermediate"
    case advanced = "Advanced"
    case expert = "Expert"
    case master = "Master"
    
    var color: String {
        switch self {
        case .novice: return "#8E8E93"
        case .intermediate: return "#007AFF"
        case .advanced: return "#34C759"
        case .expert: return "#FF9500"
        case .master: return "#FF3B30"
        }
    }
    
    var icon: String {
        switch self {
        case .novice: return "person.circle"
        case .intermediate: return "person.circle.fill"
        case .advanced: return "star.circle"
        case .expert: return "star.circle.fill"
        case .master: return "crown.fill"
        }
    }
    
    var minReputation: Int {
        switch self {
        case .novice: return 0
        case .intermediate: return 1000
        case .advanced: return 3000
        case .expert: return 6000
        case .master: return 9000
        }
    }
}

// MARK: - User Actions
extension User {
    mutating func follow() {
        isFollowed = true
    }
    
    mutating func unfollow() {
        isFollowed = false
    }
    
    mutating func block() {
        isBlocked = true
        isFollowed = false
    }
    
    mutating func unblock() {
        isBlocked = false
    }
    
    mutating func toggleNotifications() {
        notificationsEnabled.toggle()
    }
    
    func canReceiveMessages() -> Bool {
        return !isBlocked && (isFollowed || isVerified)
    }
    
    func getTrustScore() -> Double {
        var score = 0.0
        
        // Base reputation score (0-100)
        score += min(Double(reputation) / 100.0, 100.0)
        
        // Verification bonus
        if isVerified {
            score += 25.0
        }
        
        // Badge bonuses
        score += Double(badges.count) * 5.0
        
        // Activity bonus based on articles
        score += min(Double(articleCount) / 10.0, 50.0)
        
        // Cap at 100
        return min(score, 100.0)
    }
}
