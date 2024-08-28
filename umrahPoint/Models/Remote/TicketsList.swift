//
//  TicketsList.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 29/05/2024.
//

import Foundation

// MARK: - TicketsList
struct TicketDatesAndAirport: Codable {
    let success: Bool?
    let message: String?
    let data: TicketData?
}

// MARK: - DataClass
struct TicketData: Codable {
    let ticketList: [TicketList]?
    let airPortList: [AirPortList]?
    let availabaleDatesList: [AvailabaleDatesList]?

    enum CodingKeys: String, CodingKey {
        case ticketList = "ticket_list"
        case airPortList = "air_port_list"
        case availabaleDatesList = "availabale_dates_list"
    }
}

// MARK: - AirPortList
struct AirPortList: Codable, Displayable {
    let airPortID: Int?
    let airPortName, airPortCityCode: String?

    enum CodingKeys: String, CodingKey {
        case airPortID = "air_port_id"
        case airPortName = "air_port_name"
        case airPortCityCode = "air_port_city_code"
    }
    
    func displayText() -> String {
        return airPortName ?? ""
    }
}

// MARK: - AvailabaleDatesList
struct AvailabaleDatesList: Codable, Displayable {
    let ticketID: Int?
    let fromDateOrder, fromDate, toDate, days: String?
    let dateRangeValue: String?

    enum CodingKeys: String, CodingKey {
        case ticketID = "ticket_id"
        case fromDateOrder = "from_date_order"
        case fromDate = "from_date"
        case toDate = "to_date"
        case days
        case dateRangeValue = "date_range_value"
    }
    
    func displayText() -> String {
        let fromDate = fromDate ?? ""
        let toDate = toDate ?? ""
        let days = days ?? ""
        let selectedDate = "\(fromDate) TO \(toDate) \(days)"
        return selectedDate
    }
}

// MARK: - TicketList
struct TicketList: Codable {
    let ticketID, ticketPrice: Int?
    let airLineName: String?
    let airLineImage: String?
    let flightNo, fromDate, fromTime, fromCityCode: String?
    let arrivalTime, arrivalCityCode, toDate, toTime: String?
    let returningFromCityCod, returningArrivalTime, returningToCityCode: String?

    enum CodingKeys: String, CodingKey {
        case ticketID = "ticket_id"
        case ticketPrice = "ticket_price"
        case airLineName, airLineImage
        case flightNo = "flight_no"
        case fromDate = "from_date"
        case fromTime = "from_time"
        case fromCityCode = "from_city_code"
        case arrivalTime = "arrival_time"
        case arrivalCityCode = "arrival_city_code"
        case toDate = "to_date"
        case toTime = "to_time"
        case returningFromCityCod = "returning_from_city_cod"
        case returningArrivalTime = "returning_arrival_time"
        case returningToCityCode = "returning_to_city_code"
    }
}
