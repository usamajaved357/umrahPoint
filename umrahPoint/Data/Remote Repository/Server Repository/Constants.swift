//
//  Constants.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 26/04/2024.
//

import Foundation

struct Constants {
    
    //MARK: Base URL
    static let baseURL = "https://www.umrahpoint.com/api/"
    static let stripeBaseURL = "https://api.stripe.com/v1/"
    static let STRIPE_SECRET_KEY = "sk_test_47WLnrKYKZgZuc09bbclbDDB009VQkjSkK"
    static let STRIPE_PUBLISHABLE_KEY = "pk_test_zaDtpklS7dnhq1nQlAHLrs9700YJLjhHEZ"
    static let TERMS_AND_CONDITIONS = "https://umrahpoint.com/terms-and-conditions"
    static let FAQs = "https://umrahpoint.com/faq"
    static let whatsapp = "whatsapp://send?phone="
    static let call = "tel://"
    static let username = "umrahflex"
    static let instagram = "instagram://user?username="
    static let tiktok = "snssdk1128://user/profile/"
    
    //MARK: Parameters
    struct Parameters {
        static let type = "type"
        static let name = "name"
        static let email = "email"
        static let address = "address"
        static let phone = "phone"
        static let photo = "photo"
        static let city = "city"
        static let oldPassword = "old_password"
        static let company = "company"
        static let password = "password"
        static let userType = "user_type"
        static let profile = "profile"
        static let id = "id"
        static let cnic = "cnic"
        static let passports = "passports"
        static let persons = "persons"
        static let packageId = "package_id"
        static let totalCost = "total_cost"
        static let selectedDates = "selected_dates"
        static let roomPreference = "room_preference"
        static let paymentType = "payment_type"
        static let ticketId = "ticket_id"
        static let image = "image"
        static let payment_status = "payment_status"
        static let booking_id = "booking_id"
        static let customer = "customer"
        static let amount = "amount"
        static let currency = "currency"
        static let stripeToken = "stripeToken"
        static let from = "from"
        static let to = "to"
        static let date = "date"
        static let pickup_id = "pickup_id"
        static let total = "total"
        static let visa_cost = "visa_cost"
        static let ticket_cost = "ticket_cost"
        static let total_hotel_cost = "total_hotel_cost"
        static let transport_cost = "transport_cost"
        static let visa_service_id = "visa_service_id"
        static let visa_from = "visa_from"
        static let visa_to = "visa_to"
        static let payment_id = "payment_id"
        static let brand = "brand"
        static let charge_id = "charge_id"
        static let card_last_4_digit = "card_last_4_digit"
        static let date_from = "date_from"
        static let date_to = "date_to"
        static let suite_id = "suite_id"
        static let hotel_id = "hotel_id"
        static let hotel_cost = "hotel_cost"
        static let m_date_from = "m_date_from"
        static let m_date_to = "m_date_to"
        static let m_suite_id = "m_suite_id"
        static let m_hotel_id = "m_hotel_id"
        static let m_hotel_cost = "m_hotel_cost"
        static let other_date_from = "other_date_from"
        static let other_date_to = "other_date_to"
        static let other_suite_id = "other_suite_id"
        static let other_hotel_id = "other_hotel_id"
        static let other_hotel_cost = "other_hotel_cost"
        static let vehicles_quantity = "vehicles_quantity"
        static let vehicle_id = "vehicle_id"
        static let transport_from = "transport_from"
        static let transport_to = "transport_to"
        static let transport_date = "transport_date"
        static let transport_time = "transport_time"
        static let is_completed = "is_completed"
    }
    
    //MARK: The header fields
    enum HttpHeaderField: String {
        case accessToken = "X-Access-Token"
        case contentType = "Content-Type"
        case acceptType = "Accept"
        case acceptEncoding = "Accept-Encoding"
        case apiKey = "api-key"
        case authorization = "Authorization"
        case stripe_version = "Stripe-Version"
        case stripVersion_value = "2023-10-16"
    }
    
    //MARK: The content type (JSON)
    enum ContentType: String {
        case json = "application/json"
        case multipart = "multipart/form-data"
    }
}
