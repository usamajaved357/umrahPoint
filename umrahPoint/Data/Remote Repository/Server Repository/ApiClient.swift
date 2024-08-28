//
//  ApiClient.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 26/04/2024.
//

import Foundation
import Alamofire

class ApiClient : BaseApiClient {
    
    static func login(for data:LoginData, completion: @escaping (Result<Login, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.login(data: data), completion: completion)
    }
    
    static func signup(for data:SignUpData, completion: @escaping (Result<SignUp, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.signup(data: data), completion: completion)
    }
    
    static func logout(completion: @escaping (Result<Logout, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.logout, completion: completion)
    }
    
    static func resetPassword(for data:ResetPasswordData, completion: @escaping (Result<ResetPassword, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.resetPassword(data: data), completion: completion)
    }
    
    static func getCities(completion:@escaping (Result<Cities, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getCities, completion: completion)
    }
    
    static func showProfile(completion:@escaping (Result<Profile, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.showProfile, completion: completion)
    }
    
    static func updateProfile(for data:EditProfile, completion: @escaping (Result<UpdateProfile, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.updateProfile(data: data), completion: completion)
    }
    
    static func getPackagesList(completion: @escaping (Result<PackagesList, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getPackageListing, completion: completion)
    }
    
    static func getHotelDetails(for id: Int, completion: @escaping (Result<HotelDetails, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getHotelDetails(id: id), completion: completion)
    }
    
    static func applyPackageGet(tickedID: Int, packageID: Int, completion: @escaping (Result<ApplyPackageGet, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.applyPackageGet(ticketID: tickedID, packageID: packageID), completion: completion)
    }
    
    static func applyPackages(data : ApplyPackageParam, completion: @escaping (Result<ApplyPackagePost, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.postApplyPackages(data: data), completion: completion)
    }
    
    static func getVisaDetails(completion: @escaping (Result<VisaDetails, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getVisaDetails, completion: completion)
    }
    
    static func getHotels(data:GetHotelsParams, completion: @escaping (Result<CustomHotels, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getHotels(data: data), completion: completion)
    }
    
    static func updateCardPayment(bookingID: Int, status: String, completion: @escaping (Result<UpdatePayment, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.updateCardPayment(bookingID: bookingID, status: status), completion: completion)
    }
    
    static func getTransportList(pickupID:Int?, dropoffID:Int?, date:String?, completion: @escaping (Result<TransportList, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getTransportList(pickupID: pickupID, dropoffID: dropoffID, date: date), completion: completion)
    }
    
    static func getPickupPlaces(completion :@escaping (Result<PickupPlaces, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getPickUpPlaces, completion: completion)
    }
    
    static func getDropOffPlaces(pickupID: Int?, completion:@escaping (Result<DropOffPlaces, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getDropOffPlaces(pickupID: pickupID), completion: completion)
    }
    
    static func getTicketDatesAndAirPort(completion:@escaping (Result<TicketDatesAndAirport, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getTicketDatesAndAirports(token: ""), completion: completion)
    }
    
    static func getTicketsList(data: TicketParams, completion:@escaping (Result<TicketDatesAndAirport, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getTicketsList(data: data), completion: completion)
    }
    
    static func saveCustomBooking(data: SelectedServicesParams, completion:@escaping (Result<SaveCustomBooking, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.saveCustomBookingData(data: data), completion: completion)
    }
    
    static func getDateListForAirport(airportID: Int, completion:@escaping (Result<DateListAirport, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getDateListFromAirport(id: airportID), completion: completion)
    }
    
    static func getFilterPackages(ticketId:Int, airportId:Int, completion:@escaping (Result<PackagesList, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getFilterPackages(ticketId: ticketId, airportId: airportId), completion: completion)
    }
    
    static func getPackageBookings(completion: @escaping (Result<PackageBooking, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getPackageBookings, completion: completion)
    }
    
    static func searchPackageBooking(uid: String, completion: @escaping (Result<PackageBooking, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.searchPacakgeBooking(uid: uid), completion: completion)
    }
    
    static func completePackageBooking(status: Int, bookingID: Int, completion: @escaping (Result<CompleteBooking, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.completePackageBooking(status: status, bookingID: bookingID), completion: completion)
    }
    
    static func getCustomBookings(completion: @escaping (Result<CustomBooking, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getCustomBookings, completion: completion)
    }
    
    static func searchCustomBooking(uid: String, completion: @escaping (Result<CustomBooking, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.searchCustomBooking(uid: uid), completion: completion)
    }
    
    static func completeCustomBooking(status: Int, bookingID: Int, completion: @escaping (Result<CompleteBooking, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.completeCustomBooking(status: status, bookingID: bookingID), completion: completion)
    }
    
    static func getContactDetails(completion: @escaping (Result<ContactDetails, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getContactDetails, completion: completion)
    }
    
    static func completedPackageBookings(completion: @escaping (Result<PackageBooking, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.completedPackageBookings, completion: completion)
    }
    
    static func filterCompletedPackageBookings(uid: String, completion: @escaping (Result<PackageBooking, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.filterCompletedPackageBookings(uid: uid), completion: completion)
    }
    
    static func completedCustomBookings(completion: @escaping (Result<CustomBooking, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.completedCustomBookings, completion: completion)
    }
    
    static func filterCompletedCustomBookings(uid: String, completion: @escaping (Result<CustomBooking, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.filterCompletedCustomBookings(uid: uid), completion: completion)
    }
    
    static func getInvoicesList(completion: @escaping (Result<InvoicesList, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.getInvoicesList, completion: completion)
    }
    
    static func filterInvoices(id: String, completion: @escaping (Result<InvoicesList, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.filterInvoices(id: id), completion: completion)
    }
    
    static func packageBookingDetails(id: Int, completion: @escaping (Result<PackageBookingDetails, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.packaeBookingDetails(id: id), completion: completion)
    }
    
    static func customBookingDetails(id: Int, completion: @escaping (Result<CustomBookingDetails, ApiError>) -> Void){
        request(urlConvertible: ApiRouter.customBookingDetails(id: id), completion: completion)
    }
}
