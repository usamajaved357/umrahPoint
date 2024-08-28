//
//  MakkahHotelServiceData.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/05/2024.
//

import Foundation

struct HotelServiceData {
    let dateFrom : String?
    let dateTo: String?
    let suidID: Int?
    let hotelID: Int?
    let hotelCost: Int?
    init(dateFrom: String?, dateTo: String?, suidID: Int?, hotelID: Int?, hotelCost: Int?){
        self.dateFrom = dateFrom
        self.dateTo = dateTo
        self.suidID = suidID
        self.hotelID = hotelID
        self.hotelCost = hotelCost
    }
}
