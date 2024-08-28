//
//  VisaDetails.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 19/05/2024.
//

import Foundation

// MARK: - VisaDetails
struct VisaDetails: Codable {
    let success: Bool?
    let message: String?
    let data: VisaData?
}

// MARK: - DataClass
struct VisaData: Codable {
    let visaServiceID, fromCountryID: Int?
    let fromCountryName: String?
    let toCountryID: Int?
    let toCountryName: String?
    let visaPrice: Int?
    
    enum CodingKeys: String, CodingKey {
        case visaServiceID = "visa_service_id"
        case fromCountryID = "from_country_id"
        case fromCountryName = "from_country_name"
        case toCountryID = "to_country_id"
        case toCountryName = "to_country_name"
        case visaPrice = "visa_price"
    }
}
