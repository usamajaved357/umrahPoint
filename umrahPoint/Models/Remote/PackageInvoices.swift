//
//  PackageInvoices.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/06/2024.
//

import Foundation

// MARK: - PackageInvoice
struct PackageInvoices: Codable {
    let success: Bool?
    let message: String?
    let data: PackageInvoicesData?
}

// MARK: - Package Invoices Data 
struct PackageInvoicesData: Codable {
    let invoiceID, invoiceDate, invoiceFromName, invoiceFromAddress: String?
    let invoiceToName, invoiceToPhone, invoiceTotal, invoiceBookingID: String?
    let packageType: String?
    let persons: Int?
    let amount: String?
    
    enum CodingKeys: String, CodingKey {
        case invoiceID = "invoice_id"
        case invoiceDate = "invoice_date"
        case invoiceFromName = "invoice_from_name"
        case invoiceFromAddress = "invoice_from_address"
        case invoiceToName = "invoice_to_name"
        case invoiceToPhone = "invoice_to_phone"
        case invoiceTotal = "invoice_total"
        case invoiceBookingID = "invoice_booking_id"
        case packageType = "package_type"
        case persons, amount
    }
}
