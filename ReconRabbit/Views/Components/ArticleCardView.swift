//
//  ArticleCardView.swift
//  ReconRabbit
//
//  Created by Deng Wuor Joak on 09/08/2025.
//


import SwiftUI
import UIKit

struct ArticleCardView: View {
    let article: Article
    let geometry: GeometryProxy
    let isCurrentCard: Bool
    
    @State private var showFullContent = false
    @State private var isLiked = false
    @State private var isBookmarked = false
    @State private var likes: Int = 0
    @State private var hasAnimated = false
    @State private var showWebView = false // Add state for WebView sheet
    
    var body: some View {
        ZStack {
            // Background
            backgroundView
            
            // Content layout - centered and fullscreen
            VStack(spacing: 0) {
                // Top section with image and header
                VStack(spacing: 0) {
                    // News site header - centered at top with increased padding
                    HStack {
                        Spacer()
                        Text(article.author)
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white.opacity(0.9))
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(.ultraThinMaterial)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8)
                                            .stroke(
                                                LinearGradient(
                                                    colors: [.white.opacity(0.3), .clear, .white.opacity(0.1)],
                                                    startPoint: .topLeading,
                                                    endPoint: .bottomTrailing
                                                ),
                                                lineWidth: 1
                                            )
                                    )
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
                        Spacer()
                    }
                    .padding(.top, 80) // Increased from 40 to 80 to clear camera notch
                    
                    // Main image
                    if let imageURL = article.imageURL, !imageURL.isEmpty {
                        AsyncImage(url: URL(string: imageURL)) { phase in
                            switch phase {
                            case .empty:
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                    .scaleEffect(1.5)
                            case .success(let image):
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            case .failure(_):
                                fallbackImage
                            @unknown default:
                                fallbackImage
                            }
                        }
                        .frame(width: geometry.size.width * 0.9, height: geometry.size.height * 0.4)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
                        .padding(.top, 20)
                    } else {
                        fallbackImage
                            .padding(.top, 20)
                    }
                }
                
                Spacer()
                
