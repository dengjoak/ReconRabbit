//
//  ContentView.swift
//  CyberCoffee
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var feedViewModel = FeedViewModel()

    var body: some View {
        ZStack {
            // Background
            CodeBackground()
                .ignoresSafeArea(.all)

            // Content based on state
            if feedViewModel.isLoading {
                // Loading state
                VStack {
                    ProgressView()
                        .scaleEffect(1.5)
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    Text("Loading articles...")
                        .foregroundColor(.white)
                        .font(.system(size: 16, weight: .medium))
                        .padding(.top, 20)
                }
            } else if feedViewModel.articles.isEmpty {
                // Empty state
                VStack(spacing: 20) {
                    Image(systemName: "newspaper")
                        .font(.system(size: 60))
                        .foregroundColor(.white.opacity(0.7))
                    
                    Text("No Articles Yet")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Articles from your n8n workflow will appear here")
                        .font(.system(size: 16))
                        .foregroundColor(.white.opacity(0.7))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                    
                    Button("Refresh") {
                        Task {
                            await feedViewModel.refreshArticles()
                        }
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(.ultraThinMaterial)
                    )
                }
            } else {
                // Articles loaded
                TikTokScrollView(articles: feedViewModel.articles)
                    .ignoresSafeArea(.all)
            }
        }
        .preferredColorScheme(.dark)
    }
}
