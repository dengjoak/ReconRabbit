//
//  HeaderView.swift
//  CyberCoffee
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        HStack {
            // Logo and tagline
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 8) {
                    Text("CYBERCOFFEE")
                        .font(.system(size: 20, weight: .bold, design: .monospaced))
                        .foregroundColor(.white)
                    
                    Image(systemName: "cup.and.saucer.fill")
                        .font(.system(size: 14))
                        .foregroundColor(.orange)
                }
                
                Text("Brewing Awareness, One Threat at a Time")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            // Search icon
            Button(action: {
                // Search action
            }) {
                Image(systemName: "magnifyingglass")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundColor(.white)
            }
        }
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 12)
        .background(Color.black.opacity(0.3))
    }
}
