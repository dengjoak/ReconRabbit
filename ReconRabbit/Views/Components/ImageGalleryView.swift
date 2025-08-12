//
//  ImageGalleryView.swift
//  ReconRabbit
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct ImageGalleryView: View {
    @State private var selectedImageIndex = 0
    @State private var isAnimating = false
    
    let images = [
        ("reconrabbit-main", "Main ReconRabbit"),
        ("reconrabbit-icon", "ReconRabbit Icon"),
        ("1024", "App Icon 1024"),
        ("180", "App Icon 180"),
        ("120", "App Icon 120"),
        ("87", "App Icon 87"),
        ("80", "App Icon 80"),
        ("60", "App Icon 60"),
        ("58", "App Icon 58"),
        ("57", "App Icon 57"),
        ("40", "App Icon 40"),
        ("29", "App Icon 29")
    ]
    
    var body: some View {
        VStack(spacing: 20) {
            // Title
            Text("ReconRabbit Image Gallery")
                .font(.system(size: 24, weight: .bold, design: .monospaced))
                .foregroundColor(.white)
                .padding(.top, 20)
            
            // Main image display
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color.black.opacity(0.3))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(
                                LinearGradient(
                                    colors: [.blue.opacity(0.6), .purple.opacity(0.6)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2
                            )
                    )
                
                VStack(spacing: 16) {
                    Image(images[selectedImageIndex].0)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(height: 200)
                        .scaleEffect(isAnimating ? 1.05 : 1.0)
                        .animation(.easeInOut(duration: 2).repeatForever(autoreverses: true), value: isAnimating)
                    
                    Text(images[selectedImageIndex].1)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)
                }
                .padding(20)
            }
            .frame(height: 280)
            .padding(.horizontal, 20)
            
            // Thumbnail grid
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 12), count: 4), spacing: 12) {
                ForEach(Array(images.enumerated()), id: \.offset) { index, image in
                    Button(action: {
                        withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                            selectedImageIndex = index
                        }
                    }) {
                        Image(image.0)
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 60, height: 60)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(
                                        selectedImageIndex == index ? Color.blue : Color.clear,
                                        lineWidth: 3
                                    )
                            )
                            .scaleEffect(selectedImageIndex == index ? 1.1 : 1.0)
                            .animation(.spring(response: 0.3), value: selectedImageIndex)
                    }
                }
            }
            .padding(.horizontal, 20)
            
            // Navigation buttons
            HStack(spacing: 20) {
                Button(action: {
                    withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                        selectedImageIndex = (selectedImageIndex - 1 + images.count) % images.count
                    }
                }) {
                    HStack(spacing: 8) {
                        Image(systemName: "chevron.left")
                        Text("Previous")
                    }
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.blue.opacity(0.3))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.blue.opacity(0.6), lineWidth: 1)
                            )
                    )
                }
                
                Button(action: {
                    withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                        selectedImageIndex = (selectedImageIndex + 1) % images.count
                    }
                }) {
                    HStack(spacing: 8) {
                        Text("Next")
                        Image(systemName: "chevron.right")
                    }
                    .font(.system(size: 16, weight: .medium))
                    .foregroundColor(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.blue.opacity(0.3))
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color.blue.opacity(0.6), lineWidth: 1)
                            )
                    )
                }
            }
            .padding(.bottom, 20)
        }
        .background(
            LinearGradient(
                colors: [
                    Color.black,
                    Color.blue.opacity(0.1),
                    Color.purple.opacity(0.05),
                    Color.black
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        .onAppear {
            isAnimating = true
        }
    }
}

#Preview {
    ImageGalleryView()
        .preferredColorScheme(.dark)
}
