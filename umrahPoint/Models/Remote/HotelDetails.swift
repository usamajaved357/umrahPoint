//
//  HotelDetails.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 29/04/2024.
//

import Foundation

// MARK: - HotelDetails
struct HotelDetails: Codable {
    let success: Bool?
    let message: String?
    let data: HotelData?
}

// MARK: - HotelData
struct HotelData: Codable {
    let id, uid: Int?
    let name, description: String?
    let images: [String]?
    let suites: [Suite]?
}

// MARK: - Suite
struct Suite: Codable {
    let name: String?
    let image: String?
    let features: [String]?
    let price: String?
    let persons: Int?
    let star: String?
}
