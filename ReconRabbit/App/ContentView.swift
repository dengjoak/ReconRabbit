//
//  ContentView.swift
//  ReconRabbit
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var feedViewModel = FeedViewModel()

    var body: some View {
        // Main app content
        ZStack {
            // Background
            CodeBackground()
                .ignoresSafeArea(.all)

            // Fullscreen TikTok-style scroll
            TikTokScrollView(articles: feedViewModel.articles)
                .ignoresSafeArea(.all)
        }
        .preferredColorScheme(.dark)
    }
}
