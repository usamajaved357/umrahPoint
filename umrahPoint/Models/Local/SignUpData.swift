//
//  SignUpData.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 29/04/2024.
//

import Foundation
struct SignUpData {
    var name : String?
    var email : String?
    var phone : String?
    var city : String?
    var company : String?
    var address : String?
    
    init(name: String?, email: String?, phone: String?, city: String?, company: String?, address: String?){
        self.name = name
        self.email = email
        self.phone = phone
        self.city = city
        self.company = company
        self.address = address
    }
}
