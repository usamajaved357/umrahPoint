//
//  URLModifier.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 29/04/2024.
//

import Foundation

class URLModifier {
    static func modifiedHotelDetailsURL(id:Int) -> String {
        return "hotel/\(id)"
    }
    
    static func modifiedApplyPackageGetURL(tickedID: Int, packageID:Int) -> String {
        let url =  "package/apply?package_id=\(packageID)&ticket_id=\(tickedID)"
        return url
    }
    
    static func modifiedGetHotelsURL(data: GetHotelsParams) -> String {
        let dateRange = data.dateRange ?? ""
        let city = data.city ?? ""
        let persons = data.persons ?? 0
        let url = "getHotels?daterange=\(dateRange)&hotel_city=\(city)&no_of_persons=\(persons)"
        return url
    }
    
    static func modifiedGetTicketsListURL(data: TicketParams) -> String {
        let fromAirportID = data.fromAirportID ?? 0
        let toAirportID = data.toAirportID ?? 0
        let ticketDate = data.ticketDate ?? ""
        let noOfTickets = data.noOfTickets ?? 0
        let url = "getTickets?fromAirPort=\(fromAirportID)&toAirPort=\(toAirportID)&ticketDate=\(ticketDate)&noOfTickets=\(noOfTickets)"
        return url
    }
    
    static func modifiedGetDateListForAirportURL(with id: Int) -> String {
        let url = "getDateListFromAirport?airport_id=\(id)"
        return url
    }
    
    static func modifiedGetFilterPacakgesURL(ticketId: Int, airportId: Int) -> String {
        let url = "packages?ticket_id=\(ticketId)&airport=\(airportId)"
        return url
    }
    
    static func modifiedSearchPackageBookingURL(uid: String) -> String {
        let url = "user/package/bookings?search=\(uid)"
        return url
    }
    
    static func modifiedSearchCustomBookingURL(uid: String) -> String {
        let url = "user/getCustomBookingsList?search=\(uid)"
        return url
    }
    
    static func modifiedFilterCompletedPackageBookingsURL(uid: String) -> String {
        let url = "user/package/completed-bookings?search=\(uid)"
        return url
    }
    
    static func modifiedFilterCompletedCustomBookingsURL(uid: String) -> String {
        let url = "user/getCompletedCustomBookingsList?search=\(uid)"
        return url
    }
    
    static func modifiedFilterInvoicesURL(id: String) -> String {
        let url = "user/getInvoiceList?search=\(id)"
        return url
    }
    
    static func modifiedPackageBookingDetailsURL(id: Int) -> String {
        let url = "user/package/bookings/\(id)"
        return url
    }
    static func modifiedCustomBookingDetailsURL(id: Int) -> String {
        let url = "user/getCustomBookingDetail/\(id)"
        return url
    }
}
