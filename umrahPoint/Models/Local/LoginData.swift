//
//  LoginData.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/04/2024.
//

import Foundation

struct LoginData {
    let email : String?
    let password : String?
    
    init(email: String?, password: String?){
        self.email = email
        self.password = password
    }
}
