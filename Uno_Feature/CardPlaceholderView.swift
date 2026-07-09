//
//  CardPlaceholderView.swift
//  Uno_Feature
//
//  Created by Shaun Sheffey on 6/10/26.
//

import SwiftUI

import SwiftUI

struct CardPlaceholderView: View {
    let card: CreditCard
    
    // Dynamically assign premium gradients based on the bank issuer
    var cardGradient: LinearGradient {
        switch card.issuer.lowercased() {
        case let x where x.contains("american express") || x.contains("amex"):
            return LinearGradient(gradient: Gradient(colors: [Color(white: 0.85), Color(white: 0.65)]), startPoint: .topLeading, endPoint: .bottomTrailing)
        case let x where x.contains("chase"):
            return LinearGradient(gradient: Gradient(colors: [Color(red: 0.05, green: 0.2, blue: 0.45), Color(red: 0.02, green: 0.1, blue: 0.25)]), startPoint: .topLeading, endPoint: .bottomTrailing)
        case let x where x.contains("bank of america") || x.contains("boa"):
            return LinearGradient(gradient: Gradient(colors: [Color(red: 0.85, green: 0.1, blue: 0.2), Color(red: 0.5, green: 0.05, blue: 0.1)]), startPoint: .topLeading, endPoint: .bottomTrailing)
        case let x where x.contains("capital one"):
            return LinearGradient(gradient: Gradient(colors: [Color(red: 0.08, green: 0.18, blue: 0.27), Color(red: 0.15, green: 0.3, blue: 0.45)]), startPoint: .topLeading, endPoint: .bottomTrailing)
        case let x where x.contains("discover"):
            return LinearGradient(gradient: Gradient(colors: [Color(red: 0.9, green: 0.45, blue: 0.1), Color(red: 0.6, green: 0.2, blue: 0.05)]), startPoint: .topLeading, endPoint: .bottomTrailing)
        case let x where x.contains("bilt"):
            return LinearGradient(gradient: Gradient(colors: [Color(white: 0.15), Color(white: 0.02)]), startPoint: .topLeading, endPoint: .bottomTrailing)
        default:
            // Sleek baseline steel-gray gradient for miscellaneous banks
            return LinearGradient(gradient: Gradient(colors: [Color(white: 0.35), Color(white: 0.15)]), startPoint: .topLeading, endPoint: .bottomTrailing)
        }
    }
    
    var body: some View {
        RoundedRectangle(cornerRadius: 16)
            .fill(cardGradient)
            .frame(height: 200)
            .overlay(
                ZStack(alignment: .topLeading) {
                    // Top Bar: Issuer Label & Payment Network Symbol Mock
                    HStack(alignment: .top) {
                        Text(card.issuer.uppercased())
                            .font(.system(size: 13, weight: .bold, design: .monospaced))
                            .tracking(2)
                            .foregroundColor(card.issuer.contains("American Express") ? .black.opacity(0.8) : .white.opacity(0.9))
                        
                        Spacer()
                        
                        Image(systemName: "creditcard.fill")
                            .font(.system(size: 18))
                            .foregroundColor(card.issuer.contains("American Express") ? .black.opacity(0.3) : .white.opacity(0.4))
                    }
                    .padding([.top, .horizontal], 20)
                    
                    // Center Block: Generic EMV Chip & Contactless Indicator
                    HStack(spacing: 12) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(card.issuer.contains("American Express") ? Color.black.opacity(0.15) : Color.white.opacity(0.25))
                            .frame(width: 32, height: 24)
                        
                        Image(systemName: "wave.3.right")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(card.issuer.contains("American Express") ? .black.opacity(0.3) : .white.opacity(0.5))
                    }
                    .padding(.top, 70)
                    .padding(.leading, 20)
                    
                    // Bottom Bar: Card Product Line Identifier
                    VStack(alignment: .leading, spacing: 4) {
                        Spacer()
                        Text(card.name)
                            .font(.system(size: 14, weight: .semibold, design: .rounded))
                            .foregroundColor(card.issuer.contains("American Express") ? .black.opacity(0.8) : .white.opacity(0.9))
                            .lineLimit(1)
                            .padding([.bottom, .horizontal], 20)
                    }
                }
            )
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        CardPlaceholderView(
            card: CreditCard(
                name: "Chase Sapphire Reserve",
                issuer: "Chase",
                imageName: "chase_sapphire_reserve",
                rewardsSummary: "3X travel & dining points"
            )
        )
        .padding()
    }
}
