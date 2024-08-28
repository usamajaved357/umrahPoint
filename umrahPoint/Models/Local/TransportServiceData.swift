//
//  TransportServiceData.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/05/2024.
//

import Foundation

struct TransportServiceData {
    let transportCost : Int?
    let vehicleQuantity : String?
    let vehicleId : String?
    let transportFrom : Int?
    let transportTo: Int?
    let transportDate : String?
    let transportTime : String?
    init(transportCost: Int?, vehicleQuantity: String?, vehicleId: String?, transportFrom: Int?, transportTo: Int?, transportDate: String?, transportTime: String?){
        self.transportCost = transportCost
        self.vehicleQuantity = vehicleQuantity
        self.vehicleId = vehicleId
        self.transportFrom = transportFrom
        self.transportTo = transportTo
        self.transportDate = transportDate
        self.transportTime = transportTime
    }
}
