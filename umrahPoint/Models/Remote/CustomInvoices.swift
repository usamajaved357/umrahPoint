//
//  CustomInvoices.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/06/2024.
//

import Foundation

// MARK: - CustomInvoices
struct CustomInvoices: Codable {
    let success: Bool?
    let message: String?
    let data: CustomInvoicesData?
}

// MARK: - Custom Invoices Data
struct CustomInvoicesData: Codable {
    let invoiceID, bookingType, invoiceDate, invoiceFromName: String?
    let invoiceFromAddress, invoiceToName, invoiceToPhone, invoiceTotal: String?
    let servicesDetail: [ServicesDetail]?
    enum CodingKeys: String, CodingKey {
        case invoiceID = "invoice_id"
        case bookingType = "booking_type"
        case invoiceDate = "invoice_date"
        case invoiceFromName = "invoice_from_name"
        case invoiceFromAddress = "invoice_from_address"
        case invoiceToName = "invoice_to_name"
        case invoiceToPhone = "invoice_to_phone"
        case invoiceTotal = "invoice_total"
        case servicesDetail = "services_detail"
    }
}

// MARK: - ServicesDetail
struct ServicesDetail: Codable {
    let srNo: Int?
    let service, amount: String?
    enum CodingKeys: String, CodingKey {
        case srNo = "sr_no"
        case service, amount
    }
}
