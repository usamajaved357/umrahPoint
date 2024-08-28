//
//  CustomPrices.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 19/05/2024.
//

import Foundation

struct CustomPrices {
    var serviceType : PaymentServices?
    var service : String?
    var person : Int?
    var servicePrice : Int?
    var days: Int?
    var suitName : String?
    var totalCharges : Int?
    var suitId: Int?
    init(serviceType: PaymentServices?, service: String?, person: Int?, servicePrice: Int?, days: Int?, suitName: String?, totalCharges: Int?, suitId: Int?) {
        self.serviceType = serviceType
        self.service = service
        self.person = person
        self.servicePrice = servicePrice
        self.days = days
        self.suitName = suitName
        self.totalCharges = totalCharges
        self.suitId = suitId
    }
}
