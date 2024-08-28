//
//  PaymentIntentResponse.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 24/05/2024.
//

import Foundation

// MARK: - PaymentIntentResponse
struct PaymentIntentResponse: Codable {
    let id, object: String?
    let amount, amountCapturable: Int?
    let amountDetails: AmountDetails?
    let amountReceived: Int?
    let automaticPaymentMethods: AutomaticPaymentMethods?
    let captureMethod, clientSecret, confirmationMethod: String?
    let created: Int?
    let currency, customer: String?
    let livemode: Bool?
    let metadata: Metadata?
    let paymentMethodConfigurationDetails: PaymentMethodConfigurationDetails?
    let paymentMethodTypes: [String]?
    let status: String?

    enum CodingKeys: String, CodingKey {
        case id, object, amount
        case amountCapturable = "amount_capturable"
        case amountDetails = "amount_details"
        case amountReceived = "amount_received"
        case automaticPaymentMethods = "automatic_payment_methods"
        case captureMethod = "capture_method"
        case clientSecret = "client_secret"
        case confirmationMethod = "confirmation_method"
        case created, currency, customer
        case livemode, metadata
        case paymentMethodConfigurationDetails = "payment_method_configuration_details"
        case paymentMethodTypes = "payment_method_types"
        case status
    }
}

// MARK: - AmountDetails
struct AmountDetails: Codable {
    let tip: Metadata?
}

// MARK: - Metadata
struct Metadata: Codable {
}

// MARK: - AutomaticPaymentMethods
struct AutomaticPaymentMethods: Codable {
    let allowRedirects: String?
    let enabled: Bool?

    enum CodingKeys: String, CodingKey {
        case allowRedirects = "allow_redirects"
        case enabled
    }
}

// MARK: - PaymentMethodConfigurationDetails
struct PaymentMethodConfigurationDetails: Codable {
    let id: String?
}

