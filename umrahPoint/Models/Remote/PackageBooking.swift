//
//  PackageBooking.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 03/06/2024.
//

import Foundation

// MARK: - PackageBooking
struct PackageBooking: Codable {
    let success: Bool?
    let message: String?
    let data: BookingData?
}

// MARK: - DataClass
struct BookingData: Codable {
    let bookings: [Booking]?
}

// MARK: - Booking
struct Booking: Codable {
    let id: Int?
    let uid: String?
    let featureImage: String?
    let amount: Int?
    let days: String?
    let fromDate: String?
    let toDate: String?
    let packageName, packageType: String?
    let isCompleted: Int?
    let customerName: String?
    let aquiredService: String?
    enum CodingKeys: String, CodingKey {
        case id, uid
        case featureImage = "feature_image"
        case amount, days
        case fromDate = "from_date"
        case toDate = "to_date"
        case packageName = "package_name"
        case packageType = "package_type"
        case isCompleted = "is_completed"
        case customerName = "customer_name"
        case aquiredService = "acquired_services"
    }
}
