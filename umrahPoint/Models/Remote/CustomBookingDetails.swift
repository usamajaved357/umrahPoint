//
//  CustomBookingDetails.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 09/06/2024.
//

import Foundation

// MARK: - CustomBookingDetails
struct CustomBookingDetails: Codable {
    let success: Bool?
    let message: String?
    let data: CustomDetailsData?
}

// MARK: - DataClass
struct CustomDetailsData: Codable {
    let paymentInfo: [CustomPaymentInfo]?
    let visaDetails: [VisaDetail]?
    let ticketDetails: [TicketDetail]?
    let hotelDetails: [HotelDetail]?
    let transportDetails: [TransportDetail]?
    let invoiceInfo: [InvoiceInfo]?
    let availedServicesInv: AvailedServicesInvoice?
    let id: Int?
    let uid: String?
    let applicationStatus: CustomApplicationStatus?
    let passports: [CustomPassport]?

    enum CodingKeys: String, CodingKey {
        case paymentInfo = "payment_info"
        case visaDetails = "visa_details"
        case ticketDetails = "ticket_details"
        case hotelDetails = "hotel_details"
        case transportDetails = "transport_details"
        case invoiceInfo = "invoice_info"
        case availedServicesInv = "availed_services_inv"
        case id, uid
        case applicationStatus = "application_status"
        case passports
    }
}

// MARK: - ApplicationStatus
struct CustomApplicationStatus: Codable {
    let payment: String?
    let paymentDownloadLink: String?
    let visa, visaDownloadLink, ticket, ticketDownloadLink: String?
    let hotel, hotelDownloadLink, transport, transportDownloadLink: String?

    enum CodingKeys: String, CodingKey {
        case payment
        case paymentDownloadLink = "payment_download_link"
        case visa
        case visaDownloadLink = "visa_download_link"
        case ticket
        case ticketDownloadLink = "ticket_download_link"
        case hotel
        case hotelDownloadLink = "hotel_download_link"
        case transport
        case transportDownloadLink = "transport_download_link"
    }
}

// MARK: - AvailedServicesInv
struct AvailedServicesInvoice: Codable {
    let visa, ticket: Ticket?
    let hotel: Ticket?
    let transport: Ticket?
    let otherInfo: OtherInfo?

    enum CodingKeys: String, CodingKey {
        case visa, ticket, hotel, transport
        case otherInfo = "other_info"
    }
}

// MARK: - Hotel
//struct Hotel: Codable {
//    let totalAmount: Int?
//
//    enum CodingKeys: String, CodingKey {
//        case totalAmount = "total_amount"
//    }
//}

// MARK: - OtherInfo
struct OtherInfo: Codable {
    let totalAmount, bookingType, invoiceDate, fromName: String?
    let fromAddress, toName, toPhone: String?

    enum CodingKeys: String, CodingKey {
        case totalAmount = "total_amount"
        case bookingType = "booking_type"
        case invoiceDate = "invoice_date"
        case fromName = "from_name"
        case fromAddress = "from_address"
        case toName = "to_name"
        case toPhone = "to_phone"
    }
}

// MARK: - Ticket
struct Ticket: Codable {
    let totalAmount: String?
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let intTotalAmount = try? container.decode(Int.self, forKey: .totalAmount){
            totalAmount = String(intTotalAmount)
        } else if let stringTotalAmount = try? container.decode(String.self, forKey: .totalAmount){
            totalAmount = stringTotalAmount
        } else {
            totalAmount = nil
        }
    }
    enum CodingKeys: String, CodingKey {
        case totalAmount = "total_amount"
    }
}

// MARK: - HotelDetail
struct HotelDetail: Codable {
    let hotelCity, hotelName, from, to: String?
    let noOfRooms: Int?
    let amount, status: String?

    enum CodingKeys: String, CodingKey {
        case hotelCity = "hotel_city"
        case hotelName = "hotel_name"
        case from, to
        case noOfRooms = "no_of_rooms"
        case amount, status
    }
}

// MARK: - InvoiceInfo
struct InvoiceInfo: Codable {
    let id, paymentMedium, date, amount: String?

    enum CodingKeys: String, CodingKey {
        case id
        case paymentMedium = "payment_medium"
        case date, amount
    }
}

// MARK: - Passport
struct CustomPassport: Codable {
    let id: Int?
    let passportImg: String?
    let visaImg, visaDownloadLink, status, passportStatus: String?
    let name, email, phone: String?

    enum CodingKeys: String, CodingKey {
        case id
        case passportImg = "passport_img"
        case visaImg = "visa_img"
        case visaDownloadLink = "visa_download_link"
        case status
        case passportStatus = "passport_status"
        case name, email, phone
    }
}

// MARK: - PaymentInfo
struct CustomPaymentInfo: Codable {
    let acquiredServices, amount: String?
    let persons: Int?
    let status, bookingDate: String?

    enum CodingKeys: String, CodingKey {
        case acquiredServices = "acquired_services"
        case amount, persons, status
        case bookingDate = "booking_date"
    }
}

// MARK: - TicketDetail
struct TicketDetail: Codable {
    let departure, airline, from, to: String?
    let returning, returningAirline, returningFrom, returningTo: String?
    let price, status: String?

    enum CodingKeys: String, CodingKey {
        case departure, airline, from, to, returning
        case returningAirline = "returning_airline"
        case returningFrom = "returning_from"
        case returningTo = "returning_to"
        case price, status
    }
}

// MARK: - TransportDetail
struct TransportDetail: Codable {
    let from, to, vehicle, quantity: String?
    let status: String?
}

// MARK: - VisaDetail
struct VisaDetail: Codable {
    let from, to, amount, status: String?
}
