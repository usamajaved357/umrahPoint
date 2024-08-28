//
//  ApiRouter.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 26/04/2024.
//

import Foundation
import Alamofire
enum ApiRouter : URLRequestConvertible {
    case login(data: LoginData)
    case signup(data:SignUpData)
    case resetPassword(data: ResetPasswordData)
    case logout
    case showProfile
    case getPackageListing
    case getHotelDetails(id:Int)
    case getCities
    case updateProfile(data: EditProfile)
    case applyPackageGet(ticketID:Int, packageID:Int)
    case postApplyPackages(data:ApplyPackageParam)
    case getVisaDetails
    case getHotels(data: GetHotelsParams)
    case updateCardPayment(bookingID: Int, status: String)
    case getTransportList(pickupID: Int?, dropoffID: Int?, date: String?)
    case getPickUpPlaces
    case getDropOffPlaces(pickupID: Int?)
    case getTicketDatesAndAirports(token: String)
    case getTicketsList(data: TicketParams)
    case saveCustomBookingData(data: SelectedServicesParams)
    case getDateListFromAirport(id: Int)
    case getFilterPackages(ticketId: Int, airportId: Int)
    case getPackageBookings
    case searchPacakgeBooking(uid: String)
    case completePackageBooking(status: Int, bookingID: Int)
    case getCustomBookings
    case searchCustomBooking(uid: String)
    case completeCustomBooking(status: Int, bookingID: Int)
    case getContactDetails
    case completedPackageBookings
    case filterCompletedPackageBookings(uid: String)
    case completedCustomBookings
    case filterCompletedCustomBookings(uid: String)
    case getInvoicesList
    case filterInvoices(id:String)
    case packaeBookingDetails(id: Int)
    case customBookingDetails(id: Int)
    
    //MARK: - URL Request
    func asURLRequest() throws -> URLRequest {
        let token = UserDefaults.standard.string(forKey: UserdefaultKeys.ACCESS_TOKEN) ?? ""
        let baseURL = URL(string: Constants.baseURL)!
        let url = baseURL.absoluteString + path
        guard let completeURL = URL(string: url) else {
            fatalError("Invalid URL: \(url)")
        }
        var urlRequest = URLRequest(url: completeURL)
        urlRequest.httpMethod = method.rawValue
        switch self {
        default:
            urlRequest.setValue(Constants.ContentType.json.rawValue, forHTTPHeaderField: Constants.HttpHeaderField.acceptType.rawValue)
            urlRequest.setValue(Constants.ContentType.json.rawValue, forHTTPHeaderField: Constants.HttpHeaderField.contentType.rawValue)
            urlRequest.setValue(token, forHTTPHeaderField: Constants.HttpHeaderField.accessToken.rawValue)
        }
        ///Encoding
        let encoding: ParameterEncoding = {
            switch method {
            case .get:
                return JSONEncoding.default
            case .post:
                return JSONEncoding.default
            case .delete:
                return URLEncoding.default
            case .patch:
                return JSONEncoding.default
            default:
                return JSONEncoding.default
            }
        }()
        let encodedURL = try encoding.encode(urlRequest, with: parameters)
        return encodedURL
    }
    
