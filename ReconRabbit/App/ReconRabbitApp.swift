//
//  ReconRabbitApp.swift
//  ReconRabbit
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

@main
struct ReconRabbitApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

// MARK: - App Lifecycle Extensions
extension ReconRabbitApp {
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
extension ReconRabbitApp {
    // For iOS 14+ status bar control
    private func configureStatusBar() {
        // Status bar will automatically be light content due to dark mode
        // No manual configuration needed with preferredColorScheme(.dark)
    }
}
