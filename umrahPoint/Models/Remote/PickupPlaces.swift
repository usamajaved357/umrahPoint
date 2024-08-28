//
//  PickupPlaces.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 28/05/2024.
//

import Foundation

// MARK: - PickupPlaces
struct PickupPlaces: Codable {
    let success: Bool?
    let message: String?
    let data: [PickupData]?
}

// MARK: - Datum
struct PickupData: Codable, Displayable {
    let pickupID: Int?
    let name: String?
    
    enum CodingKeys: String, CodingKey {
        case pickupID = "pickup_id"
        case name
    }
    
    func displayText() -> String {
        return name ?? ""
    }
}
