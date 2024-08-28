//
//  TicketServiceData.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/05/2024.
//

import Foundation

struct TicketServiceData {
    let ticketID : Int?
    let ticketCost : Int?
    init(ticketID: Int?, ticketCost: Int?){
        self.ticketID = ticketID
        self.ticketCost = ticketCost
    }
}
