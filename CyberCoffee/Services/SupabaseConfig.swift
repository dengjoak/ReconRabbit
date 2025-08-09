//
//  SupabaseConfig.swift
//  CyberCoffee
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import Foundation
import Supabase

class SupabaseConfig {
    // MARK: - Configuration
    static let shared = SupabaseConfig()
    
    // Remote Supabase configuration
    private let remoteURL = "https://ecbfktenltqkumoxvrcq.supabase.co"
    private let remoteAnonKey = "<prefer publishable key for native apps instead of anon key>"
    
    // Local Supabase configuration (for development)
    private let localURL = "http://127.0.0.1:54321"
    private let localAnonKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdQwgnWNReilDMblYTn_I0"
    
    // MARK: - Supabase Client
    lazy var client: SupabaseClient = {
        // Default to local for development
        return SupabaseClient(
            supabaseURL: URL(string: localURL)!,
            supabaseKey: localAnonKey
        )
    }()
    
    // MARK: - Database Operations
    func fetchArticles() async throws -> [Article] {
        let response: [Article] = try await client
            .from("articles")
            .select()
            .order("created_at", ascending: false)
            .execute()
            .value
        
        return response
    }
    
    func likeArticle(articleId: String, userId: String) async throws {
        let likeData = LikeData(
            article_id: articleId,
            user_id: userId,
            created_at: ISO8601DateFormatter().string(from: Date())
        )
        
        try await client
            .from("user_likes")
            .upsert(likeData)
            .execute()
    }
    
    func unlikeArticle(articleId: String, userId: String) async throws {
        try await client
            .from("user_likes")
            .delete()
            .eq("article_id", value: articleId)
            .eq("user_id", value: userId)
            .execute()
    }
    
    func bookmarkArticle(articleId: String, userId: String) async throws {
        let bookmarkData = BookmarkData(
            article_id: articleId,
            user_id: userId,
            created_at: ISO8601DateFormatter().string(from: Date())
        )
        
        try await client
            .from("user_bookmarks")
            .upsert(bookmarkData)
            .execute()
    }
    
    func unbookmarkArticle(articleId: String, userId: String) async throws {
        try await client
            .from("user_bookmarks")
            .delete()
            .eq("article_id", value: articleId)
            .eq("user_id", value: userId)
            .execute()
    }
}

// MARK: - Data Models for Supabase Operations
struct LikeData: Codable {
    let article_id: String
    let user_id: String
    let created_at: String
}

struct BookmarkData: Codable {
    let article_id: String
    let user_id: String
    let created_at: String
}
