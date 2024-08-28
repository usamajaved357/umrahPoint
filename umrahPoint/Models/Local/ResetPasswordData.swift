//
//  ResetPasswordData.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/04/2024.
//

import Foundation

struct ResetPasswordData {
    let email : String?
    let userType : String?
    
    init(email: String?, userType: String?){
        self.email = email
        self.userType = userType
    }
}
