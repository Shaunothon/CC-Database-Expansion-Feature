//
//  CardModel.swift
//  Uno_Feature
//
//  Created by Shaun Sheffey on 6/10/26.
//

import Foundation

struct CreditCard: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let issuer: String
    let imageName: String
    let rewardsSummary: String
    
    // 💳 Live API data tracking extensions
    var baseRewardRate: Double = 1.0
    var categoryMultipliers: [String: Double] = [:]
    var cachedImageData: Data? = nil
    var signupBonus: String? = nil
    
    // Explicit Hashable conformance since Dictionaries are not auto-hashable
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    static func == (lhs: CreditCard, rhs: CreditCard) -> Bool {
        return lhs.id == rhs.id
    }
}
