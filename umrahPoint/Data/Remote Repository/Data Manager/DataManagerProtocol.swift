//
//  DataManagerProtocol.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 26/04/2024.
//

import Foundation
import Alamofire

protocol DataManagerProtocol {
    func login(data:LoginData, completion: @escaping (Result<Login, ApiError>) -> Void)
    func signUp(data:SignUpData, completion: @escaping (Result<SignUp, ApiError>) -> Void)
    func getCities(completion: @escaping (Result<Cities, ApiError>) -> Void)
    func logout(completion: @escaping (Result<Logout, ApiError>) -> Void)
    func resetPassword(data:ResetPasswordData, completion: @escaping (Result<ResetPassword, ApiError>) -> Void)
    func showProfile(completion: @escaping (Result<Profile, ApiError>) -> Void)
    func updateProfile(data:EditProfile, completion: @escaping (Result<UpdateProfile, ApiError>) -> Void)
    func getPackagesList(completion: @escaping (Result<PackagesList, ApiError>) -> Void)
    func getHotelDetails(id:Int, completion: @escaping (Result<HotelDetails, ApiError>) -> Void)
    func applyPackageGet(tickedID:Int, packageID: Int, completion: @escaping (Result<ApplyPackageGet, ApiError>) -> Void)
    func applyPackages(data : ApplyPackageParam, completion: @escaping (Result<ApplyPackagePost, ApiError>) -> Void)
    func getVisaDetails(completion: @escaping (Result<VisaDetails, ApiError>) -> Void)
    func getHotels(data:GetHotelsParams, completion: @escaping (Result<CustomHotels, ApiError>) -> Void)
    func updateCardPayment(bookingID: Int, status: String, completion: @escaping (Result<UpdatePayment, ApiError>) -> Void)
    func getTransportList(pickupID:Int?, dropoffID:Int?, date:String?, completion: @escaping (Result<TransportList, ApiError>) -> Void)
    func getPickupPlaces(completion :@escaping (Result<PickupPlaces, ApiError>) -> Void)
    func getDropOffPlaces(pickupID: Int?, completion:@escaping (Result<DropOffPlaces, ApiError>) -> Void)
    func getTicketDatesAndAirPort(completion:@escaping (Result<TicketDatesAndAirport, ApiError>) -> Void)
    func getTicketsList(data: TicketParams, completion:@escaping (Result<TicketDatesAndAirport, ApiError>) -> Void)
    func saveCustomBooking(data: SelectedServicesParams, completion:@escaping (Result<SaveCustomBooking, ApiError>) -> Void)
    func getDateListForAirport(airportID: Int, completion:@escaping (Result<DateListAirport, ApiError>) -> Void)
    func getFilterPackages(ticketId:Int, airportId:Int, completion:@escaping (Result<PackagesList, ApiError>) -> Void)
    func getPackageBookings(completion: @escaping (Result<PackageBooking, ApiError>) -> Void)
    func searchPackageBooking(uid: String, completion: @escaping (Result<PackageBooking, ApiError>) -> Void)
    func completePackageBooking(status: Int, bookingID: Int, completion: @escaping (Result<CompleteBooking, ApiError>) -> Void)
    func getCustomBookings(completion: @escaping (Result<CustomBooking, ApiError>) -> Void)
    func searchCustomBooking(uid: String, completion: @escaping (Result<CustomBooking, ApiError>) -> Void)
    func completeCustomBooking(status: Int, bookingID: Int, completion: @escaping (Result<CompleteBooking, ApiError>) -> Void)
    func getContactDetails(completion: @escaping (Result<ContactDetails, ApiError>) -> Void)
    func completedPackageBookings(completion: @escaping (Result<PackageBooking, ApiError>) -> Void)
    func filterCompletedPackageBookings(uid: String, completion: @escaping (Result<PackageBooking, ApiError>) -> Void)
    func completedCustomBookings(completion: @escaping (Result<CustomBooking, ApiError>) -> Void)
    func filterCompletedCustomBookings(uid: String, completion: @escaping (Result<CustomBooking, ApiError>) -> Void)
    func getInvoicesList(completion: @escaping (Result<InvoicesList, ApiError>) -> Void)
    func filterInvoices(id: String, completion: @escaping (Result<InvoicesList, ApiError>) -> Void)
    func packageBookingDetails(id: Int, completion: @escaping (Result<PackageBookingDetails, ApiError>) -> Void)
    func customBookingDetails(id: Int, completion: @escaping (Result<CustomBookingDetails, ApiError>) -> Void)
}
