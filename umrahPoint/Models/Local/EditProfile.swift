//
//  EditProfile.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/04/2024.
//

import Foundation

struct EditProfile {
    let type : String?
    let name : String?
    let email : String?
    let phone : String?
    let city : String?
    let photo : String?
    let oldPassword : String?
    let password : String?
    let cnic : String?
    
    init(type: String?, name: String?, email: String?, phone: String?, city: String?, photo: String?, oldPassword: String?, password: String?, cnic: String?){
        self.type = type
        self.name = name
        self.email = email
        self.phone = phone
        self.city = city
        self.photo = photo
        self.oldPassword = oldPassword
        self.password = password
        self.cnic = cnic
    }
}