                // Bottom section with content and actions
                HStack(alignment: .bottom, spacing: 0) {
                    // Left side - Article content
                    VStack(alignment: .leading, spacing: 16) {
                        articleContent
                    }
                    .frame(maxWidth: geometry.size.width * 0.75, alignment: .leading)
                    .padding(.leading, 20)
                    .padding(.bottom, 120)
                    
                    Spacer()
                    
                    // Right side - Action buttons
                    VStack(spacing: 24) {
                        actionButtons
                    }
                    .padding(.trailing, 16)
                    .padding(.bottom, 120)
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            if isCurrentCard && !hasAnimated {
                hasAnimated = true
            }
            likes = article.likesCount
            isLiked = article.isLiked
            isBookmarked = article.isBookmarked
            
            // Load bookmark and like states from UserDefaults
            loadBookmarkState()
            loadLikeState()
        }
        .scaleEffect(isLiked ? 1.02 : 1.0)
        .animation(.spring(response: 0.6, dampingFraction: 0.8), value: isLiked)
        .sheet(isPresented: $showWebView) {
            if let sourceURL = article.sourceURL, let url = URL(string: sourceURL) {
                WebViewSheet(url: url)
            }
        }
    }
    

    
    private var backgroundView: some View {
        ZStack {
            CyberGridView()
                .opacity(0.4)
            
            LinearGradient(
                colors: [
                    Color.black.opacity(0.3),
                    Color.black.opacity(0.6),
                    Color.black.opacity(0.8)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
        .ignoresSafeArea(.all)
    }
    

    
    private var fallbackImage: some View {
        ZStack {
                               // Use the actual reconrabbit image as background
                   Image("reconrabbit-main")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: geometry.size.width * 0.9, height: geometry.size.height * 0.4)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    // Add a dark overlay to ensure text readability
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.black.opacity(0.4))
                )
            
            // Overlay content
            VStack(spacing: 8) {
                // ReconRabbit logo
                Image("reconrabbit-icon") // Replace with your actual icon
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 60, height: 60)
                
                Text("ReconRabbit")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.white.opacity(0.9))
                
                Text("Article Image")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white.opacity(0.7))
            }
        }
        .frame(width: geometry.size.width * 0.9, height: geometry.size.height * 0.4)
        .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
    }
    
    private var articleContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Author info (simplified)
            HStack(spacing: 12) {
                Text("via \(article.author)")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(.white.opacity(0.8))
                
                Spacer()
            }
            
            // Title - Always use typewriter animation
            TypewriterText(
                text: article.title,
                font: .system(size: 24, weight: .bold),
                color: .white,
                typingSpeed: 0.03
            )
            
            // Tags
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(article.tags.prefix(3), id: \.self) { tag in
                        Text("#\(tag)")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.green)
                    }
                }
            }
            
            // Content
            VStack(alignment: .leading, spacing: 8) {
                if showFullContent {
                    Text(article.content)
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.9))
                } else {
                    Text(String(article.content.prefix(200)) + "...")
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.9))
                        .lineLimit(4)
                }
                
                Button(showFullContent ? "Show less" : "Read more") {
                    if showFullContent {
                        withAnimation(.spring(response: 0.5)) {
                            showFullContent.toggle()
                        }
                    } else {
                        // Debug: Print the URL being opened
                        if let sourceURL = article.sourceURL {
                            print("🔗 Opening WebView with URL: \(sourceURL)")
                            showWebView = true
                        } else {
                            print("❌ No source URL available for article: \(article.title)")
                        }
                    }
                }
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.green)
            }
            
            // Metadata
            HStack(spacing: 12) {
                Text("\(article.readTime) min read")
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.6))
                
                Text("•")
                    .foregroundColor(.white.opacity(0.6))
                
                Text("\(article.likesCount) likes")
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.6))
                
                Text("•")
                    .foregroundColor(.white.opacity(0.6))
                
                Text(article.publishDate, style: .date)
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.6))
            }
        }
    }
    
    private var actionButtons: some View {
        VStack(spacing: 24) {
            // Like Button - Updates article model and provides haptic feedback
            ActionButtonView(
                icon: isLiked ? "heart.fill" : "heart",
                count: likes,
                isActive: isLiked,
                activeColor: .red
            ) {
                withAnimation(.spring(response: 0.3)) {
                    isLiked.toggle()
                    likes += isLiked ? 1 : -1
                }
                
                // Haptic feedback
                enhancedHapticFeedback(for: "like")
                
                // Save like state to UserDefaults
                saveLikeState()
            }
            
            // Comment Button - Separate functionality (placeholder for now)
            ActionButtonView(
                icon: "message",
                count: 0,
                isActive: false,
                activeColor: .white
            ) {
                // Comment action - placeholder for future implementation
                let impactFeedback = UIImpactFeedbackGenerator(style: .light)
                impactFeedback.impactOccurred()
                
                // You can add comment functionality here later
                // For example: show comment sheet, navigate to comments, etc.
            }
            
            // Bookmark Button - Saves to UserDefaults and provides haptic feedback
            ActionButtonView(
                icon: isBookmarked ? "bookmark.fill" : "bookmark",
                count: nil,
                isActive: isBookmarked,
                activeColor: .yellow
            ) {
                withAnimation(.spring(response: 0.3)) {
                    isBookmarked.toggle()
                }
                
                // Haptic feedback
                enhancedHapticFeedback(for: "bookmark")
                
                // Save bookmark state to UserDefaults
                saveBookmarkState()
            }
            
            // Share Button - Uses UIActivityViewController for sharing
            ActionButtonView(
                icon: "arrowshape.turn.up.right",
                count: nil,
                isActive: false,
                activeColor: .white
            ) {
                // Haptic feedback
                enhancedHapticFeedback(for: "share")
                
                // Share the article
                shareArticle()
            }
        }
    }
    
    // MARK: - Helper Functions
    
    private func enhancedHapticFeedback(for action: String) {
        switch action {
        case "like":
            let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
            impactFeedback.impactOccurred()
            
            // Success haptic for like
            let notificationFeedback = UINotificationFeedbackGenerator()
            notificationFeedback.notificationOccurred(.success)
            
        case "bookmark":
            let impactFeedback = UIImpactFeedbackGenerator(style: .light)
            impactFeedback.impactOccurred()
            
        case "share":
            let impactFeedback = UIImpactFeedbackGenerator(style: .rigid)
            impactFeedback.impactOccurred()
            
        default:
            break
        }
    }
    
    private func saveBookmarkState() {
        let key = "bookmark_\(article.id.uuidString)"
        UserDefaults.standard.set(isBookmarked, forKey: key)
    }
    
    private func loadBookmarkState() {
        let key = "bookmark_\(article.id.uuidString)"
        isBookmarked = UserDefaults.standard.bool(forKey: key)
    }
    
    private func saveLikeState() {
        let likeKey = "like_\(article.id.uuidString)"
        let countKey = "likeCount_\(article.id.uuidString)"
        UserDefaults.standard.set(isLiked, forKey: likeKey)
        UserDefaults.standard.set(likes, forKey: countKey)
    }
    
    private func loadLikeState() {
        let likeKey = "like_\(article.id.uuidString)"
        let countKey = "likeCount_\(article.id.uuidString)"
        isLiked = UserDefaults.standard.bool(forKey: likeKey)
        likes = UserDefaults.standard.integer(forKey: countKey)
    }
    
    private func shareArticle() {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first else { return }
        
        let shareText = """
        \(article.title)
        
        \(String(article.content.prefix(100)))...
        
        Read more: \(article.sourceURL ?? "")
        """
        
        let activityViewController = UIActivityViewController(
            activityItems: [shareText],
            applicationActivities: nil
        )
        
        // Present the share sheet
        if let rootViewController = window.rootViewController {
            rootViewController.present(activityViewController, animated: true)
        }
    }
}
