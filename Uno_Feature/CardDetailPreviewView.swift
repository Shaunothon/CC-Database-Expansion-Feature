//
//  CardDetailPreviewView.swift
//  Uno_Feature
//
//  Created by Shaun Sheffey on 6/10/26.
//

import SwiftUI

struct CardDetailPreviewView: View {
    let card: CreditCard
    @Binding var userCards: [CreditCard]
    @Binding var isShowingAddCardSheet: Bool
    @Environment(\.dismiss) var popView
    var selectedCardBinding: Binding<CreditCard?>? = nil
    
    var isDisplayOnly: Bool = false
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 25) {
                // ── Header Navigation ──────────────────────────────────────────
                HStack {
                    Button(action: { popView() }) {
                        Image(systemName: "chevron.left.circle.fill")
                            .font(.title)
                            .foregroundColor(.white.opacity(0.8))
                    }
                    Spacer()
                    
                    Text(isDisplayOnly ? "Card Details" : "Is this your card?")
                        .font(.headline)
                        .foregroundColor(.white)
                    Spacer()
                    Circle().fill(Color.clear).frame(width: 30, height: 30)
                }
                .padding(.top)
                
                Spacer()
                
                // ── CARD IMAGE MULTI-HANDLER ──────────────────────────────────
                Group {
                    if let data = card.cachedImageData, let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                    } else if card.imageName.hasPrefix("http") {
                        AsyncImage(url: URL(string: card.imageName)) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: 200)
                                        .cornerRadius(16)
                                        .clipped()          
                            case .failure:
                                Color(white: 0.2)
                            default:
                                ProgressView().tint(.white)
                            }
                        }
                    } else {
                        CardPlaceholderView(card: card)
                    }
                }
                .frame(height: 200)
                .frame(maxWidth: .infinity)
                .cornerRadius(16)
                .clipped()
                .padding(.horizontal)
                // ── REWARDS ACCELERATOR & EARNING TIER SCROLLVIEW ──────────────
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        
                        // 1. Dynamic Sign-Up Bonus Panel Banner Box
                        if let bonusDesc = card.signupBonus, !bonusDesc.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                            VStack(alignment: .leading, spacing: 6) {
                                HStack(spacing: 6) {
                                    Image(systemName: "gift.fill")
                                        .font(.caption)
                                        .foregroundColor(.yellow)
                                    Text("LIMITED TIME SIGN-UP BONUS")
                                        .font(.caption2)
                                        .fontWeight(.bold)
                                        .foregroundColor(.yellow)
                                        .tracking(1)
                                }
                                
                                Text(bonusDesc)
                                    .font(.footnote)
                                    .foregroundColor(.white.opacity(0.95))
                                    .lineLimit(3)
                                    .multilineTextAlignment(.leading)
                            }
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding()
                            .background(Color(white: 0.08))
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.yellow.opacity(0.3), lineWidth: 1)
                            )
                            .padding(.horizontal)
                            
                            Divider().background(Color(white: 0.15)).padding(.horizontal)
                        }
                        
                        // 2. Overview Rewards Summary
                        VStack(spacing: 6) {
                            Text("OVERVIEW")
                                .font(.caption2)
                                .fontWeight(.bold)
                                .foregroundColor(.blue)
                                .tracking(1)
                            
                            Text(card.rewardsSummary)
                                .font(.body)
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                        }
                        .padding(.horizontal)
                        
                        Divider().background(Color(white: 0.15)).padding(.horizontal)
                        
                        // 3. Base Accumulation Velocity
                        HStack {
                            Text("Base Earning Rate")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.8))
                            Spacer()
                            Text(String(format: "%.1fx", card.baseRewardRate))
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.blue)
                        }
                        .padding(.horizontal)
                        
                        // 4. Dynamic API Category Multipliers Tiers
                        if !card.categoryMultipliers.isEmpty {
                            Divider().background(Color(white: 0.15)).padding(.horizontal)
                            
                            VStack(alignment: .leading, spacing: 12) {
                                Text("BONUS CATEGORIES")
                                    .font(.caption2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.blue)
                                    .tracking(1)
                                    .padding(.bottom, 2)
                                
                                ForEach(card.categoryMultipliers.sorted(by: { $0.value > $1.value }), id: \.key) { category, multiplier in
                                    HStack {
                                        Text(category)
                                            .font(.footnote)
                                            .foregroundColor(.gray)
                                        Spacer()
                                        Text(String(format: "%.1fx", multiplier))
                                            .font(.footnote)
                                            .fontWeight(.medium)
                                            .foregroundColor(.white)
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                    .padding(.vertical, 10)
                }
                
                Spacer()
                // ── Action Buttons Pipeline ────────────────────────────────────
                if !isDisplayOnly {
                    NavigationLink(destination: PassKitTransitionView(
                        card: card,
                        userCards: $userCards,
                        isShowingAddCardSheet: $isShowingAddCardSheet,
                        selectedCardBinding: selectedCardBinding
                    )) {
                        Text("Add This Card")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(14)
                    }
                    .padding(.bottom, 20)
                }
            }
            .padding(.horizontal)
        }
        .navigationBarBackButtonHidden(true)
    }
}
#Preview {
    NavigationStack {
        CardDetailPreviewView(
            card: CreditCard(
                name: "Chase Sapphire Reserve",
                issuer: "Chase",
                imageName: "chase_sapphire_reserve", 
                rewardsSummary: "3X travel & dining points"
            ),
            userCards: .constant([]),
            isShowingAddCardSheet: .constant(true)
        )
    }
}
