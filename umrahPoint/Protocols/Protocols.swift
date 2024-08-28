//
//  Protocols.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/03/2024.
//

import Foundation

/// BridgeDelegate passes further protocols to the screen
protocol BridgeCellDelegate {
    func didSetDelegates(_ delegate:Any, with indexpath:IndexPath?)
    func didSetScreenOption(_ type:Any)
}

/// Bridge Screens Delegate
protocol BridgeScreensDelegate {
    func didSetDelegates(_ delegate: Any)
}

/// Umrah Packages Cell Delegates
protocol UmrahPackgesCellDelegates {
    func didTapBookNowButton(for indexpath: IndexPath)
    func didTapSelectedDatesButton(with indexpath: IndexPath)
    func didTapHotelDetailsButton(for type: HotelCityType, with indexpath : IndexPath)
    func didTapPackagesDetailsButton(for indexpath : IndexPath)
}

///PackageBooking Delegates
protocol PackageBookingDelegates {
    func viewPackageDetails(for indexpath: IndexPath?)
    func didCompleteBooking(for indexpath: IndexPath?)
}

/// Selected Services Protocol
protocol SelectedServicesDelegates{
    func didSetSelectedService(for services: [Services])
    func didSetNumberOfPerson(persons: String?, with prices: [CustomPrices])
    func didSetServices(visa: VisaServiceData?, ticket: TicketServiceData?, MakkahHotel: HotelServiceData?, MadinaHotel: HotelServiceData?, OtherHotel: HotelServiceData?, transport: TransportServiceData?)
}

/// Hotel Cell Delegates
protocol HotelCellDelegates {
    func didSelectRoom(for indexpath: IndexPath)
    func didSelectedHotel(for indexPath: IndexPath)
}

/// Add Hotel Popup Delegates
protocol AddHotelPopupDelegates {
    func skipButtonPressed()
    func addButtonPressed()
}

/// Pick And Drop Popup Delegates
protocol PickAndDropPopupDelegates {
    func setLocation(location:String, with type: PickAndDrop)
}

/// Time Picker Delegates
protocol TimePickerDelegates {
    func setSelectedTime(time:String)
}

/// Custom Booking Delegates
protocol CustomBookingDelegates {
    func viewDetailsTapped(for indexpath: IndexPath?)
    func didCompleteCustomBooking(for indexPath: IndexPath?)
}

/// AvailableDatesPopup Datasource
protocol AvailableDatesDatasource {
    func didSetDatasource(for type: AvailableDates, for indexPath: IndexPath?, with data: [AvailableDate])
    func didSetDelegate(for delegate:Any)
}

/// AvailableDatesPopup Delegates
protocol AvailableDatePopupDelegates {
    func didSelectDate(_ date: AvailableDate, with selection: Bool, for indexPath: IndexPath?)
}

/// AvailableDatesCell Delegates
protocol AvailableDatesCellDelegate {
    func setAvailableDate(date: String)
}

/// HotelDetailsVC Datasources
protocol HotelDetailsScreenDatasource {
    func setHotelDetails(for id: Int)
}

/// UploadDocumentsScreen Delegates
protocol UploadDocumentsScreenDelegates {
    func setCameraImage(for imageBase64 : String)
    func setGalleryImage(for imageBase64: String)
    func setDocumentFromFiles(for file: String)
}

/// PackagesDetailsOverviewVC Datasource
protocol PackageDetailsOverviewDatasource {
    func setData(for data : AvailablePackage)
}

/// NumberOfPilgrimsPopup Delegates
protocol NumberOfPilgrimPopupDelegates {
    func didSetNumberOfPilgrims(with persons: String)
}

/// UmrahPackgesDetailsVC Datasource
protocol UmrahPackagesDetailsScreenDatasources {
    func didSetPackageInfo(ticketID: Int?, packageID: Int?, dateRange : String?)
}

/// PassportDataCellDelegates
protocol PassportDataCellDelegate {
    func didTapChooseFile(for passport: Passport?, for person:String?)
    func didFindError(with error : Errors?)
}

/// PassportDataCell Datasource
protocol PassportDataCellDataSource {
    func didSetDelegates(for delegate: Any, indexPath: IndexPath?, person: Int?)
}

/// PaymentSummeryPopDatasource
protocol PaymentSummeryPopupDatasource {
    func didSetServicePrice(for prices : [CustomPrices])
}

/// DatePickerPopup Delegates
protocol DatePickerPopupDelegate {
    func didSetSelectedDate(with date : String?, for type: DatePicker?)
}

/// DatePickerPopup Datasource
protocol DatePickerPopupDatasource {
    func didSetDelegates(with delegate: DatePickerPopupDelegate?, type: DatePicker?)
}

/// AvailableRoomsPopup Datasource
protocol AvailableRoomsPopupDatasource {
    func didSetDatasources(for room: [Room], with indexPath: IndexPath?)
    func didSetDelegates(for delegate: AvailableRoomsPopupDelegates)
}

protocol AvailableRoomsPopupDelegates {
    func didSelectRoom(_ room : Room, selection: Bool, with indexPath: IndexPath?)
}

protocol Displayable {
    func displayText() -> String
}

protocol TransportCellDelegates {
    func didIncreaseVehicleCount(at indexPath: IndexPath?, with value: Int?)
    func didDecreaseVehicleCount(at indexPath: IndexPath?, with value: Int?)
    func didSelectVehicle(at indexPath: IndexPath?)
}

protocol TicketCellDelegates {
    func didSelectTicket(at indexPath: IndexPath?)
}

protocol CompleteBookingPopupDatasource {
    func didSetDelegates(_ delegate: CompletebookingPopupDelegates, bookingID: Int?)
}

protocol CompletebookingPopupDelegates {
    func didCompleteBooking(for bookingID: Int?)
}

protocol LiveChatScreenDataSource {
    func didSetChat(for url: String?)
}

protocol FinanceCellDelegate {
    func didTappedDetailsButton(for indexPath: IndexPath?)
}

protocol DetailedInvoiceScreenDataSource {
    func didSetData(with url: String?)
    func didSetInvoiceDetails(for invoice: InvoiceDetail?)
}

protocol CustomDetailedInvoiceScreenDataSource {
    func didSetData(with url: String?)
    func didSetInvoiceDetails(invoice: InvoiceInfo?, availedServices: AvailedServicesInvoice?)
}

protocol PackageSummeryScreenDataSource {
    func didSetData(for bookingID: Int?, uid: String?)
}

protocol ApplicationStatusCellDelegate {
    func didTappedDownloadButton(at indexPath: IndexPath?)
}

protocol CustomSummeryScreenDataSource {
    func didSetData(for id: Int?)
}

protocol HotelBookingCellDelegate {
    func didUpdateHotelUI()
}

protocol TransportBookingCellDelegate {
    func didUpdateTransportUI()
}

protocol PaymentInformationCellDelegate {
    func didTappedMoreOptions()
}
