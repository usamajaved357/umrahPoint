//
//  SaveCustomBooking.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 31/05/2024.
//

// MARK: - SaveCustomPackage
struct SaveCustomBooking: Codable {
    let success: Bool?
    let message: String?
    let data: SaveCustomData?
}

// MARK: - DataClass
struct SaveCustomData: Codable {
    let token: String?
    let profile: Profile?
}
