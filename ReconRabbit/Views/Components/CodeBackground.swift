//
//  CodeBackground.swift
//  ReconRabbit
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct CodeBackground: View {
    @State private var animationOffset: CGFloat = 0
    @State private var opacity: Double = 0.6
    @State private var colorPhase: Double = 0
    
    let codeLines = [
        "function validateInput(data) {",
        "  if (!data || data.length === 0) {",
        "    throw new Error('Invalid input');",
        "  }",
        "  return encrypt(data);",
        "}",
        "",
        "const cybersecurity = {",
        "  threats: ['malware', 'phishing', 'ransomware'],",
        "  protection: function() {",
        "    return this.threats.map(t => secure(t));",
        "  }",
        "};",
        "",
        "class SecurityProtocol {",
        "  constructor(level) {",
        "    this.level = level;",
        "    this.encrypted = true;",
        "  }",
        "",
        "  authenticate() {",
        "    return crypto.randomBytes(32);",
        "  }",
        "}",
        "",
        "// Vulnerability scanner",
        "async function scanForThreats() {",
        "  const results = await detector.scan();",
        "  return results.filter(r => r.severity > 7);",
        "}",
        "",
        "export default {",
        "  encrypt, decrypt, validate",
        "};"
    ]
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Dark gradient background
                LinearGradient(
                    colors: [
                        Color.black,
                        Color.blue.opacity(0.1 + 0.05 * sin(colorPhase)),
                        Color.purple.opacity(0.05 + 0.03 * cos(colorPhase)),
                        Color.black
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                
                // Subtle background images
                ZStack {
                                    // ReconRabbit icon as subtle background element
                Image("reconrabbit-icon")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 200, height: 200)
                        .opacity(0.03)
                        .offset(x: geometry.size.width * 0.3, y: geometry.size.height * 0.2)
                        .rotationEffect(.degrees(15))
                    
                                    // Main reconrabbit image as another background element
                Image("reconrabbit-main")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 300, height: 300)
                        .opacity(0.02)
                        .offset(x: -geometry.size.width * 0.25, y: -geometry.size.height * 0.15)
                        .rotationEffect(.degrees(-10))
                }
                
                // Animated code lines
                VStack(alignment: .leading, spacing: 2) {
                    ForEach(Array(codeLines.enumerated()), id: \.offset) { index, line in
                        HStack {
                            Text(String(format: "%3d", index + 1))
                                .font(.system(size: 12, design: .monospaced))
                                .foregroundColor(.gray.opacity(0.5))
                                .frame(width: 30)
                            
                            Text(line)
                                .font(.system(size: 12, design: .monospaced))
                                .foregroundColor(colorForLine(line))
                                .opacity(opacity)
                            
                            Spacer()
                        }
                        .offset(x: animationOffset)
                    }
                    Spacer()
                }
                .padding(.leading, 20)
                .padding(.top, 50)
                
                // Blur effect overlay
                Rectangle()
                    .fill(Color.black.opacity(0.3))
                    .blur(radius: 1)
            }
        }
        .onAppear {
            startAnimation()
        }
    }
    
    private func colorForLine(_ line: String) -> Color {
        if line.contains("function") || line.contains("class") || line.contains("async") {
            return .blue.opacity(0.8)
        } else if line.contains("const") || line.contains("let") || line.contains("var") {
            return .green.opacity(0.8)
        } else if line.contains("//") {
            return .gray.opacity(0.6)
        } else if line.contains("'") || line.contains("\"") {
            return .yellow.opacity(0.8)
        } else if line.contains("{") || line.contains("}") {
            return .cyan.opacity(0.8)
        } else {
            return .white.opacity(0.7)
        }
    }
    
    private func startAnimation() {
        withAnimation(.linear(duration: 20).repeatForever(autoreverses: false)) {
            animationOffset = -100
        }
        
        withAnimation(.easeInOut(duration: 2).repeatForever(autoreverses: true)) {
            opacity = 0.3
        }
        
        withAnimation(.linear(duration: 8).repeatForever(autoreverses: false)) {
            colorPhase = .pi * 2
        }
    }
}
