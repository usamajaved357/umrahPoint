//
//  Charges.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 27/05/2024.
//

import Foundation

struct Charges {
    let service : String?
    let charges : Int?
    init(service: String?, charges: Int?){
        self.service = service
        self.charges = charges
    }
}
