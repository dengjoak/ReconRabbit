//
//  ArticleCardView.swift
//  CyberCoffee
//
//  Created by Deng Wuor Joak on 09/08/2025.
//


import SwiftUI
import UIKit

struct ArticleCardView: View {
    let article: Article
    let geometry: GeometryProxy
    let isCurrentCard: Bool
    
    // Removed showFullContent - Read More always opens WebView
    @State private var isLiked = false
    @State private var isBookmarked = false
    @State private var likes: Int = 0
    @State private var hasAnimated = false
    // Removed showWebView - using inline WebView only
    @State private var isReadingArticle = false // Add state for in-app reading
    @State private var articleImage: UIImage? = nil
    @State private var isLoadingImage = false
    
    var body: some View {
        ZStack {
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
                        .padding(.top, 60)
                        .padding(.bottom, 16)
                        
                        // WebView
                        WebView(url: url)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(.white.opacity(0.1), lineWidth: 1)
                            )
                            .padding(.horizontal, 20)
                            .padding(.bottom, 40)
                            .onAppear {
                                print("🌐 WebView loading URL: \(sourceUrl)")
                            }
                    }
                    .background(backgroundView)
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
                                        .stroke(.white.opacity(0.2), lineWidth: 1)
                                )
                        )
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(backgroundView)
                }
            } else {
                // Show normal article card
                articleCardView
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            if isCurrentCard && !hasAnimated {
                hasAnimated = true
            }
            // Initialize with default values since new model doesn't have these properties
            likes = 0
            isLiked = false
            isBookmarked = false
            
            // Load bookmark and like states from UserDefaults
            loadBookmarkState()
            loadLikeState()
            
            // Fetch image for the article
            Task {
                await fetchArticleImage()
            }
        }
        .scaleEffect(isLiked ? 1.02 : 1.0)
        .animation(.spring(response: 0.6, dampingFraction: 0.8), value: isLiked)
        // Removed sheet WebView - using inline WebView only
    }
    
    // MARK: - Article Card View
    private var articleCardView: some View {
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
                    
                    // Main image - using fallback since new model doesn't have imageURL
                    fallbackImage
                        .padding(.top, 20)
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
    }
    
    // Removed articleWebView - using inline WebView directly
    

    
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
            if let image = articleImage {
                // Display the fetched image
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: geometry.size.width * 0.9, height: geometry.size.height * 0.4)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(
                        // Add a dark overlay to ensure text readability
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.black.opacity(0.3))
                    )
            } else if isLoadingImage {
                // Loading state
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.blue.opacity(0.6),
                                Color.purple.opacity(0.4)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: geometry.size.width * 0.9, height: geometry.size.height * 0.4)
                    .overlay(
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            .scaleEffect(1.5)
                    )
            } else {
                // Fallback with gradient background
                RoundedRectangle(cornerRadius: 12)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color.blue.opacity(0.8),
                                Color.purple.opacity(0.6),
                                Color.blue.opacity(0.4)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: geometry.size.width * 0.9, height: geometry.size.height * 0.4)
            }
            
            // Overlay content
            VStack(spacing: 8) {
                if articleImage == nil && !isLoadingImage {
                    // Random app icon (using SF Symbol) - only show when no image
                    Image(systemName: getRandomAppIcon())
                        .font(.system(size: 60))
                        .foregroundColor(.white)
                    
                    Text(getRandomAppName())
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white.opacity(0.9))
                    
                    Text("Article Source")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white.opacity(0.7))
                }
            }
        }
        .frame(width: geometry.size.width * 0.9, height: geometry.size.height * 0.4)
        .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
    }
    
    private var articleContent: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Author info section removed - no more "via" tags
            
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
            
            // Content - Always show truncated content
            VStack(alignment: .leading, spacing: 8) {
                if let content = article.content {
                    Text(content)
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white.opacity(0.9))
                        .lineLimit(4)
                        .multilineTextAlignment(.leading)
                }
                
                // Read More Button - Always opens WebView
                Button("Read more") {
                    // Always open the real article in-app
                    if let sourceURL = article.sourceUrl, !sourceURL.isEmpty {
                        print("🔗 Opening article in-app with URL: \(sourceURL)")
                        withAnimation(.spring(response: 0.5)) {
                            isReadingArticle = true
                        }
                    } else {
                        print("❌ No source URL available for article: \(article.title)")
                        // Show alert or handle error
                    }
                }
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.green)
            }
            
            // Metadata
            HStack(spacing: 12) {
                Text("2 min read")
                    .font(.system(size: 12))
                    .foregroundColor(.white.opacity(0.6))
                
                Text("•")
                    .foregroundColor(.white.opacity(0.6))
                
                Text("\(likes) likes")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.white.opacity(0.8))
                
                Text("•")
                    .foregroundColor(.white.opacity(0.6))
                
                if let publishedAt = article.publishedAt {
                    Text(publishedAt, style: .date)
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.6))
                } else {
                    Text(article.createdAt, style: .date)
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.6))
                }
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
        let key = "bookmark_\(article.id)"
        UserDefaults.standard.set(isBookmarked, forKey: key)
    }
    
    private func loadBookmarkState() {
        let key = "bookmark_\(article.id)"
        isBookmarked = UserDefaults.standard.bool(forKey: key)
    }
    
    private func saveLikeState() {
        let likeKey = "like_\(article.id)"
        let countKey = "likeCount_\(article.id)"
        UserDefaults.standard.set(isLiked, forKey: likeKey)
        UserDefaults.standard.set(likes, forKey: countKey)
    }
    
    private func loadLikeState() {
        let likeKey = "like_\(article.id)"
        let countKey = "likeCount_\(article.id)"
        isLiked = UserDefaults.standard.bool(forKey: likeKey)
        likes = UserDefaults.standard.integer(forKey: countKey)
    }
    
    private func shareArticle() {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
              let window = windowScene.windows.first else { return }
        
        let shareText = """
        \(article.title)
        
        \(article.content?.prefix(100) ?? "Read more about this cybersecurity topic...")
        
        Read the full article on \(getRandomAppName())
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
    
    // MARK: - Random App Generation
    
    private func getRandomAppIcon() -> String {
        let appIcons = [
            "app.badge", "app.badge.checkmark", "app.badge.plus", "app.badge.minus",
            "app.fill", "app.dashed", "app.clipboard", "app.clipboard.fill",
            "square.and.arrow.up", "square.and.arrow.down", "arrow.left", "arrow.right",
            "network", "wifi", "antenna.radiowaves.left.and.right", "antenna.radiowaves.left.and.right.circle",
            "shield", "shield.fill", "lock", "lock.fill", "key", "key.fill",
            "eye", "eye.fill", "eye.slash", "eye.slash.fill",
            "magnifyingglass", "magnifyingglass.circle", "magnifyingglass.circle.fill",
            "gear", "gearshape", "gearshape.fill", "gearshape.2", "gearshape.2.fill"
        ]
        return appIcons.randomElement() ?? "app.badge"
    }
    
    private func getRandomAppName() -> String {
        let appNames = [
            "SecurityScan", "CyberGuard", "NetShield", "DataVault", "SecureNet",
            "PrivacyPro", "FirewallX", "EncryptMe", "SafeZone", "Guardian",
            "SecureLink", "CyberSafe", "NetWatch", "DataGuard", "PrivacyShield",
            "FirewallPro", "EncryptPro", "SafeNet", "GuardianX", "SecureZone",
            "CyberWatch", "NetGuard", "DataSafe", "PrivacyNet", "FirewallZone",
            "EncryptZone", "SafeGuard", "GuardianPro", "SecureWatch", "CyberZone"
        ]
        return appNames.randomElement() ?? "SecurityApp"
    }
    
    private func fetchArticleImage() async {
        // Don't fetch if we already have an image
        guard articleImage == nil else { return }
        
        await MainActor.run {
            isLoadingImage = true
        }
        
        // Fetch image from ImageService
        let image = await ImageService.shared.fetchImageForArticle(article)
        
        await MainActor.run {
            isLoadingImage = false
            articleImage = image
        }
    }
}
