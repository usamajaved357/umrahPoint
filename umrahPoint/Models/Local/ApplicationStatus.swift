//
//  ApplicationStatus.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 25/03/2024.
//

import Foundation

struct ApplicationStatus {
    let number: Int?
    let applicationName : String?
    let payment: Payment?
    init(number: Int?, applicationName: String?, payment: Payment?){
        self.number = number
        self.applicationName = applicationName
        self.payment = payment
    }
}
