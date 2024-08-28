//
//  Errors.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/03/2024.
//

import Foundation


//MARK: - RadioSelection
enum PaymentMethod :String {
    case card
    case bank
}

//MARK: - Errors
enum Errors : Error {
    case emptyUsernameField
    case emptyPasswordField
    case incorrectEmailFormat
    case incorrectPhoneNumberFormat
    case incorrectRecord
    case userNotExist
    case strongPasswordRequired
    case allFieldsAreRequired
    case bothPasswordNotMatched
    case oldAndNewPasswordsAreSame
    case passportName
    case passportPhone
    case passportImage
    
    var localizedErrors : String {
        switch self {
        case .emptyPasswordField:
            ErrorStrings.EMPTY_PASSWORD_FIELD
        case .emptyUsernameField:
            ErrorStrings.EMPTY_EMAIL_FIELD
        case .incorrectEmailFormat:
            ErrorStrings.INCORRECT_EMAIL_FORMAT
        case .incorrectRecord:
            ErrorStrings.INCORRECT_RECORDS
        case .userNotExist:
            ErrorStrings.USER_NOT_EXIST
        case .strongPasswordRequired:
            ErrorStrings.STRONG_PASSWORD_REQUIRED
        case .allFieldsAreRequired:
            ErrorStrings.TOAST_ALL_FIELDs
        case .bothPasswordNotMatched:
            ErrorStrings.BOTH_PASSWORD_NOT_MATCHED
        case .oldAndNewPasswordsAreSame:
            ErrorStrings.OLD_AND_NEW_PASSWORD_SAME
        case .passportName:
            ErrorStrings.PASSPORT_NAME
        case .passportPhone:
            ErrorStrings.PASSPORT_PHONE
        case .passportImage:
            ErrorStrings.PASSPORT_IMAGE
        case .incorrectPhoneNumberFormat:
            ErrorStrings.INCORRECT_PHONE_NO_FORMAT
        }
    }
}

//MARK: - Services Type
enum ServicesType: String {
    case VISA
    case TICKET
    case HOTEL
    case TRANSPORT
    
    var localizedString: String {
        switch self {
        case .VISA:
            return StringConstants.VISA
        case .TICKET:
            return StringConstants.TICKET
        case .HOTEL:
            return StringConstants.HOTEL
        case .TRANSPORT:
            return StringConstants.TRANSPORT
        }
    }
    
    init?(localizedString: String){
        switch localizedString {
        case StringConstants.VISA:
            self = .VISA
        case StringConstants.TICKET:
            self = .TICKET
        case StringConstants.HOTEL:
            self = .HOTEL
        case StringConstants.TRANSPORT:
            self = .TRANSPORT
        default:
            return nil
        }
    }
}

//MARK: - Change TableView
enum ChangeTableViewCell {
    case PAYMENT_INFO
    case VIEW_APPLICATION
    case INVOICES
    case APPLICATION_STATUS
    case DOCUMENTS
    case QUERIES
}

//MARK: - Booking Type
enum BookingTypes {
    case COMPLETED_PACKAGES_BOOKING
    case PACKAGE_BOOKING 
}

//MARK: - Show Features
enum ShowFeatures {
    case UMRAH_PACKAGE
    case UMRAH_PACKAGES_DETAILS
    case HOTEL_DETAILS 
}

//MARK: - Pick And Drop
enum PickAndDrop {
    case PICK
    case DROP
    case AIRPORT
}

//MARK: - Available Dates
enum AvailableDates {
    case TICKET
    case DATES
}

//MARK: - HotelType
enum HotelCityType {
    case Makkah
    case Madina 
}

enum DatePicker {
    case checkin
    case checkout
}

enum PaymentServices {
    case VISA
    case TICKET
    case HOTEL
    case TRANSPORT
}
