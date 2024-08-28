//
//  UpdatePayment.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 23/05/2024.
//

import Foundation

// MARK: - UpdatePayment
struct UpdatePayment: Codable {
    let success: Bool?
    let message: String?
    let data: PaymentData?
}

// MARK: - DataClass
struct PaymentData: Codable {
    let payment: String?
}
