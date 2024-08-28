//
//  GetHotelsParams.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 19/05/2024.
//

import Foundation

struct GetHotelsParams {
    let persons : Int?
    let dateRange : String?
    let city : String?
    
    init(persons: Int?, dateRange: String?, city: String?){
        self.persons = persons
        self.dateRange = dateRange
        self.city = city
    }
}
