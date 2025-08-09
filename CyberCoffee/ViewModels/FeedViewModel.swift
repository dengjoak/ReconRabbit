//
//  FeedViewModel.swift
//  CyberCoffee
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import Foundation
import SwiftUI

@MainActor
class FeedViewModel: ObservableObject {
    @Published var articles: [Article] = []
    @Published var isLoading = false
    
    init() {
        loadArticles()
    }
    
    func loadArticles() {
        isLoading = true
        
        Task {
            do {
                let fetchedArticles = try await SupabaseConfig.shared.fetchArticles()
                
                if !fetchedArticles.isEmpty {
                    self.articles = fetchedArticles
                    print("✅ Loaded \(fetchedArticles.count) articles from Supabase")
                } else {
                    // No articles found, use mock data
                    self.articles = Article.mockArticles
                    print("📱 No articles found, using mock data")
                }
            } catch {
                print("❌ Failed to load articles: \(error)")
                // Fallback to mock data
                self.articles = Article.mockArticles
            }
            
            self.isLoading = false
        }
    }
    
    func refreshArticles() async {
        await loadArticles()
    }
    
    var filteredArticles: [Article] {
        articles
    }
}
