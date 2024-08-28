//
//  EphemeralKeys.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 24/05/2024.
//

import Foundation

// MARK: - EphemeralKeys
struct EphemeralKeys: Codable {
    let id, object: String?
    let associatedObjects: [AssociatedObject]?
    let created, expires: Int?
    let livemode: Bool?
    let secret: String?

    enum CodingKeys: String, CodingKey {
        case id, object
        case associatedObjects = "associated_objects"
        case created, expires, livemode, secret
    }
}

// MARK: - AssociatedObject
struct AssociatedObject: Codable {
    let id, type: String?
}
