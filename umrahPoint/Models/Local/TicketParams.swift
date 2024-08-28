//
//  TicketParams.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 29/05/2024.
//

import Foundation

struct TicketParams {
    let fromAirportID: Int?
    let toAirportID: Int?
    let ticketDate: String?
    let noOfTickets: Int?
    init(fromAirportID: Int?, toAirportID: Int?, ticketDate: String?, noOfTickets: Int?){
        self.fromAirportID = fromAirportID
        self.toAirportID = toAirportID
        self.ticketDate = ticketDate
        self.noOfTickets = noOfTickets
    }
}
