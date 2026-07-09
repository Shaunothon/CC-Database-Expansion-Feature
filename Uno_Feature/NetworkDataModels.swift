//
//  NetworkDataModels.swift
//  Uno_Feature
//
//  Created by Shaun Sheffey on 6/10/26.
//

import Foundation

// MARK: - Card Detail Models
struct CardDetailPayload: Codable {
    let cardKey: String
    let cardIssuer: String
    let cardName: String
    let cardNetwork: String
    let annualFee: Double
    let baseSpendAmount: Double
    let spendBonusCategory: [SpendBonusCategory]
    let benefit: [CardBenefit]
    let signupBonusDesc: String?
}

struct SpendBonusCategory: Codable {
    let spendBonusCategoryName: String   // e.g., "Dining", "Grocery Stores"
    let spendBonusCategoryGroup: String  // e.g., "Dining", "Shopping"
    let spendBonusDesc: String
    let earnMultiplier: Double           // e.g., 4.0, 3.0
}

struct CardBenefit: Codable {
    let benefitTitle: String
    let benefitDesc: String
}

// MARK: - Card Image Models
struct CardImagePayload: Codable {
    let cardKey: String
    let cardName: String
    let cardImageUrl: String
}

// MARK: - Name Search Models
struct CardSearchResult: Codable, Identifiable {
    var id: String { cardKey }
    let cardKey: String
    let cardIssuer: String
    let cardName: String
}
