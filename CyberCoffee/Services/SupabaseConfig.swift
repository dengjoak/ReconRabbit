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
    private let remoteAnonKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVjYmZrdGVubHRxa3Vtb3h2cmNxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQ3NzA2NzcsImV4cCI6MjA3MDM0NjY3N30.h1MUqcJEs-ESp1UC42cFw5fzYAE3oggLvdcHHiMYg_8" // Replace with your actual anon key
    
    // Local Supabase configuration (for development)
    private let localURL = "http://127.0.0.1:54321"
    private let localAnonKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZS1kZW1vIiwicm9sZSI6ImFub24iLCJleHAiOjE5ODM4MTI5OTZ9.CRXP1A7WOeoJeXxjNni43kdQwgnWNReilDMblYTn_I0"
    
    // MARK: - Supabase Client
    lazy var client: SupabaseClient = {
        // Use remote Supabase instance for development
        return SupabaseClient(
            supabaseURL: URL(string: remoteURL)!,
            supabaseKey: remoteAnonKey
        )
    }()
    
    // MARK: - Database Operations
    func fetchArticles() async throws -> [Article] {
        print("🔍 Attempting to fetch articles from Supabase...")
        print("📍 URL: \(remoteURL)")
        print("🔑 Using anon key: \(String(remoteAnonKey.prefix(20)))...")
        
        do {
            let response: [Article] = try await client
                .from("articles")
                .select()
                .order("created_at", ascending: false)
                .execute()
                .value
            
            print("✅ Successfully fetched \(response.count) articles from Supabase")
            
            // Debug: Print first article details
            if let firstArticle = response.first {
                print("📰 First article: ID=\(firstArticle.id), Title='\(firstArticle.title)'")
                print("🔗 Source URL: \(firstArticle.sourceUrl ?? "nil")")
                print("📅 Published: \(firstArticle.publishedAt?.description ?? "nil")")
            }
            
            return response
        } catch {
            print("❌ Error fetching articles: \(error)")
            print("🔍 Error details: \(error.localizedDescription)")
            throw error
        }
    }
    
    func likeArticle(articleId: Int, userId: String) async throws {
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
    
    func unlikeArticle(articleId: Int, userId: String) async throws {
        try await client
            .from("user_likes")
            .delete()
            .eq("article_id", value: articleId)
            .eq("user_id", value: userId)
            .execute()
    }
    
    func bookmarkArticle(articleId: Int, userId: String) async throws {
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
    
    func unbookmarkArticle(articleId: Int, userId: String) async throws {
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
    let article_id: Int
    let user_id: String
    let created_at: String
}

struct BookmarkData: Codable {
    let article_id: Int
    let user_id: String
    let created_at: String
}
