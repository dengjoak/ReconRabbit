//
//  WelcomeView.swift
//  CyberCoffee
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct WelcomeView: View {
    @State private var isAnimating = false
    @State private var showContent = false
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                colors: [
                    Color.black,
                    Color.blue.opacity(0.2),
                    Color.purple.opacity(0.1),
                    Color.black
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea(.all)
            
            // Subtle grid overlay
            CyberGridView()
                .opacity(0.3)
            
            VStack(spacing: 30) {
                Spacer()
                
                // Main logo and title
                VStack(spacing: 20) {
                    Image("cybercoffee")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 200, height: 200)
                        .scaleEffect(isAnimating ? 1.1 : 1.0)
                        .shadow(color: .blue.opacity(0.5), radius: 20, x: 0, y: 10)
                    
                    VStack(spacing: 8) {
                        Text("CYBERCOFFEE")
                            .font(.system(size: 32, weight: .bold, design: .monospaced))
                            .foregroundColor(.white)
                            .opacity(showContent ? 1 : 0)
                            .offset(y: showContent ? 0 : 20)
                        
                        Text("Brewing Awareness, One Threat at a Time")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.gray)
                            .opacity(showContent ? 1 : 0)
                            .offset(y: showContent ? 0 : 20)
                    }
                }
                
                // App Icons Showcase
                VStack(spacing: 16) {
                    Text("App Icons")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white.opacity(0.9))
                        .opacity(showContent ? 1 : 0)
                        .offset(y: showContent ? 0 : 20)
                    
                    HStack(spacing: 20) {
                        // Main app icon
                        VStack(spacing: 8) {
                            Image("cybercoffee-icon")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 60, height: 60)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.blue.opacity(0.6), lineWidth: 2)
                                )
                                .shadow(color: .blue.opacity(0.3), radius: 8, x: 0, y: 4)
                                .scaleEffect(isAnimating ? 1.05 : 1.0)
                                .animation(.easeInOut(duration: 2).repeatForever(autoreverses: true).delay(0), value: isAnimating)
                            
                            Text("Main Icon")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.gray)
                        }
                        
                        // App store icon
                        VStack(spacing: 8) {
                            Image("1024")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 60, height: 60)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.purple.opacity(0.6), lineWidth: 2)
                                )
                                .shadow(color: .purple.opacity(0.3), radius: 8, x: 0, y: 4)
                                .scaleEffect(isAnimating ? 1.05 : 1.0)
                                .animation(.easeInOut(duration: 2).repeatForever(autoreverses: true).delay(0.3), value: isAnimating)
                            
                            Text("App Store")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.gray)
                        }
                        
                        // Home screen icon
                        VStack(spacing: 8) {
                            Image("180")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 60, height: 60)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.green.opacity(0.6), lineWidth: 2)
                                )
                                .shadow(color: .green.opacity(0.3), radius: 8, x: 0, y: 4)
                                .scaleEffect(isAnimating ? 1.05 : 1.0)
                                .animation(.easeInOut(duration: 2).repeatForever(autoreverses: true).delay(0.6), value: isAnimating)
                            
                            Text("Home Screen")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(.gray)
                        }
                    }
                    .opacity(showContent ? 1 : 0)
                    .offset(y: showContent ? 0 : 20)
                    
                    // Additional app icons grid
                    VStack(spacing: 12) {
                        Text("All Icon Sizes")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.white.opacity(0.7))
                        
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 6), spacing: 8) {
                            ForEach(["29", "40", "57", "58", "60", "80", "87", "120"], id: \.self) { iconSize in
                                Image(iconSize)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(width: 30, height: 30)
                                    .clipShape(RoundedRectangle(cornerRadius: 6))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 6)
                                            .stroke(Color.white.opacity(0.2), lineWidth: 1)
                                    )
                                    .opacity(showContent ? 1 : 0)
                                    .offset(y: showContent ? 0 : 10)
                                    .animation(.easeOut(duration: 0.8).delay(Double(Array(["29", "40", "57", "58", "60", "80", "87", "120"]).firstIndex(of: iconSize) ?? 0) * 0.1), value: showContent)
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    .opacity(showContent ? 1 : 0)
                    .offset(y: showContent ? 0 : 20)
                }
                
                Spacer()
                
                // Feature highlights
                VStack(spacing: 16) {
                    FeatureRow(icon: "shield.checkered", title: "Cybersecurity News", description: "Stay updated with the latest threats")
                    FeatureRow(icon: "network", title: "Network Security", description: "Learn about network vulnerabilities")
                    FeatureRow(icon: "lock.shield", title: "Privacy Protection", description: "Secure your digital life")
                }
                .opacity(showContent ? 1 : 0)
                .offset(y: showContent ? 0 : 30)
                
                Spacer()
                
                // Get started button
                Button(action: {
                    // Navigate to main content
                }) {
                    HStack(spacing: 12) {
                        Image("cybercoffee-icon")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 24, height: 24)
                        
                        Text("Get Started")
                            .font(.system(size: 18, weight: .semibold))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 16)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(
                                LinearGradient(
                                    colors: [.blue.opacity(0.6), .purple.opacity(0.6)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.white.opacity(0.3), lineWidth: 1)
                            )
                    )
                    .shadow(color: .blue.opacity(0.4), radius: 10, x: 0, y: 5)
                }
                .opacity(showContent ? 1 : 0)
                .offset(y: showContent ? 0 : 20)
                .scaleEffect(isAnimating ? 1.05 : 1.0)
                
                Spacer()
            }
            .padding(.horizontal, 20)
        }
        .onAppear {
            startAnimations()
        }
    }
    
    private func startAnimations() {
        // Start the continuous logo animation
        withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
            isAnimating = true
        }
        
        // Animate content appearance
        withAnimation(.easeOut(duration: 1).delay(0.5)) {
            showContent = true
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.system(size: 20, weight: .medium))
                .foregroundColor(.blue)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                
                Text(description)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
            
            Spacer()
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.white.opacity(0.1), lineWidth: 1)
                )
        )
    }
}

#Preview {
    WelcomeView()
        .preferredColorScheme(.dark)
}