    //MARK: - Method
    private var method : HTTPMethod {
        switch self {
        case .login:
            return .post
        case .signup:
            return .post
        case .resetPassword:
            return .post
        case .updateProfile:
            return .post
        case .logout:
            return .post
        case .showProfile:
            return .get
        case .getCities:
            return .get
        case .getPackageListing:
            return .get
        case .getHotelDetails:
            return .get
        case .applyPackageGet:
            return .get
        case .postApplyPackages:
            return .post
        case .getVisaDetails:
            return .get
        case .getHotels:
            return .post
        case .updateCardPayment:
            return .post
        case .getTransportList:
            return .post
        case .getPickUpPlaces:
            return .post
        case .getDropOffPlaces:
            return .post
        case .getTicketDatesAndAirports:
            return .post
        case .getTicketsList:
            return .post
        case .saveCustomBookingData:
            return .post
        case .getDateListFromAirport:
            return .get
        case .getFilterPackages:
            return .get
        case .getPackageBookings:
            return .get
        case .searchPacakgeBooking:
            return .get
        case .completePackageBooking:
            return .post
        case .getCustomBookings:
            return .get
        case .searchCustomBooking:
            return .get
        case .completeCustomBooking:
            return .post
        case .getContactDetails:
            return .get
        case .completedPackageBookings:
            return .get
        case .filterCompletedPackageBookings:
            return .get
        case .completedCustomBookings:
            return .get
        case .filterCompletedCustomBookings:
            return .get
        case .getInvoicesList:
            return .get
        case .filterInvoices:
            return .get
        case .packaeBookingDetails:
            return .get
        case .customBookingDetails:
            return .get
        }
    }
    
    //MARK: - Path
    private var path : String {
        switch self {
        case .login:
            return "user/login"
        case .signup:
            return "user/signup"
        case .resetPassword:
            return "reset-password"
        case .logout:
            return "user/logout"
        case .showProfile:
            return "user/profile"
        case .updateProfile:
            return "user/profile/update"
        case .getCities:
            return "cities"
        case .getPackageListing:
            return "packages"
        case .getHotelDetails(let id):
            return URLModifier.modifiedHotelDetailsURL(id: id)
        case .applyPackageGet(let tickedID, let packageID):
            return URLModifier.modifiedApplyPackageGetURL(tickedID: tickedID, packageID: packageID)
        case .postApplyPackages:
            return "package/apply"
        case .getVisaDetails:
            return "getVisaDetails"
        case .getHotels(let data):
            return URLModifier.modifiedGetHotelsURL(data: data)
        case .updateCardPayment:
            return "booking/updateCardPayment"
        case .getTransportList:
            return "getTransports"
        case .getPickUpPlaces:
            return "getPickUpPlaces"
        case .getDropOffPlaces:
            return "getDropOffPlaces"
        case .getTicketDatesAndAirports:
            return "getTickets"
        case .getTicketsList(let data):
            return URLModifier.modifiedGetTicketsListURL(data: data)
        case .saveCustomBookingData:
            return "saveCusBookingData"
        case .getDateListFromAirport(let id):
            return URLModifier.modifiedGetDateListForAirportURL(with: id)
        case .getFilterPackages(let ticketId, let airportId):
            return URLModifier.modifiedGetFilterPacakgesURL(ticketId: ticketId, airportId: airportId)
        case .getPackageBookings:
            return "user/package/bookings"
        case .searchPacakgeBooking(let uid):
            return URLModifier.modifiedSearchPackageBookingURL(uid: uid)
        case .completePackageBooking:
            return "user/package/mark-booking-complete"
        case .getCustomBookings:
            return "user/getCustomBookingsList"
        case .searchCustomBooking(let uid):
            return URLModifier.modifiedSearchCustomBookingURL(uid: uid)
        case .completeCustomBooking:
            return "user/custom/mark-custom-booking-complete"
        case .getContactDetails:
            return "get-contact-details"
        case .completedPackageBookings:
            return "user/package/completed-bookings"
        case .filterCompletedPackageBookings(let uid):
            return URLModifier.modifiedFilterCompletedPackageBookingsURL(uid: uid)
        case .completedCustomBookings:
            return "user/getCompletedCustomBookingsList"
        case .filterCompletedCustomBookings(let uid):
            return URLModifier.modifiedFilterCompletedCustomBookingsURL(uid: uid)
        case .getInvoicesList:
            return "user/getInvoiceList"
        case .filterInvoices(let id):
            return URLModifier.modifiedFilterInvoicesURL(id: id)
        case .packaeBookingDetails(let id):
            return URLModifier.modifiedPackageBookingDetailsURL(id: id)
        case .customBookingDetails(let id):
            return URLModifier.modifiedCustomBookingDetailsURL(id: id)
        }
    }
    
