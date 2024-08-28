//
//  CustomBooking.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 05/06/2024.
//

import Foundation

// MARK: - CustomBooking
struct CustomBooking: Codable {
    let success: Bool?
    let message: String?
    let data: CustomBookinData?
}

// MARK: - DataClass
struct CustomBookinData: Codable {
    let bookings: [BookingCustom]?
}

// MARK: - Booking
struct BookingCustom: Codable {
    let id: Int?
    let uid, amount, acquiredServices: String?
    let persons, isCompleted: Int?
    let customerName: String?

    enum CodingKeys: String, CodingKey {
        case id, uid, amount
        case acquiredServices = "acquired_services"
        case persons
        case isCompleted = "is_completed"
        case customerName = "customer_name"
    }
}
