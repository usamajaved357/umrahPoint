//
//  ApplyPackagePost.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 18/05/2024.
//

import Foundation

// MARK: - ApplyPackagePost
struct ApplyPackagePost: Codable {
    let success: Bool?
    let message: String?
    let data: DataPostPackage?
}

// MARK: - DataClass
struct DataPostPackage: Codable {
    let token: String?
    let profile: Profile?
    let bookingID: Int?
    
    enum CodingKeys: String, CodingKey {
        case token, profile
        case bookingID = "booking_id"
    }
}
