//small change
import SwiftUI

struct ContentView: View {
    @StateObject private var feedViewModel = FeedViewModel()
    
    var body: some View {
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
