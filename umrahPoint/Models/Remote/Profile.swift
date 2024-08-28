//
//  Profile.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/04/2024.
//

import Foundation

// MARK: - Profile
struct Profile: Codable {
    let success: Bool?
    let message: String?
    let data: ProfileData?
}

// MARK: - DataClass
struct ProfileData: Codable {
    let profile: UserProfile?
}

// MARK: - ProfileClass
struct UserProfile: Codable {
    let id: Int?
    let name, companyName: String?
    let natureOfBusiness: String?
    let status: String?
    let country: String?
    let city, phone: String?
    let cnic: String?
    let email: String?
    let photo: String?
    let role: String?
    let emailVerifiedAt: String?
    let createdAt, updatedAt: String?
    let discount : String?
    let maxDiscount: Int?
    let completeAddress: String?
    let visaDisPer, visaMaxDisAmount, hotelDisPer, hotelMaxDisAmount: String?
    let transportDisPer, transportMaxDisAmount: String?
    let ticketDiscount: Int?
    let registerFrom, balance: String?

    enum CodingKeys: String, CodingKey {
        case id, name
        case companyName = "company_name"
        case natureOfBusiness = "nature_of_business"
        case status, country, city, phone, cnic, email, photo, role
        case emailVerifiedAt = "email_verified_at"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case discount
        case maxDiscount = "max_discount"
        case completeAddress = "complete_address"
        case visaDisPer = "visa_dis_per"
        case visaMaxDisAmount = "visa_max_dis_amount"
        case hotelDisPer = "hotel_dis_per"
        case hotelMaxDisAmount = "hotel_max_dis_amount"
        case transportDisPer = "transport_dis_per"
        case transportMaxDisAmount = "transport_max_dis_amount"
        case ticketDiscount = "ticket_discount"
        case registerFrom = "register_from"
        case balance
    }
}
