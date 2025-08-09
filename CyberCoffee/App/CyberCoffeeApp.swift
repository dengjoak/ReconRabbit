//
//  CyberCoffeeApp.swift
//  CyberCoffee
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

@main
struct CyberCoffeeApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark) // Force dark mode
                .onAppear {
                    setupAppAppearance()
                }
        }
    }
    
    private func setupAppAppearance() {
        // Configure global app appearance
        
        // Hide navigation bars globally
        UINavigationBar.appearance().isHidden = true
        
        // Configure scroll view appearance
        UIScrollView.appearance().showsVerticalScrollIndicator = false
        UIScrollView.appearance().showsHorizontalScrollIndicator = false
        
        // Configure haptic feedback settings
        configureHaptics()
        
        // Set app-wide text selection color
        UITextView.appearance().tintColor = UIColor.cyan
        UITextField.appearance().tintColor = UIColor.cyan
        
        // Configure status bar style (iOS 13+ method)
        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let window = windowScene.windows.first {
            window.overrideUserInterfaceStyle = .dark
        }
    }
    
    private func configureHaptics() {
        // Prepare haptic feedback generators for better performance
        let _ = UIImpactFeedbackGenerator(style: .light)
        let _ = UIImpactFeedbackGenerator(style: .medium)
        let _ = UIImpactFeedbackGenerator(style: .heavy)
        let _ = UISelectionFeedbackGenerator()
        let _ = UINotificationFeedbackGenerator()
    }
}

// MARK: - App Lifecycle Extensions
extension CyberCoffeeApp {
    // Handle app state changes if needed
    private func handleAppStateChange() {
        // Add any app lifecycle handling here
        // For example: pause animations when app goes to background
    }
}

// MARK: - Global App Settings
struct AppSettings {
    static let animationDuration: Double = 0.3
    static let typewriterSpeed: Double = 0.02
    static let hapticFeedbackEnabled: Bool = true
    static let autoPlayAnimations: Bool = true
}

// MARK: - Status Bar Configuration
extension CyberCoffeeApp {
    // For iOS 14+ status bar control
    private func configureStatusBar() {
        // Status bar will automatically be light content due to dark mode
        // No manual configuration needed with preferredColorScheme(.dark)
    }
}
