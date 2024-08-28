//
//  ApplyPackage.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 15/05/2024.
//

import Foundation


// MARK: - ApplyPackage
struct ApplyPackageGet: Codable {
    let success: Bool?
    let message: String?
    let data: ApplyPackageData?
}

// MARK: - DataClass
struct ApplyPackageData: Codable {
    let package: PackageData?
    let cities: [City]?
}

// MARK: - Package
struct PackageData: Codable {
    let id, price, doubleBedPrice, tripleBedPrice: Int?
    let quadBedPrice, onePersonSharing: Int?
    let title: String?
    let description, fromDate, toDate: String?
    let packageQty: Int?
    let makkahHotel, makkahHotelStars, makkahHotelDistance, madinahHotel: String?
    let madinahHotelStars, madinahHotelDistance: String?
    let makkahHotelFacilities, madinahHotelFacilities: [String]?

    enum CodingKeys: String, CodingKey {
        case id, price
        case doubleBedPrice = "double_bed_price"
        case tripleBedPrice = "triple_bed_price"
        case quadBedPrice = "quad_bed_price"
        case onePersonSharing = "one_person_sharing"
        case title, description
        case fromDate = "from_date"
        case toDate = "to_date"
        case packageQty = "package_qty"
        case makkahHotel = "makkah_hotel"
        case makkahHotelStars = "makkah_hotel_stars"
        case makkahHotelDistance = "makkah_hotel_distance"
        case madinahHotel = "madinah_hotel"
        case madinahHotelStars = "madinah_hotel_stars"
        case madinahHotelDistance = "madinah_hotel_distance"
        case makkahHotelFacilities = "makkah_hotel_facilities"
        case madinahHotelFacilities = "madinah_hotel_facilities"
    }
}
