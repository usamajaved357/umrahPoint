//
//  PaymentIntent.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 24/05/2024.
//

import Foundation
import Stripe

struct PaymentIntent {
    let amount : Int?
    let customerID : String?
    let currency : String?
    let secret : String?
    let description: String?
    init(amount: Int?, customerID: String?, currency: String?, secret: String?, description: String?) {
        self.amount = amount
        self.customerID = customerID
        self.currency = currency
        self.secret = secret
        self.description = description
    }
}
