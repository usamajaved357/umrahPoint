//
//  Login.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/04/2024.
//

import Foundation

// MARK: - Login
struct Login: Codable {
    let success: Bool?
    let message: String?
    let data: LoginDataClass?
}

// MARK: - DataClass
struct LoginDataClass: Codable {
    let token: String?
    let profile: UserProfile?
}
