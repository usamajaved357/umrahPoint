//
//  ContactDetails.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 06/06/2024.
//

import Foundation

// MARK: - ContactDetails
struct ContactDetails: Codable {
    let success: Bool?
    let message: String?
    let data: ContactsData?
}

// MARK: - DataClass
struct ContactsData: Codable {
    let companyNumber, companyNumberD, postelAddress, infoEmail: String?
    let contactEmail, currency, currencySymbol: String?
    let facebookURL, twitterURL, instagramURL, linkedinURL: String?
    let youtubeURL, ticktokURL, liveChatLink: String?

    enum CodingKeys: String, CodingKey {
        case companyNumber = "company_number"
        case companyNumberD = "company_number_d"
        case postelAddress = "postel_address"
        case infoEmail = "info_email"
        case contactEmail = "contact_email"
        case currency
        case currencySymbol = "currency_symbol"
        case facebookURL = "facebook_url"
        case twitterURL = "twitter_url"
        case instagramURL = "instagram_url"
        case linkedinURL = "linkedin_url"
        case youtubeURL = "youtube_url"
        case ticktokURL = "ticktok_url"
        case liveChatLink = "live_chat_link"
    }
}
