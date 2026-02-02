//
//  ImageService.swift
//  CyberCoffee
//
//  Created by Deng Wuor Joak on 09/08/2025.
//

import Foundation
import SwiftUI

class ImageService: ObservableObject {
    static let shared = ImageService()
    
    // Unsplash API configuration
    private let accessKey = "TdcIpfowQ3OInrzTKfmB_pOnlvAZXTHCkW7tuZi-Ucw" // Unsplash Access Key
    private let baseURL = "https://api.unsplash.com"
    
    // Cache for downloaded images
    private var imageCache: [String: UIImage] = [:]
    
    private init() {}
    
    // MARK: - Public Methods
    
    /// Fetches a relevant image for an article based on its title and tags
    func fetchImageForArticle(_ article: Article) async -> UIImage? {
        // Create search query from article title and tags
        let searchQuery = createSearchQuery(from: article)
        
        // Check cache first
        if let cachedImage = imageCache[searchQuery] {
            return cachedImage
        }
        
        // Try Unsplash first (if API key is set)
        if accessKey != "YOUR_UNSPLASH_ACCESS_KEY" {
            if let image = await fetchImageFromUnsplash(query: searchQuery) {
                imageCache[searchQuery] = image
                return image
            }
        }
        
        // Fallback to Lorem Picsum (no API key required)
        if let image = await fetchImageFromLoremPicsum(query: searchQuery) {
            imageCache[searchQuery] = image
            return image
        }
        
        // Final fallback to a default cybersecurity image
        return await fetchFallbackImage()
    }
    
    /// Fetches a random cybersecurity-related image
    func fetchRandomCybersecurityImage() async -> UIImage? {
        let cybersecurityQueries = [
            "cybersecurity", "hacking", "network security", "data protection",
            "firewall", "encryption", "digital security", "cyber attack",
            "security technology", "computer security", "information security"
        ]
        
        let randomQuery = cybersecurityQueries.randomElement() ?? "cybersecurity"
        
        // Try Unsplash first
        if accessKey != "YOUR_UNSPLASH_ACCESS_KEY" {
            if let image = await fetchImageFromUnsplash(query: randomQuery) {
                return image
            }
        }
        
        // Fallback to Lorem Picsum
        if let image = await fetchImageFromLoremPicsum(query: randomQuery) {
            return image
        }
        
        return await fetchFallbackImage()
    }
    
    // MARK: - Private Methods
    
    private func createSearchQuery(from article: Article) -> String {
        var query = ""
        
        // Use title keywords (title is non-optional)
        let keywords = extractKeywords(from: article.title)
        query = keywords.joined(separator: " ")
        
        // Add tags if available
        if !article.tags.isEmpty {
            let tagKeywords = article.tags.prefix(3).joined(separator: " ")
            if !query.isEmpty {
                query += " \(tagKeywords)"
            } else {
                query = tagKeywords
            }
        }
        
        // Fallback to cybersecurity if no meaningful query
        if query.isEmpty || query.count < 3 {
            query = "cybersecurity technology"
        }
        
        return query
    }
    
    private func extractKeywords(from title: String) -> [String] {
        let words = title.components(separatedBy: .whitespacesAndNewlines)
        let filteredWords = words.filter { word in
            let cleanWord = word.lowercased().trimmingCharacters(in: .punctuationCharacters)
            return cleanWord.count > 2 && !isCommonWord(cleanWord)
        }
        return Array(filteredWords.prefix(5))
    }
    
    private func isCommonWord(_ word: String) -> Bool {
        let commonWords = ["the", "and", "or", "but", "in", "on", "at", "to", "for", "of", "with", "by", "a", "an", "is", "are", "was", "were", "be", "been", "have", "has", "had", "do", "does", "did", "will", "would", "could", "should", "may", "might", "can", "this", "that", "these", "those", "i", "you", "he", "she", "it", "we", "they", "me", "him", "her", "us", "them"]
        return commonWords.contains(word)
    }
    
    private func fetchImageFromUnsplash(query: String) async -> UIImage? {
        // If no API key is set, return nil
        guard accessKey != "YOUR_UNSPLASH_ACCESS_KEY" else {
            print("⚠️ Please set your Unsplash API key in ImageService.swift")
            return nil
        }
        
        let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        let urlString = "\(baseURL)/search/photos?query=\(encodedQuery)&per_page=1&orientation=landscape"
        
        guard let url = URL(string: urlString) else { return nil }
        
        var request = URLRequest(url: url)
        request.setValue("Client-ID \(accessKey)", forHTTPHeaderField: "Authorization")
        
        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            let searchResponse = try JSONDecoder().decode(UnsplashSearchResponse.self, from: data)
            
            if let firstPhoto = searchResponse.results.first {
                return await downloadImage(from: firstPhoto.urls.regular)
            }
        } catch {
            print("❌ Error fetching from Unsplash: \(error)")
        }
        
        return nil
    }
    
    private func fetchImageFromLoremPicsum(query: String) async -> UIImage? {
        // Lorem Picsum provides free placeholder images
        // We'll use a hash of the query to get consistent images for the same query
        let hash = abs(query.hashValue)
        let width = 800
        let height = 600
        
        let urlString = "https://picsum.photos/seed/\(hash)/\(width)/\(height)"
        
        return await downloadImage(from: urlString)
    }
    
    private func downloadImage(from urlString: String) async -> UIImage? {
        guard let url = URL(string: urlString) else { return nil }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            return UIImage(data: data)
        } catch {
            print("❌ Error downloading image: \(error)")
            return nil
        }
    }
    
    private func fetchFallbackImage() async -> UIImage? {
        // Return a default cybersecurity-themed SF Symbol as a fallback
        return UIImage(systemName: "shield.fill")
    }
}

// MARK: - Unsplash API Models

struct UnsplashSearchResponse: Codable {
    let results: [UnsplashPhoto]
}

struct UnsplashPhoto: Codable {
    let urls: UnsplashPhotoURLs
}

struct UnsplashPhotoURLs: Codable {
    let regular: String
}
