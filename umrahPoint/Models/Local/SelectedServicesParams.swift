//
//  SelectedServicesParams.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 31/05/2024.
//

import Foundation

struct SelectedServicesParams {
    let name : String?
    let email : String?
    let phone : String?
    let city : String?
    let paymentStatus : String?
    let persons : Int?
    let total : Int?
    let visaCost : Int?
    let ticketCost : Int?
    let totalHotelCost : Int?
    let transportCost : Int?
    let passsports : String?
    let visaServiceID : Int?
    let visaFrom : Int?
    let visaTo : Int?
    let paymentID : String?
    let brand : String?
    let chargeId : String?
    let cardLast4Digits : Int?
    let ticketID : Int?
    let makkahDateFrom: String?
    let makkahDateTo : String?
    let makkahSuitID : Int?
    let makkahHotelID : Int?
    let makkahHotelCost : Int?
    let madinaDateFrom : String?
    let madinaDateTo: String?
    let madinaSuitID: Int?
    let madinaHotelID : Int?
    let madinaHotelCost : Int?
    let otherDateFrom : String?
    let otherDateTo: String?
    let otherSuitID : Int?
    let otherHotelID: Int?
    let otherHotelCost: Int?
    let vehiclesQuantity : String?
    let vehicleIDs : String?
    let transportFrom : Int?
    let transportTo : Int?
    let transportDate: String?
    let transportTime : String?
    
    init(name: String?, email: String?, phone: String?, city: String?, paymentStatus: String?, persons: Int?, total: Int?, visaCost: Int?, ticketCost: Int?, totalHotelCost: Int?, transportCost: Int?, passsports: String?, visaServiceID: Int?, visaFrom: Int?, visaTo: Int?, paymentID: String?, brand: String?, chargeId: String?, cardLast4Digits: Int?, ticketID: Int?, makkahDateFrom: String?, makkahDateTo: String?, makkahSuitID: Int?, makkahHotelID: Int?, makkahHotelCost: Int?, madinaDateFrom: String?, madinaDateTo: String?, madinaSuitID: Int?, madinaHotelID: Int?, madinaHotelCost: Int?, otherDateFrom: String?, otherDateTo: String?, otherSuitID: Int?, otherHotelID: Int?, otherHotelCost: Int?, vehiclesQuantity: String?, vehicleIDs: String?, transportFrom: Int?, transportTo: Int?, transportDate: String?, transportTime: String?){
        self.name = name
        self.email = email
        self.phone = phone
        self.city = city
        self.paymentStatus = paymentStatus
        self.persons = persons
        self.total = total
        self.visaCost = visaCost
        self.ticketCost = ticketCost
        self.totalHotelCost = totalHotelCost
        self.transportCost = transportCost
        self.passsports = passsports
        self.visaServiceID = visaServiceID
        self.visaFrom = visaFrom
        self.visaTo = visaTo
        self.paymentID = paymentID
        self.brand = brand
        self.chargeId = chargeId
        self.cardLast4Digits = cardLast4Digits
        self.ticketID = ticketID
        self.makkahDateFrom = makkahDateFrom
        self.makkahDateTo = makkahDateTo
        self.makkahSuitID = makkahSuitID
        self.makkahHotelID = makkahHotelID
        self.makkahHotelCost = makkahHotelCost
        self.madinaDateFrom = madinaDateFrom
        self.madinaDateTo = madinaDateTo
        self.madinaSuitID = madinaSuitID
        self.madinaHotelID = madinaHotelID
        self.madinaHotelCost = madinaHotelCost
        self.otherDateFrom = otherDateFrom
        self.otherDateTo = otherDateTo
        self.otherSuitID = otherSuitID
        self.otherHotelID = otherHotelID
        self.otherHotelCost = otherHotelCost
        self.vehiclesQuantity = vehiclesQuantity
        self.vehicleIDs = vehicleIDs
        self.transportFrom = transportFrom
        self.transportTo = transportTo
        self.transportDate = transportDate
        self.transportTime = transportTime
    }
}
