//
//  PassKitTransitionView.swift
//  Uno_Feature
//
//  Created by Shaun Sheffey on 6/10/26.
//

import SwiftUI

struct PassKitTransitionView: View {
    let card: CreditCard
    @Binding var userCards: [CreditCard]
    @Binding var isShowingAddCardSheet: Bool
    @Environment(\.dismiss) var popView
    var selectedCardBinding: Binding<CreditCard?>? = nil
    @State private var isProvisioning = false
    @State private var provisioningComplete = false
    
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
                    Text("Link Card to Apple Wallet")
                        .font(.headline)
                        .foregroundColor(.white)
                    Spacer()
                    Circle().fill(Color.clear).frame(width: 30, height: 30)
                }
                .padding(.top)
                
                Spacer()
                
                // ── MAIN DISPLAY HEADER ────────────────────────────────────────
                Group {
                    if card.imageName.hasPrefix("http") {
                        AsyncImage(url: URL(string: card.imageName)) { image in
                            image
                                .resizable()
                                .scaledToFit()
                                .frame(height: 220)
                                .cornerRadius(16)
                                .padding(.horizontal)
                        } placeholder: {
                            ProgressView().tint(.white)
                        }
                    } else {
                        CardPlaceholderView(card: card)
                    }
                }
                
                // ── Status Messages (Text Only) ─────────────────────────
                VStack(spacing: 6) {
                    if isProvisioning {
                        Text("Connecting to Apple Servers...")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    } else if provisioningComplete {
                        Text("Successfully Linked!")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.green)
                    } else {
                        Text("Set Pass to")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                }
                .padding(.top, 10)
                
                // ── CAPSULE SELECTOR ROW WITH MINI ICON ────────────────────────
                HStack(spacing: 12) {
                    Group {
                        if card.imageName.hasPrefix("http") {
                            AsyncImage(url: URL(string: card.imageName)) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                            } placeholder: {
                                Color(white: 0.15)
                            }
                        } else {
                            CardPlaceholderView(card: card)
                        }
                    }
                    .frame(width: 36, height: 22)
                    .cornerRadius(4)
                    
                    Text(card.name)
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(.white)
                        .lineLimit(1)
                    
                    Spacer()
                }
                .padding()
                .background(Color(white: 0.1))
                .cornerRadius(12)
                .padding(.horizontal)
                
                Spacer()
                
                // ── Action Buttons Pipeline ────────────────────────────────────
                VStack(spacing: 14) {
                    if isProvisioning {
                        ProgressView()
                            .tint(.white)
                            .scaleEffect(1.2)
                            .frame(maxWidth: .infinity)
                            .padding()
                    } else if provisioningComplete {
                        Button(action: {
                            // 1. Commit the card data to your core display array safely
                            if !userCards.contains(where: { $0.name == card.name }) {
                                userCards.append(card)
                            }
                            
                            // 2. 🎯 THE UNIVERSAL DISMISS FIX:
                            if let binding = selectedCardBinding {
                                // Pathway A (API Match): Clear the binding to trigger dismissal
                                binding.wrappedValue = nil
                            } else {
                                // Pathway B (Local Database Push): Dismiss the sheet directly
                                // to collapse the whole wizard flow and reveal ContentView!
                                isShowingAddCardSheet = false
                            }
                        }) {
                            Text("Go to My Cards")
                                .font(.headline)
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white)
                                .cornerRadius(14)
                        }
                    } else {
                        Button(action: { executePassKitProvisioning() }) {
                            Text("Set Up Shortcut")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(14)
                        }
                        
                        Button(action: { executePassKitProvisioning() }) {
                            HStack(spacing: 4) {
                                Text("I've done this")
                                Image(systemName: "chevron.right")
                                    .font(.footnote)
                            }
                            .font(.subheadline)
                            .foregroundColor(.blue)
                        }
                        .padding(.top, 5)
                    }
                }
                .padding(.bottom, 20)
            }
            .padding(.horizontal)
        }
        .navigationBarBackButtonHidden(true)
    }
    
    private func executePassKitProvisioning() {
        isProvisioning = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
            isProvisioning = false
            withAnimation(.spring()) {
                provisioningComplete = true
            }
        }
    }
}
