//
//  DropOffPlaces.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 28/05/2024.
//

import Foundation

// MARK: - DropOffPlaces
struct DropOffPlaces: Codable {
    let success: Bool?
    let message: String?
    let data: [DropOffData]?
}

// MARK: - Datum
struct DropOffData: Codable, Displayable {
    let id, name: String?
    
    func displayText() -> String {
        return name ?? ""
    }
}
