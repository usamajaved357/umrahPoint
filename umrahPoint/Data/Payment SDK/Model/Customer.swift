//
//  Customer.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 24/05/2024.
//

import Foundation

// MARK: - Customer
struct Customer: Codable {
    let id, object: String?
    let balance, created: Int?
    let delinquent: Bool?
    let invoicePrefix: String?
    let livemode: Bool?
    let metadata: Metadata?
    let taxExempt: String?

    enum CodingKeys: String, CodingKey {
        case id, object, balance, created
        case delinquent
        case invoicePrefix = "invoice_prefix"
        case livemode, metadata
        case taxExempt = "tax_exempt"
    }
}
