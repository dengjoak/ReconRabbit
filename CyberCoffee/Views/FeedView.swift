//
//  FeedView.swift
//  CyberCoffee
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct FeedView: View {
    @StateObject private var viewModel = FeedViewModel()
    @State private var selectedFilter: String = "All"
    
    let filters = ["All", "Breaking", "Ransomware", "Data Breach", "Zero-Day", "AI"]
    
    var body: some View {
        NavigationView {
            ZStack {
                CodeBackground()
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Filter tabs
                    filterTabs
                    
                    // Articles feed
                    ScrollView(.vertical, showsIndicators: false) {
                        LazyVStack(spacing: 16) {
                            ForEach(filteredArticles) { article in
                                FeedArticleCard(article: article)
                                    .transition(.asymmetric(
                                        insertion: .scale.combined(with: .opacity),
                                        removal: .scale.combined(with: .opacity)
                                    ))
                            }
                        }
                        .animation(.spring(response: 0.6, dampingFraction: 0.8), value: filteredArticles.count)
                        .padding(.horizontal, 20)
                        .padding(.top, 16)
                    }
                }
            }
            .navigationBarHidden(true)
        }
        .onAppear {
            Task {
                await viewModel.loadArticles()
            }
        }
    }
    
    private var filterTabs: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(filters, id: \.self) { filter in
                    FilterTab(
                        title: filter,
                        isSelected: selectedFilter == filter
                    ) {
                        selectedFilter = filter
                    }
                }
            }
            .padding(.horizontal, 20)
        }
        .padding(.vertical, 12)
    }
    
    private var filteredArticles: [Article] {
        if selectedFilter == "All" {
            return viewModel.articles
        } else {
            return viewModel.articles.filter { article in
                article.tags.contains { tag in
                    tag.lowercased().contains(selectedFilter.lowercased())
                }
            }
        }
    }
}

struct FilterTab: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    @State private var isPressed = false
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(isSelected ? .black : .white)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(isSelected ? Color.white : Color.white.opacity(0.1))
                        .scaleEffect(isPressed ? 0.95 : 1.0)
                        .shadow(color: isSelected ? .white.opacity(0.3) : .clear, radius: 8, x: 0, y: 4)
                )
                .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isPressed)
        }
        .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity, pressing: { pressing in
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = pressing
            }
        }, perform: {})
    }
}

struct FeedArticleCard: View {
    let article: Article
    @State private var isLiked: Bool
    @State private var likes: Int
    @State private var isHovered = false
    // Removed showWebView - using inline WebView only
    @State private var isReadingArticle = false
    
    init(article: Article) {
        self.article = article
        // Initialize state with default values since the new model doesn't have these properties
        self._isLiked = State(initialValue: false)
        self._likes = State(initialValue: 0)
    }
    
    var body: some View {
        if isReadingArticle {
            // Show WebView when reading article
            if let sourceUrl = article.sourceUrl, !sourceUrl.isEmpty, let url = URL(string: sourceUrl) {
                VStack(spacing: 0) {
                    // Header with back button
                    HStack {
                        Button(action: {
                            withAnimation(.spring(response: 0.5)) {
                                isReadingArticle = false
                            }
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 16, weight: .semibold))
                                Text("Back")
                                    .font(.system(size: 16, weight: .medium))
                            }
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(.ultraThinMaterial)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(.white.opacity(0.2), lineWidth: 1)
                                    )
                            )
                        }
                        
                        Spacer()
                        
                        // Article source
                        Text(article.source ?? "CyberNews")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white.opacity(0.9))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(.ultraThinMaterial)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(.white.opacity(0.2), lineWidth: 1)
                                    )
                            )
                    }
                    .padding(.horizontal, 20)
                    .padding(.top, 20)
                    .padding(.bottom, 16)
                    
                    // WebView
                    WebView(url: url)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(.white.opacity(0.1), lineWidth: 1)
                        )
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                        .onAppear {
                            print("🌐 FeedView WebView loading URL: \(sourceUrl)")
                        }
                }
                .background(Color.black.ignoresSafeArea())
            } else {
                // Fallback if no URL
                VStack(spacing: 16) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.system(size: 48))
                        .foregroundColor(.orange)
                    
                    Text("Article Not Available")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("This article could not be loaded.")
                        .font(.system(size: 16))
                        .foregroundColor(.white.opacity(0.7))
                        .multilineTextAlignment(.center)
                    
                    Button("Go Back") {
                        withAnimation(.spring(response: 0.5)) {
                            isReadingArticle = false
                        }
                    }
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.green)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(.ultraThinMaterial)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(.green.opacity(0.3), lineWidth: 1)
                            )
                    )
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.black.ignoresSafeArea())
            }
        } else {
            // Show normal article card
            articleCardView
        }
    }
    
    private var articleCardView: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Title
            Text(article.title)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
                .multilineTextAlignment(.leading)
            
            // Content preview
            if let content = article.content {
                Text(content)
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.8))
                    .lineLimit(3)
            }
            
            // Read More button
            if let sourceUrl = article.sourceUrl, !sourceUrl.isEmpty {
                Button("Read Full Article") {
                    withAnimation(.spring(response: 0.5)) {
                        isReadingArticle = true
                    }
                }
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.green)
                .padding(.top, 4)
            }
            
            // Tags
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(article.tags, id: \.self) { tag in
                        TagChip(tag: tag)
                    }
                }
            }
            
            // Metadata
            HStack {
                if let publishedAt = article.publishedAt {
                    Text(publishedAt, style: .relative)
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                    
                    Text("•")
                        .foregroundColor(.gray)
                }
                
                Text("\(likes) likes")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
                
                Spacer()
            }
            
            // Actions
            HStack(spacing: 16) {
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                        isLiked.toggle()
                        likes += isLiked ? 1 : -1
                    }
                }) {
                    HStack(spacing: 4) {
                        Image(systemName: isLiked ? "heart.fill" : "heart")
                            .foregroundColor(isLiked ? .red : .white)
                            .scaleEffect(isLiked ? 1.2 : 1.0)
                            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isLiked)
                        Text("\(likes)")
                            .font(.system(size: 12))
                            .foregroundColor(.white)
                    }
                }
                
                Button(action: {}) {
                    Image(systemName: "message")
                        .foregroundColor(.white)
                }
                
                Button(action: {}) {
                    Image(systemName: "square.and.arrow.up")
                        .foregroundColor(.white)
                }
                
                Spacer()
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.black.opacity(0.6),
                            Color.black.opacity(0.4)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(
                            LinearGradient(
                                colors: [.white.opacity(0.1), .clear, .white.opacity(0.05)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                )
        )
        .scaleEffect(isHovered ? 1.02 : 1.0)
        .shadow(color: .black.opacity(0.3), radius: isHovered ? 20 : 10, x: 0, y: isHovered ? 10 : 5)
        .animation(.spring(response: 0.3, dampingFraction: 0.8), value: isHovered)
        .onTapGesture {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                isHovered.toggle()
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.8)) {
                    isHovered = false
                }
            }
        }
        // Removed sheet WebView - using inline WebView only
    }
    
    // Removed articleWebView - using inline WebView directly
    
}
