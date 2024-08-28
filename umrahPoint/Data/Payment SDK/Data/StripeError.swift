//
//  StripeError.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 25/05/2024.
//

import Foundation

// MARK: - StripeError
struct StripeError: Error, Codable {
    let error: PaymentError?
}

// MARK: - Error
struct PaymentError: Codable {
    let message, type: String?
}
