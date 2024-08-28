//
//  Cities.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/04/2024.
//

import Foundation

// MARK: - Cities
struct Cities: Codable {
    let success: Bool?
    let message: String?
    let data: CityData?
}

// MARK: - CityData
struct CityData: Codable {
    let cities: [City]?
}

// MARK: - City
struct City: Codable {
    let id: Int?
    let name: String?
    let shortCode: String?
    let countryID: Int?
    let stateID: Int?
    
    enum CodingKeys: String, CodingKey {
        case id, name
        case shortCode = "short_code"
        case countryID = "country_id"
        case stateID = "state_id"
    }
}
