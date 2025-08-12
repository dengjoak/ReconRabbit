//
//  TikTokScrollView.swift
//  ReconRabbit
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct TikTokScrollView: View {
    let articles: [Article]
    @State private var currentIndex = 0
    
    var body: some View {
        GeometryReader { geometry in
            ScrollViewReader { proxy in
                ScrollView(.vertical, showsIndicators: false) {
                    LazyVStack(spacing: 0) {
                        ForEach(Array(articles.enumerated()), id: \.element.id) { index, article in
                            ArticleCardView(
                                article: article,
                                geometry: geometry,
                                isCurrentCard: index == currentIndex
                            )
                            .frame(
                                width: geometry.size.width,
                                height: geometry.size.height
                            )
                            .id(index)
                            .transition(.asymmetric(
                                insertion: .move(edge: .bottom).combined(with: .opacity),
                                removal: .move(edge: .top).combined(with: .opacity)
                            ))
                        }
                    }
                }
                .scrollTargetLayout()
                .scrollTargetBehavior(.paging)
                .scrollPosition(id: .constant(currentIndex))
                .animation(.spring(response: 0.8, dampingFraction: 0.9), value: currentIndex)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .onChange(of: currentIndex) { _, newValue in
                    let impactFeedback = UIImpactFeedbackGenerator(style: .light)
                    impactFeedback.impactOccurred()
                }
            }
        }
        .ignoresSafeArea(.all)
    }
}