    //MARK: - Parameters
    private var parameters : Parameters? {
        switch self {
        case .login(let data):
            return [
                Constants.Parameters.email : data.email ?? "",
                Constants.Parameters.password : data.password ?? ""
            ]
        case .signup(let data):
            return [
                Constants.Parameters.name : data.name ?? "",
                Constants.Parameters.phone : data.phone ?? "",
                Constants.Parameters.email : data.email ?? "",
                Constants.Parameters.city : data.city ?? "",
                Constants.Parameters.address : data.address ?? "",
                Constants.Parameters.company : data.company ?? ""
            ]
        case .resetPassword(let data):
            return [
                Constants.Parameters.email : data.email ?? "",
                Constants.Parameters.userType : data.userType ?? ""
            ]
        case .updateProfile(let data):
            if data.type == Constants.Parameters.password {
                return [
                    Constants.Parameters.type : data.type ?? "",
                    Constants.Parameters.oldPassword : data.oldPassword ?? "",
                    Constants.Parameters.password : data.password ?? ""
                ]
            } else if data.type == Constants.Parameters.profile {
                return [
                    Constants.Parameters.type : data.type ?? "",
                    Constants.Parameters.name : data.name ?? "",
                    Constants.Parameters.phone : data.phone ?? "",
                    Constants.Parameters.city : data.city ?? "",
                    Constants.Parameters.photo : data.photo ?? "",
                    Constants.Parameters.oldPassword : data.oldPassword ?? "",
                    Constants.Parameters.password : data.password ?? "",
                    Constants.Parameters.cnic : data.cnic ?? ""
                ]
            } else {
                return nil
            }
            
        case .postApplyPackages(let data):
             return [
                Constants.Parameters.name : data.name ?? "",
                Constants.Parameters.email : data.email ?? "",
                Constants.Parameters.phone : data.phone?.toInt() ?? 0,
                Constants.Parameters.city : data.city ?? "",
                Constants.Parameters.passports : data.passport ?? "",
                Constants.Parameters.persons : data.persons ?? 0,
                Constants.Parameters.packageId : data.packageID ?? 0,
                Constants.Parameters.totalCost : data.totalCost ?? 0,
                Constants.Parameters.selectedDates : data.selectedDates ?? "",
                Constants.Parameters.roomPreference : data.roomPreference ?? "",
                Constants.Parameters.paymentType : data.paymentType ?? "",
                Constants.Parameters.ticketId : data.ticketID ?? 0
            ]
            
        case .updateCardPayment(let bookingID, let status):
            return [
                Constants.Parameters.booking_id : bookingID,
                Constants.Parameters.payment_status : status
            ]
            
        case .getTransportList(let pickupID, let dropoffID, let date):
            return [
                Constants.Parameters.from : pickupID ?? 0,
                Constants.Parameters.to : dropoffID ?? 0,
                Constants.Parameters.date : date ?? ""
            ]
        case .getDropOffPlaces(let pickupID):
            return [
                Constants.Parameters.pickup_id : pickupID ?? 0
            ]
        case .saveCustomBookingData(let data):
            return [
                Constants.Parameters.name : data.name ?? "",
                Constants.Parameters.email : data.email ?? "",
                Constants.Parameters.city : data.city ?? "",
                Constants.Parameters.phone : data.phone ?? "",
                Constants.Parameters.payment_status : data.paymentStatus ?? "",
                Constants.Parameters.persons : data.persons ?? 0,
                Constants.Parameters.total : data.total ?? 0,
                Constants.Parameters.visa_cost : data.visaCost ?? 0,
                Constants.Parameters.ticket_cost : data.ticketCost ?? 0,
                Constants.Parameters.total_hotel_cost : data.totalHotelCost ?? 0,
                Constants.Parameters.transport_cost : data.transportCost ?? 0,
                Constants.Parameters.passports : data.passsports ?? "",
                Constants.Parameters.visa_service_id : data.visaServiceID ?? 0,
                Constants.Parameters.visa_from : data.visaFrom ?? 0,
                Constants.Parameters.visa_to : data.visaTo ?? 0,
                Constants.Parameters.payment_id : data.paymentID ?? "0",
                Constants.Parameters.brand : data.brand ?? "0",
                Constants.Parameters.charge_id : data.chargeId ?? "0",
                Constants.Parameters.card_last_4_digit : data.cardLast4Digits ?? 0,
                Constants.Parameters.ticketId : data.ticketID ?? 0,
                Constants.Parameters.date_from : data.makkahDateFrom ?? "",
                Constants.Parameters.date_to : data.makkahDateTo ?? "",
                Constants.Parameters.suite_id : data.makkahSuitID ?? 0,
                Constants.Parameters.hotel_id : data.makkahHotelID ?? 0,
                Constants.Parameters.hotel_cost : data.makkahHotelCost ?? 0,
                Constants.Parameters.m_date_from : data.madinaDateFrom ?? "",
                Constants.Parameters.m_date_to : data.madinaDateTo ?? "",
                Constants.Parameters.m_suite_id : data.madinaSuitID ?? 0,
                Constants.Parameters.m_hotel_id : data.madinaHotelID ?? 0,
                Constants.Parameters.m_hotel_cost : data.madinaHotelCost ?? 0,
                Constants.Parameters.other_date_from : data.otherDateFrom ?? "",
                Constants.Parameters.other_date_to : data.otherDateTo ?? "",
                Constants.Parameters.other_suite_id : data.otherSuitID ?? 0,
                Constants.Parameters.other_hotel_id : data.otherHotelID ?? 0,
                Constants.Parameters.other_hotel_cost : data.otherHotelCost ?? 0,
                Constants.Parameters.vehicles_quantity : data.vehiclesQuantity ?? "",
                Constants.Parameters.vehicle_id : data.vehicleIDs ?? "",
                Constants.Parameters.transport_from : data.transportFrom ?? 0,
                Constants.Parameters.transport_to : data.transportTo ?? 0,
                Constants.Parameters.transport_date : data.transportDate ?? "",
                Constants.Parameters.transport_time : data.transportTime ?? ""
            ]
        case .completePackageBooking(let status, let bookingID):
            return [
                Constants.Parameters.booking_id : bookingID,
                Constants.Parameters.is_completed : status
            ]
            
        case .completeCustomBooking(let status, let bookingID):
            return [
                Constants.Parameters.booking_id : bookingID,
                Constants.Parameters.is_completed : status
            ]
        case .logout:
            return nil
        case .showProfile:
            return nil
        case .getCities:
            return nil
        case .getPackageListing:
            return nil
        case .getHotelDetails:
            return nil
        case .applyPackageGet:
            return nil
        case .getVisaDetails:
            return nil
        case .getHotels:
            return nil
        case .getPickUpPlaces:
            return nil
        case .getTicketDatesAndAirports:
            return nil
        case .getTicketsList:
            return nil
        case .getDateListFromAirport:
            return nil
        case .getFilterPackages:
            return nil
        case .getPackageBookings:
            return nil
        case .searchPacakgeBooking:
            return nil
        case .getCustomBookings:
            return nil
        case .searchCustomBooking:
            return nil
        case .getContactDetails:
            return nil 
        case .completedPackageBookings:
            return nil
        case .filterCompletedPackageBookings:
            return nil
        case .completedCustomBookings:
            return nil
        case .filterCompletedCustomBookings:
            return nil
        case .getInvoicesList:
            return nil
        case .filterInvoices:
            return nil
        case .packaeBookingDetails:
            return nil
        case .customBookingDetails:
            return nil
        }
    }
}
