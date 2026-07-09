//
//  EdgeCaseSubmissionView.swift
//  Uno_Feature
//
//  Created by Shaun Sheffey on 6/10/26.
//

import SwiftUI
import Foundation

struct EdgeCaseSubmissionView: View {
    let searchQuery: String
    @Binding var userCards: [CreditCard]
    @Binding var isShowingAddCardSheet: Bool
    
    var selectedCardBinding: Binding<CreditCard?>? = nil
    
    @State private var cardNameInput = ""
    @State private var searchResults: [CardSearchResult] = []
    @State private var selectedCard: CardSearchResult? = nil
    @State private var pendingConfirmation: CardSearchResult? = nil
    @State private var isSearching = false
    @State private var isFetchingProfile = false
    @State private var localValidationError: String? = nil
    @State private var showResults = false
    
    var body: some View {
        VStack(spacing: 18) {
            
            // ── Header ──────────────────────────────────────────────
            VStack(spacing: 6) {
                Text("🔍 Card Not Found")
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text("We don't recognize '\(searchQuery)'. Search below to add it to your account.")
                    .font(.footnote)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 10)
            }
            .padding(.top)
            
            // ── Card Name Input ──────────────────────────────────────
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Card name")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundColor(.gray)
                    Spacer()
                    if let error = localValidationError {
                        Text(error)
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                }
                
                HStack {
                    Image(systemName: "creditcard.and.123")
                        .foregroundColor(.gray)
                    TextField("e.g. Discover Chrome", text: $cardNameInput)
                        .foregroundColor(.white)
                        .autocorrectionDisabled()
                        .onChange(of: cardNameInput) { _, _ in
                            searchResults = []
                            selectedCard = nil
                            pendingConfirmation = nil
                            showResults = false
                            localValidationError = nil
                        }
                    
                    Button(action: { fireNameSearch() }) {
                        if isSearching {
                            ProgressView()
                                .tint(.white)
                                .scaleEffect(0.8)
                        } else {
                            Image(systemName: "magnifyingglass")
                                .foregroundColor(isValidSearchInput(cardNameInput) ? .blue : .gray)
                        }
                    }
                    .disabled(!isValidSearchInput(cardNameInput) || isSearching)
                }
                .padding()
                .background(Color(white: 0.15))
                .cornerRadius(10)
            }
            .padding(.horizontal)
            
