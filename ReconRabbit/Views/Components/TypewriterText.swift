//
//  TypewriterText.swift
//  ReconRabbit
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct TypewriterText: View {
    let text: String
    let font: Font
    let color: Color
    let typingSpeed: Double
    
    @State private var displayedText = ""
    @State private var currentIndex = 0
    @State private var showCursor = true
    @State private var timer: Timer?
    
    init(text: String, font: Font = .body, color: Color = .primary, typingSpeed: Double = 0.03) {
        self.text = text
        self.font = font
        self.color = color
        self.typingSpeed = typingSpeed
    }
    
    var body: some View {
        HStack(alignment: .top, spacing: 0) {
            Text(displayedText)
                .font(font)
                .foregroundColor(color)
                .multilineTextAlignment(.leading)
            
            // Blinking cursor
            if currentIndex < text.count {
                Text("|")
                    .font(font)
                    .foregroundColor(color)
                    .opacity(showCursor ? 1 : 0)
                    .shadow(color: color, radius: 2, x: 0, y: 0)
                    .animation(.easeInOut(duration: 0.5).repeatForever(), value: showCursor)
            }
        }
        .onAppear {
            startTypewriterAnimation()
            startCursorAnimation()
        }
        .onDisappear {
            stopAnimation()
        }
    }
    
    private func startTypewriterAnimation() {
        displayedText = ""
        currentIndex = 0
        
        timer = Timer.scheduledTimer(withTimeInterval: typingSpeed, repeats: true) { timer in
            if currentIndex < text.count {
                let index = text.index(text.startIndex, offsetBy: currentIndex)
                displayedText += String(text[index])
                currentIndex += 1
            } else {
                timer.invalidate()
            }
        }
    }
    
    private func startCursorAnimation() {
        withAnimation(.easeInOut(duration: 0.5).repeatForever()) {
            showCursor.toggle()
        }
    }
    
    private func stopAnimation() {
        timer?.invalidate()
        timer = nil
    }
}
