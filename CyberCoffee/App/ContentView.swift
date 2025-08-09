//small change
import SwiftUI

struct ContentView: View {
    @StateObject private var feedViewModel = FeedViewModel()
    @AppStorage("hasSeenWelcome") private var hasSeenWelcome = false
    @State private var showWelcome = false
    
    var body: some View {
        ZStack {
            if !hasSeenWelcome || showWelcome {
                WelcomeView()
                    .transition(.opacity)
                    .onAppear {
                        // Auto-dismiss welcome after 5 seconds
                        DispatchQueue.main.asyncAfter(deadline: .now() + 5) {
                            withAnimation(.easeInOut(duration: 1)) {
                                hasSeenWelcome = true
                                showWelcome = false
                            }
                        }
                    }
            } else {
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
                .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 1), value: hasSeenWelcome)
        .animation(.easeInOut(duration: 1), value: showWelcome)
    }
}
