//
//  RewardsAPIClient.swift
//  Uno_Feature
//
//  Created by Shaun Sheffey on 6/10/26.
//

import Foundation

enum APIError: Error {
    case invalidURL
    case badServerResponse(statusCode: Int)
    case emptyResponse
}

struct RewardsAPIClient {
    private let baseURLString = "https://rewards-credit-card-api.p.rapidapi.com"
    private let apiToken = RewardsAPIClient.secret("RAPIDAPI_KEY")
    private let apiHost = RewardsAPIClient.secret("RAPIDAPI_HOST")
    
    private static func secret(_ key: String) -> String {
        guard let path = Bundle.main.path(forResource: "Secrets", ofType: "plist"),
              let dict = NSDictionary(contentsOfFile: path),
              let value = dict[key] as? String else {
            fatalError("Missing secret: \(key)")
        }
        return value
    }
    
    /// Searches for cards by name string. Requires 4 character minimum.
    /// Returns a lightweight list of matches with cardKey, cardName, cardIssuer.
    func searchCards(by name: String) async throws -> [CardSearchResult] {
        let encodedName = name.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? name
        
        guard let url = URL(string: "\(baseURLString)/creditcard-detail-namesearch/\(encodedName)") else {
            throw APIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.setValue(apiToken, forHTTPHeaderField: "X-RapidAPI-Key")
        request.setValue(apiHost, forHTTPHeaderField: "X-RapidAPI-Host")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            let code = (response as? HTTPURLResponse)?.statusCode ?? 0
            throw APIError.badServerResponse(statusCode: code)
        }
        
        let results = try JSONDecoder().decode([CardSearchResult].self, from: data)
        guard !results.isEmpty else { throw APIError.emptyResponse }
        
        return results
    }
    
    /// Concurrently queries both the details and image endpoints using the card's specific routing key.
    func fetchCompleteProfile(for cardKey: String) async throws -> (detail: CardDetailPayload, image: CardImagePayload) {
        
        guard let detailURL = URL(string: "\(baseURLString)/creditcard-detail-bycard/\(cardKey)"),
              let imageURL = URL(string: "\(baseURLString)/creditcard-card-image/\(cardKey)") else {
            throw APIError.invalidURL
        }
        
        var targetDetailRequest = URLRequest(url: detailURL)
        targetDetailRequest.setValue(apiToken, forHTTPHeaderField: "X-RapidAPI-Key")
        targetDetailRequest.setValue(apiHost, forHTTPHeaderField: "X-RapidAPI-Host")
        let detailRequest = targetDetailRequest
        
        var targetImageRequest = URLRequest(url: imageURL)
        targetImageRequest.setValue(apiToken, forHTTPHeaderField: "X-RapidAPI-Key")
        targetImageRequest.setValue(apiHost, forHTTPHeaderField: "X-RapidAPI-Host")
        let imageRequest = targetImageRequest
        
        async let (detailData, detailResponse) = URLSession.shared.data(for: detailRequest)
        async let (imageData, imageResponse) = URLSession.shared.data(for: imageRequest)
        
        let (resolvedDetailData, resolvedDetailNet) = try await (detailData, detailResponse)
        let (resolvedImageData, resolvedImageNet) = try await (imageData, imageResponse)
        
        guard let httpDetail = resolvedDetailNet as? HTTPURLResponse, httpDetail.statusCode == 200,
              let httpImage = resolvedImageNet as? HTTPURLResponse, httpImage.statusCode == 200 else {
            let failedCode = (resolvedDetailNet as? HTTPURLResponse)?.statusCode ?? 0
            throw APIError.badServerResponse(statusCode: failedCode)
        }
        
        let decoder = JSONDecoder()
        
        guard let detailPayload = try decoder.decode([CardDetailPayload].self, from: resolvedDetailData).first else {
            throw APIError.emptyResponse
        }
        guard let imagePayload = try decoder.decode([CardImagePayload].self, from: resolvedImageData).first else {
            throw APIError.emptyResponse
        }
        
        return (detailPayload, imagePayload)
    }
}
