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
        Task {
            await loadArticles()
        }
    }
    
    func loadArticles() async {
        isLoading = true
        
        do {
            let fetchedArticles = try await SupabaseConfig.shared.fetchArticles()
            self.articles = fetchedArticles
            print("✅ Loaded \(fetchedArticles.count) articles from Supabase")
        } catch {
            print("❌ Failed to load articles: \(error)")
            // Keep articles empty if database fails - no mock data fallback
            self.articles = []
        }
        
        self.isLoading = false
    }
    
    func refreshArticles() async {
        await loadArticles()
    }
    
    var filteredArticles: [Article] {
        articles
    }
}
