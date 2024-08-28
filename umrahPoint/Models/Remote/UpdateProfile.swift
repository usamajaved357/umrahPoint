//
//  UpdateProfile.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/04/2024.
//

import Foundation

// MARK: - UpdateProfile
struct UpdateProfile: Codable {
    let success: Bool?
    let message: String?
    let data: UpdateProfileData?
}

// MARK: - DataClass
struct UpdateProfileData: Codable {
    let profile: UserProfile?
}
