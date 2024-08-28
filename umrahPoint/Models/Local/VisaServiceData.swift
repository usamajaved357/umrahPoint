//
//  VisaServiceData.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/05/2024.
//

import Foundation

struct VisaServiceData {
    let visaCost : Int?
    let visaServiceID: Int?
    let visaFromCountry: Int?
    let visaToCountry : Int?
    init(visaCost: Int?, visaServiceID: Int?, visaFromCountry: Int?, visaToCountry: Int?){
        self.visaCost = visaCost
        self.visaServiceID = visaServiceID
        self.visaFromCountry = visaFromCountry
        self.visaToCountry = visaToCountry
    }
}
