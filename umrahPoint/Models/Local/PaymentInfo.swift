//
//  PaymentInfo.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 22/03/2024.
//

import Foundation

struct PaymentInfo {
    let packageType : String
    let roomPreference : String
    let packageDuration : String
    let transportType : String
    let bookingDate : String
    let price : String
    let status : String
    init(packageType: String, roomPreference: String, packageDuration: String, transportType: String, bookingDate: String, price: String, status: String){
        self.packageType = packageType
        self.roomPreference = roomPreference
        self.packageDuration = packageDuration
        self.transportType = transportType
        self.bookingDate = bookingDate
        self.price = price
        self.status = status
    }
}
