//
//  DatesAvailable.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 23/04/2024.
//

import Foundation
struct DatesAvailable {
    var date : String?
    var days : String?
    var price : String?
    
    init(date: String? = nil, days: String? = nil, price: String? = nil){
        self.date = date
        self.days = days
        self.price = price
    }
}
