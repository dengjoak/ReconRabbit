//
//  HeaderView.swift
//  ReconRabbit
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct HeaderView: View {
    @State private var showImageGallery = false
    
    var body: some View {
        ZStack {
            // Subtle background image - will be updated with ReconRabbit logo
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.blue.opacity(0.1),
                            Color.purple.opacity(0.05),
                            Color.clear
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 200, height: 200)
                .opacity(0.3)
                .offset(x: -50, y: -20)
            
            HStack {
                // Logo and title
                HStack(spacing: 12) {
                    // ReconRabbit logo
                    Image("reconrabbit-icon") // Replace with your actual icon
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 32, height: 32)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("RECONRABBIT")
                            .font(.system(size: 20, weight: .bold, design: .monospaced))
                            .foregroundColor(.white)
                        
                        Text("Down the threat rabbit hole")
                            .font(.system(size: 12, weight: .medium, design: .monospaced))
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                
                Spacer()
                
                // Right side buttons
                HStack(spacing: 16) {
                    // Image gallery button
                    Button(action: {
                        showImageGallery = true
                    }) {
                        Image(systemName: "photo.on.rectangle")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.white)
                    }
                    
                    // Search button
                    Button(action: {
                        // Search functionality
                    }) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.white)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 16)
        }
        .sheet(isPresented: $showImageGallery) {
            ImageGalleryView()
        }
    }
}
