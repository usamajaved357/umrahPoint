//
//  PackageBookingDetails.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 08/06/2024.
//

import Foundation

// MARK: - PackageBookingDetails
struct PackageBookingDetails: Codable {
    let success: Bool?
    let message: String?
    let data: BookingDetailsData?
}

// MARK: - Booking Details Data
struct BookingDetailsData: Codable {
    let id: Int?
    let userCity: String?
    let featureImage: String?
    let status: String?
    let uid: Int?
    let paymentStatus: String?
    let amount, persons: Int?
    let bookingDate, days, fromCity, toCity: String?
    let fromDate, toDate, packageName, packageDuration: String?
    let roomPreference, transport, packageType: String?
    let logs: Logs?
    let invoices: [PackageInvoice]?
    let invoiceDetail: [InvoiceDetail]?
    let passports: [BookingPassport]?
    let paymentOptions: [PaymentOption]?
    enum CodingKeys: String, CodingKey {
        case id
        case userCity = "user_city"
        case featureImage = "feature_image"
        case status, uid
        case paymentStatus = "payment_status"
        case amount, persons
        case bookingDate = "booking_date"
        case days
        case fromCity = "from_city"
        case toCity = "to_city"
        case fromDate = "from_date"
        case toDate = "to_date"
        case packageName = "package_name"
        case packageDuration = "package_duration"
        case roomPreference = "room_preference"
        case transport
        case packageType = "package_type"
        case logs, invoices
        case invoiceDetail = "invoice_detail"
        case passports
        case paymentOptions = "payment_options"
    }
}

// MARK: - InvoiceDetail
struct InvoiceDetail: Codable {
    let uid, date, amount, invoiceFrom: String?
    let invoiceFromAddress, invoiceToName, invoiceToPhone, packageType: String?
    let persons: Int?
    enum CodingKeys: String, CodingKey {
        case uid, date, amount
        case invoiceFrom = "invoice_from"
        case invoiceFromAddress = "invoice_from_address"
        case invoiceToName = "invoice_to_name"
        case invoiceToPhone = "invoice_to_phone"
        case packageType = "package_type"
        case persons
    }
}

// MARK: - Invoice
struct PackageInvoice: Codable {
    let uid, date, amount: String?
}

// MARK: - Logs
struct Logs: Codable {
    let payment, visa, ticket, hotel, transport: Payment?
}

// MARK: - Payment
struct Payment: Codable {
    let statusCode: String?
    let status: String?
    let url: String?
    init(statusCode: String?, status: String?, url: String?){
        self.statusCode = statusCode
        self.status = status
        self.url = url
    }
    enum CodingKeys: String, CodingKey {
        case statusCode = "status_code"
        case status, url
    }
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let intStatusCode = try? container.decode(Int.self, forKey: .statusCode){
            statusCode = String(intStatusCode)
        } else if let stringStatusCode = try? container.decode(String.self, forKey: .statusCode){
            statusCode = stringStatusCode
        } else {
            statusCode = nil
        }
        status = try? container.decode(String.self, forKey: .status)
        url = try? container.decode(String.self, forKey: .url)
    }
}

// MARK: - Passport
struct BookingPassport: Codable {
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

// MARK: - PaymentOption
struct PaymentOption: Codable {
    let id: Int?
    let name, title, iban, accountNo: String?
    enum CodingKeys: String, CodingKey {
        case id, name, title, iban
        case accountNo = "account_no"
    }
}
