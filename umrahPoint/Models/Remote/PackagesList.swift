//
//  PackagesList.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 26/04/2024.
//

import Foundation

// MARK: - PackagesList
struct PackagesList: Codable {
    let success: Bool?
    let message: String?
    let data: Response?
}

// MARK: - DataClass
struct Response: Codable {
    let packages: [Package]?
    let packageTypes: [PackageType]?
    let airportList: [AirportList]?

    enum CodingKeys: String, CodingKey {
        case packages
        case packageTypes = "package_types"
        case airportList = "airport_list"
    }
}

// MARK: - AirportList
struct AirportList: Codable, Displayable {
    let airportID: Int?
    let airportName: String?

    enum CodingKeys: String, CodingKey {
        case airportID = "airport_id"
        case airportName = "airport_name"
    }
    
    func displayText() -> String {
        return airportName ?? ""
    }
}

// MARK: - PackageType
struct PackageType: Codable {
    let name: String?
    let id: Int?
}

// MARK: - Package
struct Package: Codable {
    let availablePackages: [AvailablePackage]?
    let count: Int?
    let previousPage, nextPage: String?

    enum CodingKeys: String, CodingKey {
        case availablePackages = "available_packages"
        case count
        case previousPage = "previous_page"
        case nextPage = "next_page"
    }
}

// MARK: - AvailablePackage
struct AvailablePackage: Codable {
    let id: Int?
    let title: String?
    let fromDate, toDate: String?
    let price: Int?
    let featureImage: String?
    let makkahHotel: String?
    let makkahHotelID: Int?
    let makkahHotelStay, makkahHotelStars, makkahHotelDistance: String?
    let makkahHotelFacilities: [String]?
    let madinahHotel: String?
    let madinahHotelID: Int?
    let madinahHotelStay, madinahHotelStars, madinahHotelDistance: String?
    let madinahHotelFacilities: [String]?
    let availableDates: [AvailableDate]?
    let fromCity, toCity: String?
    let priceInclude: [String]?

    enum CodingKeys: String, CodingKey {
        case id, title
        case fromDate = "from_date"
        case toDate = "to_date"
        case price
        case featureImage = "feature_image"
        case makkahHotel = "makkah_hotel"
        case makkahHotelID = "makkah_hotel_id"
        case makkahHotelStay = "makkah_hotel_stay"
        case makkahHotelStars = "makkah_hotel_stars"
        case makkahHotelDistance = "makkah_hotel_distance"
        case makkahHotelFacilities = "makkah_hotel_facilities"
        case madinahHotel = "madinah_hotel"
        case madinahHotelID = "madinah_hotel_id"
        case madinahHotelStay = "madinah_hotel_stay"
        case madinahHotelStars = "madinah_hotel_stars"
        case madinahHotelDistance = "madinah_hotel_distance"
        case madinahHotelFacilities = "madinah_hotel_facilities"
        case availableDates = "available_dates"
        case fromCity = "from_city"
        case toCity = "to_city"
        case priceInclude = "price_include"
    }
}

// MARK: - AvailableDate
struct AvailableDate: Codable {
    let ticketID: Int?
    let ticketPrice: Int?
    let packagePriceWithTicket: Int?
    let fromDate, toDate, value, dateRange: String?
    let days: String?

    enum CodingKeys: String, CodingKey {
        case ticketID = "ticket_id"
        case ticketPrice = "ticket_price"
        case packagePriceWithTicket = "package_price_with_ticket"
        case fromDate = "from_date"
        case toDate = "to_date"
        case value
        case dateRange = "date_range"
        case days
    }
}
