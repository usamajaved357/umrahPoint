//
//  DataManager.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 26/04/2024.
//

import Foundation
import Alamofire

class DataManager : NSObject, DataManagerProtocol {
    
    
    //MARK: - Shared Instance
    static let shared = DataManager()
    
    //MARK: - Methods
    func login(data: LoginData, completion: @escaping (Result<Login, ApiError>) -> Void){
        ApiClient.login(for: data, completion: completion)
    }
    
    func signUp(data: SignUpData, completion: @escaping (Result<SignUp, ApiError>) -> Void){
        ApiClient.signup(for: data, completion: completion)
    }
    
    func resetPassword(data: ResetPasswordData, completion: @escaping (Result<ResetPassword, ApiError>) -> Void) {
        ApiClient.resetPassword(for: data, completion: completion)
    }
    
    func getCities(completion: @escaping (Result<Cities, ApiError>) -> Void){
        ApiClient.getCities(completion: completion)
    }
    
    func showProfile(completion: @escaping (Result<Profile, ApiError>) -> Void){
        ApiClient.showProfile(completion: completion)
    }
    
    func updateProfile(data: EditProfile, completion: @escaping (Result<UpdateProfile, ApiError>) -> Void){
        ApiClient.updateProfile(for: data, completion: completion)
    }
    
    func logout(completion: @escaping (Result<Logout, ApiError>) -> Void){
        ApiClient.logout(completion: completion)
    }
    
    func getPackagesList(completion: @escaping (Result<PackagesList, ApiError>) -> Void){
        ApiClient.getPackagesList(completion: completion)
    }
    
    func getHotelDetails(id: Int, completion: @escaping (Result<HotelDetails, ApiError>) -> Void){
        ApiClient.getHotelDetails(for: id, completion: completion)
    }
    
    func applyPackageGet(tickedID: Int, packageID: Int, completion: @escaping (Result<ApplyPackageGet, ApiError>) -> Void) {
        ApiClient.applyPackageGet(tickedID: tickedID, packageID: packageID, completion: completion)
    }
    
    func applyPackages(data: ApplyPackageParam, completion: @escaping (Result<ApplyPackagePost, ApiError>) -> Void){
        ApiClient.applyPackages(data: data, completion: completion)
    }
    
    func getVisaDetails(completion: @escaping (Result<VisaDetails, ApiError>) -> Void){
        ApiClient.getVisaDetails(completion: completion)
    }
    
    func getHotels(data: GetHotelsParams, completion: @escaping (Result<CustomHotels, ApiError>) -> Void) {
        ApiClient.getHotels(data: data, completion: completion)
    }
    
    func updateCardPayment(bookingID: Int, status: String, completion: @escaping (Result<UpdatePayment, ApiError>) -> Void) {
        ApiClient.updateCardPayment(bookingID: bookingID, status: status, completion: completion)
    }
    
    func getTransportList(pickupID: Int?, dropoffID: Int?, date: String?, completion: @escaping (Result<TransportList, ApiError>) -> Void){
        ApiClient.getTransportList(pickupID: pickupID, dropoffID: dropoffID, date: date, completion: completion)
    }
    
    func getPickupPlaces(completion: @escaping (Result<PickupPlaces, ApiError>) -> Void){
        ApiClient.getPickupPlaces(completion: completion)
    }
    
    func getDropOffPlaces(pickupID: Int?, completion: @escaping (Result<DropOffPlaces, ApiError>) -> Void){
        ApiClient.getDropOffPlaces(pickupID: pickupID, completion: completion)
    }
    
    func getTicketDatesAndAirPort(completion: @escaping (Result<TicketDatesAndAirport, ApiError>) -> Void){
        ApiClient.getTicketDatesAndAirPort(completion: completion)
    }
    
    func getTicketsList(data: TicketParams, completion: @escaping (Result<TicketDatesAndAirport, ApiError>) -> Void){
        ApiClient.getTicketsList(data: data, completion: completion)
    }
    
    func saveCustomBooking(data: SelectedServicesParams, completion: @escaping (Result<SaveCustomBooking, ApiError>) -> Void){
        ApiClient.saveCustomBooking(data: data, completion: completion)
    }
    
    func getDateListForAirport(airportID: Int, completion: @escaping (Result<DateListAirport, ApiError>) -> Void){
        ApiClient.getDateListForAirport(airportID: airportID, completion: completion)
    }
    
    func getFilterPackages(ticketId: Int, airportId: Int, completion: @escaping (Result<PackagesList, ApiError>) -> Void){
        ApiClient.getFilterPackages(ticketId: ticketId, airportId: airportId, completion: completion)
    }
    
    func getPackageBookings(completion: @escaping (Result<PackageBooking, ApiError>) -> Void){
        ApiClient.getPackageBookings(completion: completion)
    }
    
    func searchPackageBooking(uid: String, completion: @escaping (Result<PackageBooking, ApiError>) -> Void){
        ApiClient.searchPackageBooking(uid: uid, completion: completion)
    }
    
    func completePackageBooking(status: Int, bookingID: Int, completion: @escaping (Result<CompleteBooking, ApiError>) -> Void){
        ApiClient.completePackageBooking(status: status, bookingID: bookingID, completion: completion)
    }
    
    func getCustomBookings(completion: @escaping (Result<CustomBooking, ApiError>) -> Void){
        ApiClient.getCustomBookings(completion: completion)
    }
    
    func searchCustomBooking(uid: String, completion: @escaping (Result<CustomBooking, ApiError>) -> Void){
        ApiClient.searchCustomBooking(uid: uid, completion: completion)
    }
    
    func completeCustomBooking(status: Int, bookingID: Int, completion: @escaping (Result<CompleteBooking, ApiError>) -> Void){
        ApiClient.completeCustomBooking(status: status, bookingID: bookingID, completion: completion)
    }
    
    func getContactDetails(completion: @escaping (Result<ContactDetails, ApiError>) -> Void){
        ApiClient.getContactDetails(completion: completion)
    }
    
    func completedPackageBookings(completion: @escaping (Result<PackageBooking, ApiError>) -> Void){
        ApiClient.completedPackageBookings(completion: completion)
    }
    
    func filterCompletedPackageBookings(uid: String, completion: @escaping (Result<PackageBooking, ApiError>) -> Void){
        ApiClient.filterCompletedPackageBookings(uid: uid, completion: completion)
    }
    
    func completedCustomBookings(completion: @escaping (Result<CustomBooking, ApiError>) -> Void){
        ApiClient.completedCustomBookings(completion: completion)
    }
    
    func filterCompletedCustomBookings(uid: String, completion: @escaping (Result<CustomBooking, ApiError>) -> Void){
        ApiClient.filterCompletedCustomBookings(uid: uid, completion: completion)
    }
    
    func getInvoicesList(completion: @escaping (Result<InvoicesList, ApiError>) -> Void){
        ApiClient.getInvoicesList(completion: completion)
    }
    
    func filterInvoices(id: String, completion: @escaping (Result<InvoicesList, ApiError>) -> Void){
        ApiClient.filterInvoices(id: id, completion: completion)
    }
    
    func packageBookingDetails(id: Int, completion: @escaping (Result<PackageBookingDetails, ApiError>) -> Void){
        ApiClient.packageBookingDetails(id: id, completion: completion)
    }
    
    func customBookingDetails(id: Int, completion: @escaping (Result<CustomBookingDetails, ApiError>) -> Void){
        ApiClient.customBookingDetails(id: id, completion: completion)
    }
}
