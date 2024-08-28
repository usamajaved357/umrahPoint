//
//  DateListAirport.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 03/06/2024.
//

import Foundation

// MARK: - DateListAirport
struct DateListAirport: Codable {
    let success: Bool?
    let message: String?
    let data: [DateListData]?
}

// MARK: - Datum
struct DateListData: Codable, Displayable {
    let ticketID: Int?
    let dateRange: String?

    enum CodingKeys: String, CodingKey {
        case ticketID = "ticket_id"
        case dateRange = "date_range"
    }
    
    func displayText() -> String {
        return dateRange ?? ""
    }
}
