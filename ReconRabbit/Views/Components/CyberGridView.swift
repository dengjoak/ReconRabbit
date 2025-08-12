import SwiftUI

// MARK: - Cyber Grid Background
struct CyberGridView: View {
    @State private var animationOffset: CGFloat = 0
    @State private var iconOpacity: Double = 0.1
    
    var body: some View {
        ZStack {
            // Main grid
            Canvas { context, size in
                let spacing: CGFloat = 30
                
                // Vertical lines
                for x in stride(from: -spacing + animationOffset, through: size.width + spacing, by: spacing) {
                    context.stroke(
                        Path { path in
                            path.move(to: CGPoint(x: x, y: 0))
                            path.addLine(to: CGPoint(x: x, y: size.height))
                        },
                        with: .color(.cyan.opacity(0.15)),
                        lineWidth: 1
                    )
                }
                
                // Horizontal lines
                for y in stride(from: 0, through: size.height, by: spacing) {
                    context.stroke(
                        Path { path in
                            path.move(to: CGPoint(x: 0, y: y))
                            path.addLine(to: CGPoint(x: size.width, y: y))
                        },
                        with: .color(.cyan.opacity(0.1)),
                        lineWidth: 0.5
                    )
                }
            }
            
            // Subtle floating reconrabbit icons
            ForEach(0..<3, id: \.self) { index in
                Image("reconrabbit-icon")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 40, height: 40)
                    .opacity(iconOpacity)
                    .offset(
                        x: CGFloat(index * 120) + animationOffset * 0.5,
                        y: CGFloat(index * 80) + sin(animationOffset * 0.1) * 20
                    )
                    .rotationEffect(.degrees(Double(index) * 45 + animationOffset * 0.5))
            }
        }
        .onAppear {
            withAnimation(.linear(duration: 15).repeatForever(autoreverses: false)) {
                animationOffset = 30
            }
            
            withAnimation(.easeInOut(duration: 3).repeatForever(autoreverses: true)) {
                iconOpacity = 0.05
            }
        }
    }
}

