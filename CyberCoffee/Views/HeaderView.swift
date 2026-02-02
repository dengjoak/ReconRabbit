//
//  HeaderView.swift
//  CyberCoffee
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct HeaderView: View {
    @State private var showImageGallery = false
    
    func testSupabaseConnection() async {
        print("🧪 Testing Supabase connection...")
        do {
            let articles = try await SupabaseConfig.shared.fetchArticles()
            print("✅ Supabase connection successful! Found \(articles.count) articles")
        } catch {
            print("❌ Supabase connection failed: \(error)")
        }
    }
    
    var body: some View {
        ZStack {
            // Subtle background image - will be updated with CyberCoffee logo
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
                    // CyberCoffee logo
                    Image("cybercoffee-icon")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 32, height: 32)
                        .onAppear {
                            print("🖼️ HeaderView: cybercoffee-icon image loaded")
                        }
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text("cybercoffee")
                            .font(.system(size: 20, weight: .bold, design: .monospaced))
                            .foregroundColor(.white)

                        Text("Brewing cybersecurity insights")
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
                    
                    // Test Supabase button
                    Button(action: {
                        Task {
                            await testSupabaseConnection()
                        }
                    }) {
                        Image(systemName: "bolt.fill")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.yellow)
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
