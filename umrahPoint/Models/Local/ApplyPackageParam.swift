//
//  UploadPassport.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 16/05/2024.
//

import Foundation

struct ApplyPackageParam {
    let name, email, phone, city : String?
    let passport : String?
    let persons, packageID, totalCost, ticketID : Int?
    let selectedDates, roomPreference, paymentType : String?
    init(name: String?, email: String?, phone: String?, city: String?, passport: String?, persons: Int?, packageID: Int?, totalCost: Int?, ticketID: Int?, selectedDates: String?, roomPreference: String?, paymentType: String?){
        self.name = name
        self.email = email
        self.phone = phone
        self.city = city
        self.passport = passport
        self.persons = persons
        self.packageID = packageID
        self.totalCost = totalCost
        self.ticketID = ticketID
        self.selectedDates = selectedDates
        self.roomPreference = roomPreference
        self.paymentType = paymentType
    }
}

struct Passport {
    let name, image, email, phone: String?
    init(name: String?, image: String?, email: String?, phone: String?){
        self.name = name
        self.image = image
        self.email = email
        self.phone = phone
    }
}
