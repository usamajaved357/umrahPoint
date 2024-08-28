//
//  CustomHotels.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 19/05/2024.
//

import Foundation

// MARK: - CustomHotels
struct CustomHotels: Codable {
    let success: Bool?
    let message: String?
    let data: [HotelList]?
}

// MARK: - Datum
struct HotelList: Codable {
    let id: Int?
    let name, city, distance: String?
    let location: String?
    let facilities: [String]?
    let stars: String?
    let image: String?
    let description: String?
    let rooms: [Room]?
    let priceStartingFrom: Int?

    enum CodingKeys: String, CodingKey {
        case id, name, city, distance, location, facilities, stars, image, description, rooms
        case priceStartingFrom = "price_starting_from"
    }
}

// MARK: - Room
struct Room: Codable {
    let suiteID, hotelID: Int?
    let suiteName: String?
    let suitePrice, capacity: Int?

    enum CodingKeys: String, CodingKey {
        case suiteID = "suite_id"
        case hotelID = "hotel_id"
        case suiteName = "suite_name"
        case suitePrice = "suite_price"
        case capacity
    }
}