            // ── Search Results ───────────────────────────────────────
            if showResults && pendingConfirmation == nil {
                VStack(alignment: .leading, spacing: 0) {
                    ForEach(searchResults) { result in
                        Button(action: { selectCard(result) }) {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(result.cardName)
                                        .font(.subheadline)
                                        .foregroundColor(.white)
                                    Text(result.cardIssuer)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                                Spacer()
                                if selectedCard?.cardKey == result.cardKey {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.green)
                                }
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                            .background(
                                selectedCard?.cardKey == result.cardKey
                                ? Color(white: 0.15)
                                : Color.clear
                            )
                        }
                        
                        if result.cardKey != searchResults.last?.cardKey {
                            Divider()
                                .background(Color(white: 0.2))
                        }
                    }
                }
                .background(Color(white: 0.1))
                .cornerRadius(12)
                .padding(.horizontal)
                .transition(.opacity.combined(with: .scale(scale: 0.97)))
            }
            
            // ── Confirmation Prompt ──────────────────────────────────
            if let pending = pendingConfirmation {
                VStack(spacing: 12) {
                    Text("Are you sure you want to select")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    
                    Text(pending.cardName)
                        .font(.headline)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    Text(pending.cardIssuer)
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    HStack(spacing: 12) {
                        // No — return to results
                        Button(action: {
                            withAnimation {
                                pendingConfirmation = nil
                            }
                        }) {
                            Text("No")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color(white: 0.15))
                                .cornerRadius(12)
                        }
                        
                        // Yes — fire profile fetch
                        Button(action: {
                            withAnimation {
                                pendingConfirmation = nil
                            }
                            fireProfileFetch(for: pending)
                        }) {
                            HStack {
                                if isFetchingProfile {
                                    ProgressView()
                                        .tint(.white)
                                        .scaleEffect(0.8)
                                } else {
                                    Text("Yes")
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                        .foregroundColor(.white)
                                }
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(12)
                        }
                        .disabled(isFetchingProfile)
                    }
                }
                .padding()
                .background(Color(white: 0.1))
                .cornerRadius(16)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.blue.opacity(0.4), lineWidth: 1)
                )
                .padding(.horizontal)
                .transition(.opacity.combined(with: .scale(scale: 0.97)))
            }
            
            Spacer().frame(height: 10)
        }
        .background(Color(white: 0.06))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(
                    localValidationError != nil ? Color.red.opacity(0.4) :
                    pendingConfirmation != nil ? Color.blue.opacity(0.4) :
                    selectedCard != nil ? Color.green.opacity(0.4) :
                    Color.blue.opacity(0.3),
                    lineWidth: 1
                )
        )
        .padding()
        .animation(.easeInOut(duration: 0.2), value: showResults)
        .animation(.easeInOut(duration: 0.2), value: pendingConfirmation?.cardKey)
        .animation(.easeInOut(duration: 0.2), value: selectedCard?.cardKey)
        .onAppear {
            cardNameInput = searchQuery
        }
        .onChange(of: searchQuery) { _, newValue in
            cardNameInput = newValue
            searchResults = []
            selectedCard = nil
            pendingConfirmation = nil
            showResults = false
            localValidationError = nil
        }
    }
    
    // ── Input Validation ─────────────────────────────────────────────
    private func isValidSearchInput(_ input: String) -> Bool {
        let trimmed = input.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.count >= 4 else { return false }
        guard trimmed.contains(where: { $0.isLetter }) else { return false }
        
        let letterCount = trimmed.filter { $0.isLetter }.count
        guard letterCount >= 2 else { return false }
        
        let uniqueChars = Set(trimmed.lowercased())
        guard uniqueChars.count >= 2 else { return false }
        
        var consecutiveCount = 1
        var prevChar: Character = trimmed.first!
        for char in trimmed.dropFirst() {
            if char == prevChar {
                consecutiveCount += 1
                if consecutiveCount >= 3 { return false }
            } else {
                consecutiveCount = 1
            }
            prevChar = char
        }
        
        guard !trimmed.allSatisfy({ $0.isNumber }) else { return false }
        guard trimmed.contains(where: { $0.isLetter || $0.isNumber }) else { return false }
        
        let knownKeywords: [String] = ["visa", "mastercard", "amex", "american express", "discover",
                                       "chase", "capital one", "citi", "wells fargo", "bank of america",
                                       "sapphire", "freedom", "platinum", "gold", "cash", "rewards",
                                       "venture", "quicksilver", "infinite", "preferred", "reserve"]
        
        let lowerTrimmed = trimmed.lowercased()
        let containsKnownKeyword = knownKeywords.contains(where: { lowerTrimmed.contains($0) })
        if containsKnownKeyword { return true }
        
        let letterRatio = Double(letterCount) / Double(trimmed.count)
        guard letterRatio >= 0.4 else { return false }
        
        return true
    }
    
    // ── Name Search ──────────────────────────────────────────────────
    private func fireNameSearch() {
        guard isValidSearchInput(cardNameInput) else {
            localValidationError = "Please enter a valid card name"
            return
        }
        
        isSearching = true
        localValidationError = nil
        searchResults = []
        selectedCard = nil
        pendingConfirmation = nil
        showResults = false
        
        let apiClient = RewardsAPIClient()
        
        Task {
            do {
                let results = try await apiClient.searchCards(by: cardNameInput)
                await MainActor.run {
                    isSearching = false
                    searchResults = results
                    showResults = true
                }
            } catch APIError.emptyResponse {
                await MainActor.run {
                    isSearching = false
                    localValidationError = "No cards found — try a different name"
                }
            } catch APIError.badServerResponse(let statusCode) {
                await MainActor.run {
                    isSearching = false
                    localValidationError = "Search failed (Status: \(statusCode))"
                }
            } catch {
                await MainActor.run {
                    isSearching = false
                    localValidationError = "Search unavailable — check connection"
                }
            }
        }
    }
    
    // ── Card Selection → Triggers Confirmation ───────────────────────
    private func selectCard(_ result: CardSearchResult) {
        withAnimation {
            selectedCard = result
            pendingConfirmation = result
        }
    }
    
    // ── Profile Fetch ────────────────────────────────────────────────
    private func fireProfileFetch(for card: CardSearchResult) {
        isFetchingProfile = true
        localValidationError = nil
        
        let apiClient = RewardsAPIClient()
        
        Task {
            do {
                let profile = try await apiClient.fetchCompleteProfile(for: card.cardKey)
                
                var structuredMultipliers: [String: Double] = [:]
                for bonusCategory in profile.detail.spendBonusCategory {
                    structuredMultipliers[bonusCategory.spendBonusCategoryName] = bonusCategory.earnMultiplier
                }
                
                let imageData = try? await URLSession.shared.data(from: URL(string: profile.image.cardImageUrl)!).0
                
                let newCard = CreditCard(
                    name: profile.detail.cardName,
                    issuer: profile.detail.cardIssuer,
                    imageName: profile.image.cardImageUrl,
                    rewardsSummary: buildRewardsSummary(from: profile.detail),
                    baseRewardRate: profile.detail.baseSpendAmount,
                    categoryMultipliers: structuredMultipliers,
                    cachedImageData: imageData,
                    signupBonus: profile.detail.signupBonusDesc 
                )
                
                await MainActor.run {
                    isFetchingProfile = false
                    // Dismiss sheet first
                    isShowingAddCardSheet = false
                    // Small delay to let sheet finish dismissing before navigation fires
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                        selectedCardBinding?.wrappedValue = newCard
                    }
                }
                
            } catch APIError.badServerResponse(let statusCode) {
                await MainActor.run {
                    isFetchingProfile = false
                    localValidationError = statusCode == 404
                        ? "Card profile not found"
                        : "Server error (Status: \(statusCode))"
                }
            } catch {
                await MainActor.run {
                    isFetchingProfile = false
                    localValidationError = "Failed to retrieve card data"
                }
            }
        }
    }
    // ── Rewards Summary Builder ──────────────────────────────────────
    private func buildRewardsSummary(from detail: CardDetailPayload) -> String {
        let topCategories = detail.spendBonusCategory
            .sorted { $0.earnMultiplier > $1.earnMultiplier }
            .prefix(2)
            .map { "\($0.earnMultiplier)x \($0.spendBonusCategoryName)" }
            .joined(separator: " | ")
        
        let fee = detail.annualFee == 0 ? "No annual fee" : "Annual fee: $\(Int(detail.annualFee))"
        return topCategories.isEmpty ? fee : "\(topCategories) · \(fee)"
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        EdgeCaseSubmissionView(
            searchQuery: "Discover Chrome",
            userCards: .constant([]),
            isShowingAddCardSheet: .constant(true),
            selectedCardBinding: .constant(nil)
        )
    }
}
