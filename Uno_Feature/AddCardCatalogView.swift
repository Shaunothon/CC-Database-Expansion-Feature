//
//  AddCardCatalogView.swift
//  Uno_Feature
//
//  Created by Shaun Sheffey on 6/10/26.
//

import SwiftUI

struct AddCardCatalogView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var userCards: [CreditCard]
    @Binding var isShowingAddCardSheet: Bool
    @State private var searchQuery = ""
    @State private var selectedFilter = "All Banks"
    var selectedCardBinding: Binding<CreditCard?>? = nil
    
    var filteredCards: [CreditCard] {
        globalCardCatalog.filter { card in
            let matchesSearch = searchQuery.isEmpty || card.name.localizedCaseInsensitiveContains(searchQuery)
            let matchesFilter = selectedFilter == "All Banks" || card.issuer == selectedFilter
            return matchesSearch && matchesFilter
        }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(spacing: 15) {
                    HStack {
                        Spacer()
                        Text("Add a Card")
                            .font(.headline)
                            .foregroundColor(.white)
                        Spacer()
                        Button("Done") { dismiss() }
                            .foregroundColor(.gray)
                            .fontWeight(.semibold)
                    }
                    .padding(.top)
                    
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.gray)
                        TextField("Search cards...", text: $searchQuery)
                            .foregroundColor(.white)
                    }
                    .padding(12)
                    .background(Color(white: 0.12))
                    .cornerRadius(10)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 10) {
                            ForEach(["All Banks", "American Express", "Bank of America", "Chase"], id: \.self) { bank in
                                Text(bank)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(selectedFilter == bank ? Color.blue : Color(white: 0.15))
                                    .foregroundColor(.white)
                                    .cornerRadius(20)
                                    .onTapGesture { selectedFilter = bank }
                            }
                        }
                    }
                    
                    ScrollView {
                        VStack(spacing: 12) {
                            if filteredCards.isEmpty && !searchQuery.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                                EdgeCaseSubmissionView(
                                    searchQuery: searchQuery,
                                    userCards: $userCards,
                                    isShowingAddCardSheet: $isShowingAddCardSheet,
                                    selectedCardBinding: selectedCardBinding
                                )
                                .transition(.opacity.combined(with: .scale(scale: 0.95)))
                            } else {
                                ForEach(filteredCards) { card in
                                    NavigationLink(value: card) {
                                        HStack(spacing: 15) {
                                            RoundedRectangle(cornerRadius: 6)
                                                .fill(Color(white: 0.2))
                                                .frame(width: 55, height: 35)
                                                .overlay(Text("CARD").font(.system(size: 8)).foregroundColor(.white.opacity(0.4)))
                                            
                                            VStack(alignment: .leading, spacing: 2) {
                                                Text(card.name)
                                                    .font(.body)
                                                    .foregroundColor(.white)
                                                    .multilineTextAlignment(.leading)
                                                Text(card.issuer)
                                                    .font(.footnote)
                                                    .foregroundColor(.gray)
                                            }
                                            Spacer()
                                            Image(systemName: "chevron.right")
                                                .foregroundColor(.gray)
                                                .font(.footnote)
                                        }
                                        .padding()
                                        .background(Color(white: 0.08))
                                        .cornerRadius(12)
                                    }
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal)
            }
            .navigationDestination(for: CreditCard.self) { card in
                CardDetailPreviewView(card: card, userCards: $userCards, isShowingAddCardSheet: $isShowingAddCardSheet)
            }
        }
    }
}


#Preview {
    AddCardCatalogView(userCards: .constant([]),
                       isShowingAddCardSheet: .constant(true))
}
