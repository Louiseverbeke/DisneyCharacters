//
//  DisneyCharacter.swift
//  DisneyCharacters
//
//  Created by Louise Verbeke on 13/04/2026.
//

import Foundation

struct DisneyCharacter: Codable, Identifiable {
    let id = UUID().uuidString
    let name: String
    var imageUrl: String? //this might be null, which is nil inSwift
    var films: [String]
    var tvShows: [String]
    var videoGames: [String]
    var parkAttractions: [String]
    var allies: [String]
    var enemies: [String]
    
    enum CodingKeys: CodingKey {
        case name, imageUrl, films, tvShows, videoGames, parkAttractions, allies, enemies
    }
}
