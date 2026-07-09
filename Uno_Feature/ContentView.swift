//
//  ContentView.swift
//  Uno_Feature
//
//  Created by Shaun Sheffey on 6/11/26.
//

import SwiftUI

struct ContentView: View {
    @State private var userCards: [CreditCard] = []
    @State private var isShowingAddCardSheet = false
    @State private var selectedCard: CreditCard? = nil
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 20) {
                    Text("Your Cards")
                        .font(.system(size: 34, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.top, 10)
                    
                    Text("Tap – to remove a card.")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    
                    if userCards.isEmpty {
                        VStack(spacing: 12) {
                            Spacer()
                            Image(systemName: "creditcard.and.123")
                                .font(.system(size: 50))
                                .foregroundColor(.gray.opacity(0.6))
                            Text("No cards added yet")
                                .font(.headline)
                                .foregroundColor(.gray)
                            Text("Tap 'Add a Card' below to populate your wallet.")
                                .font(.subheadline)
                                .foregroundColor(.gray.opacity(0.8))
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                            Spacer()
                        }
                        .frame(maxWidth: .infinity)
                    } else {
                        ScrollView {
                            VStack(spacing: 12) {
                                ForEach(userCards) { card in
                                    HStack(spacing: 15) {
                                        // ── UNIFIED MINI ROW ASSET LAYER ─────────────────
                                        Group {
                                            if let data = card.cachedImageData, let uiImage = UIImage(data: data) {
                                                Image(uiImage: uiImage)
                                                    .resizable()
                                                    .scaledToFill()
                                            } else if card.imageName.hasPrefix("http") {
                                                AsyncImage(url: URL(string: card.imageName)) { phase in
                                                    switch phase {
                                                    case .success(let image):
                                                        image.resizable().scaledToFill()
                                                    case .failure:
                                                        Color(white: 0.2)
                                                    default:
                                                        ProgressView().tint(.white)
                                                    }
                                                }
                                            } else {
                                                CardPlaceholderView(card: card)
                                                        .frame(width: 60, height: 38)
                                            }
                                        }
                                        .frame(width: 60, height: 38)
                                        .cornerRadius(6)
                                        .clipped()
                                        
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(card.name)
                                                .font(.headline)
                                                .foregroundColor(.white)
                                                .lineLimit(1)
                                            Text(card.issuer)
                                                .font(.subheadline)
                                                .foregroundColor(.gray)
                                        }
                                        
                                        Spacer()
                                        
                                        Button(action: {
                                            withAnimation {
                                                userCards.removeAll(where: { $0.id == card.id })
                                            }
                                        }) {
                                            Image(systemName: "minus.circle.fill")
                                                .foregroundColor(.red)
                                                .font(.title3)
                                        }
                                    }
                                    .padding()
                                    .background(Color(white: 0.1))
                                    .cornerRadius(12)
                                    .contentShape(Rectangle())
                                    .onTapGesture {
                                        selectedCard = card
                                    }
                                }
                            }
                        }
                    }
                    
                    Button(action: { isShowingAddCardSheet = true }) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                            Text("Add a Card")
                                .fontWeight(.semibold)
                        }
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(white: 0.08))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.blue.opacity(0.3), lineWidth: 1)
                        )
                        .foregroundColor(.blue)
                    }
                    .cornerRadius(12)
                    
                    Spacer()
                    
                    Button(action: { }) {
                        Text("Done")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(14)
                    }
                }
                .padding(.horizontal)
            }
            .sheet(isPresented: $isShowingAddCardSheet) {
                AddCardCatalogView(
                    userCards: $userCards,
                    isShowingAddCardSheet: $isShowingAddCardSheet,
                    selectedCardBinding: $selectedCard
                )
            }
            .navigationDestination(item: $selectedCard) { card in
                CardDetailPreviewView(card: card,
                                      userCards: $userCards,
                                      isShowingAddCardSheet:$isShowingAddCardSheet,
                                      selectedCardBinding: $selectedCard,
                                      isDisplayOnly: userCards.contains(where: { $0.id == card.id })
                )
            }
        }
    }
}

#Preview {
    ContentView()
}
