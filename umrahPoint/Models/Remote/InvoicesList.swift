//
//  InvoicesList.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 06/06/2024.
//

import Foundation

// MARK: - InvoicesList
struct InvoicesList: Codable {
    let success: Bool?
    let message: String?
    let data: InvoiceData?
}

// MARK: - DataClass
struct InvoiceData: Codable {
    let invoices: [Invoice]?
}

// MARK: - Invoice
struct Invoice: Codable {
    let invoiceID, date, bookingID, type, amount, status, detailLink: String?
    enum CodingKeys: String, CodingKey {
        case invoiceID = "invoice_id"
        case date
        case bookingID = "booking_id"
        case type, amount, status
        case detailLink = "detail_link"
    }
}
