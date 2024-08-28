//
//  TransportList.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 28/05/2024.
//

import Foundation

// MARK: - TransportList
struct TransportList: Codable {
    let success: Bool?
    let message: String?
    let data: [TransportData]?
}

// MARK: - Datum
struct TransportData: Codable {
    let id: Int?
    let name: String?
    let vehicleImage: String?
    let seatingCapacity: Int?
    let luggageCapacity: String?
    let price: Int?
    
    enum CodingKeys: String, CodingKey {
        case id, name
        case vehicleImage = "vehicle_image"
        case seatingCapacity = "seating_capacity"
        case luggageCapacity = "luggage_capacity"
        case price
    }
}
