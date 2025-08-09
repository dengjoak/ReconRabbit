//
//  HeaderView.swift
//  CyberCoffee
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct HeaderView: View {
    @State private var showGallery = false
    
    var body: some View {
        ZStack {
            // Subtle background image
            Image("cybercoffee-icon")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 100, height: 100)
                .opacity(0.05)
                .offset(x: 50, y: -10)
            
            HStack {
                // Logo and tagline
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 8) {
                        Text("CYBERCOFFEE")
                            .font(.system(size: 20, weight: .bold, design: .monospaced))
                            .foregroundColor(.white)
                        
                        Image("cybercoffee-icon")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 20, height: 20)
                            .foregroundColor(.orange)
                    }
                    
                    Text("Brewing Awareness, One Threat at a Time")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.gray)
                }
                
                Spacer()
                
                // Action buttons
                HStack(spacing: 16) {
                    // Gallery button
                    Button(action: {
                        showGallery = true
                    }) {
                        Image("cybercoffee-icon")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 20, height: 20)
                            .foregroundColor(.blue)
                    }
                    
                    // Search icon
                    Button(action: {
                        // Search action
                    }) {
                        Image(systemName: "magnifyingglass")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.white)
                    }
                }
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 12)
        .background(
            Color.black.opacity(0.3)
                .overlay(
                    // Add subtle gradient overlay
                    LinearGradient(
                        colors: [
                            Color.blue.opacity(0.1),
                            Color.clear,
                            Color.purple.opacity(0.05)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .sheet(isPresented: $showGallery) {
            ImageGalleryView()
                .preferredColorScheme(.dark)
        }
    }
}
