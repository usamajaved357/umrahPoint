//
//  Constants.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 02/03/2024.
//

import Foundation
import UIKit

//MARK: - Storyboard Names
struct Storyboards {
    static let STARTUP = UIStoryboard(name: "Startup", bundle: nil)
    static let MAIN = UIStoryboard(name: "Main", bundle: nil)
    static let POPUP = UIStoryboard(name: "Popup", bundle: nil)
}

//MARK: - Bundle Identifiers
struct Identifiers {
    //MARK: Screens
    struct Screens {
        static let SWREVEAL_VIEW_CONTROLLER = "SWRevealViewControllerScreen"
        static let DASHBOARD_SCREEN = "DashboardScreen"
        static let SPLASH_SCREEN = "SplashScreen"
        static let WELCOME_SCREEN = "WelcomeScreen"
        static let LOGIN_SCREEN = "LoginScreen"
        static let SIGNUP_SCREEN = "SignUpScreen"
        static let FORGOT_PASSWORD_SCREEN = "ForgotPasswordScreen"
        static let UMRAH_PACKAGES_SCREEN = "UmrahPackagesScreen"
        static let PACKAGES_DETAILS_OVERVIEW_SCREEN = "PackagesDetailsOverivewScreen"
        static let UMRAH_PACKAGES_DETAILS_SCREEN = "UmrahPackagesDetailsScreen"
        static let SUCCESS_SCREEN = "SuccessScreen"
        static let PACKAGE_BOOKING_SCREEN = "PackageBookingScreen"
        static let PROFILE_SCREEN = "ProfileScreen"
        static let EDIT_PROFILE_SCREEN = "EditProfileScreen"
        static let CAMERA_AND_GALLERY_SCREEN = "CameraAndGalleryScreen"
        static let PACKAGES_SUMMERY_SCREEN = "PackagesSummeryScreen"
        static let CHANGE_PASSWORD_SCREEN = "ChangePasswordScreen"
        static let HOTEL_DETAILS_SCREEN = "HotelDetailsScreen"
        static let COMPLETED_PACKAGES_BOOKING_SCREEN = "CompletedPackgeBookingScreen"
        static let FINANCE_SCREEN = "FinanceVCScreen"
        static let CONTACT_US_SCREEN = "ContactUsScreen"
        static let DETAILED_INVOICE_SCREEN = "DetailedInvoiceScreen"
        static let CUSTOM_UMRAH_PACKAGES_SCREEN = "CustomUmrahPackagesScreen"
        static let VISA_SCREEN = "VisaViewControllerScreen"
        static let TICKET_SCREEN = "TicketViewControllerScreen"
        static let MAKKAH_HOTEL_SCREEN = "MakkahHotelScreen"
        static let MADINA_HOTEL_SCREEN = "MadinaHotelScreen"
        static let ADD_ANOTHER_HOTEL_SCREEN = "AddAnotherHotelScreen"
        static let TRANSPORT_SCREEN = "TransportScreen"
        static let BASIC_DETAILS_SCREEN = "BasicDetailsScreen"
        static let COMPLETED_CUSTOM_BOOKING_SCREEN = "CompletedCustomBookingScreen"
        static let CUSTOM_BOOKING_SCREEN = "CustomBookingScreen"
        static let CUSTOM_BOOKING_SUMMERY_SCREEN = "CustomBookingSummeryScreen"
        static let CUSTOM_DETAILED_INVOICE_SCREEN = "CustomDetailedInvoiceScreen"
        static let LOGOUT_SCREEN = "LogoutVCScreen"
        static let TERMS_AND_CONDITIONS_SCREEN = "TermsAndConditionsScreen"
        static let FAQS_SCREEN = "FAQsScreen"
        static let LIVE_CHAT_SCREEN = "LiveChatScreen"
    }
    
    //MARK: Cells 
    struct Cells {
        static let SIDE_MENU_CELL = "SideMenuCell"
        static let UMRAH_PACKAGES_CELL = "UmrahPackagesCellFile"
        static let PACKAGE_BOOKING_CELL = "PackageBookingCellNib"
        static let HOTEL_PICTURES_CELL = "HotelPicturesCellNib"
        static let HOTEL_FEATURES_CELL = "HotelFeaturesCellNib"
        static let TABS_CELL = "TabsCollectionViewNib"
        static let PACKAGE_DETAILS_CELL = "PackageDetailsCellNib"
        static let PACKAGE_INFORMATION_CELL = "PaymentInformationCellNib"
        static let APPLICATION_DETAILS_CELL = "ApplicationDetailsCellNib"
        static let INVOICES_CELL = "InvoicesCellNib"
        static let APPLICATION_STATUS_CELL = "ApplicationStatusCellNib"
        static let FINANCE_CELL = "FinanceCellNib"
        static let DETAILED_INVOICE_CELL = "DetailedInvoiceCellNib"
        static let CUSTOM_UMRAH_PACKAGES_CELL = "CustomUmrahPackagesCellNib"
        static let PAYMENT_SUMMERY_CELL = "PaymentSummeryCellNib"
        static let TICKET_CELL = "TicketCellNib"
        static let CHARGES_CELL = "ChargesCellNib"
        static let HOTEL_CELL = "HotelCellNib"
        static let TRANSPORT_CELL = "TransportCellNib"
        static let PICK_AND_DROP_CELL = "PickAndDropCellNib"
        static let PASSPORT_CELL = "PassportCellNib"
        static let COMPLETED_CUSTOM_BOOKING_CELL = "CompletedCustomBookingCellNib"
        static let AQUIRED_SERVICES_CELL = "AquiredServicesCellNib"
        static let CUSTOM_BOOKING_CELL = "CustomBookingsCellNib"
        static let CUSTOM_BOOKING_DETAILS_CELL = "CustomBookingDetailsCellNib"
        static let VISA_BOOKING_CELL = "VisaBookingCellNib"
        static let TICKET_BOOKING_CELL = "TicketBookingCellNib"
        static let HOTEL_BOOKING_CELL = "HotelBookingCellNib"
        static let TRANSPORT_BOOKING_CELL = "TransportBookingCellNib"
        static let CUSTOM_BOOKING_INVOICE_CELL = "CustomBookingInvoiceCellNib"
        static let CUSTOM_DETAILED_INVOICE_CELL = "CustomDetailedInvoiceCellNib"
        static let AVAILABLE_DATES_CELL = "AvailableDatesCellNib"
        static let AVAILABLE_SUITS_CELL = "AvailableSuitsCellNib"
        static let PASSPORT_DATA_CELL = "PassportDataCellNib"
        static let AVAILABLE_ROOMS_CELL = "AvailableRoomsCellNib"
        static let TRANSPORT_INNER_CELL = "TransportInnerCellNib"
        static let HOTEL_INNER_CELL = "HotelInnerCellNib"
        static let PAYMENT_INFO_INNER_CELL = "PaymentInfoInnerCellNib"
    }
    
    //MARK: Popups
    struct Popups {
        static let PAYMENT_SUMMERY = "PaymentSummeryScreen"
        static let ADD_HOTEL_POPUP = "AddHotelPopupScreen"
        static let PICK_AND_DROP = "PickAndDropPopupScreen"
        static let TIME_PICKER_POPUP = "TimePickerPopupScreen"
        static let LOGOUT_POPUP = "LogoutPopupScreen"
        static let AVAILABLE_DATES_POPUP = "AvailableDatesPopupScreen"
        static let NUMBER_OF_PILGRIMS_POPUP = "NumberOfPilgrimsPopupScreen"
        static let DATE_PICKER_POPUP = "DatePickerPopupScreen"
        static let AVAILABLE_ROOMS_POPUP = "AvailableRoomsPopupScreen"
        static let COMPLETE_BOOKING_POPUP = "CompleteBookingPopupScreen"
    }
}

struct CellNames {
    static let SIDEMENU_CELL = "SideMenuCell"
    static let UMRAH_PACKAGES_CELL = "UmrahPackagesCell"
    static let PACKAGE_BOOKING_CELL = "PackageBookingCell"
    static let HOTEL_PICTURES_CELL = "HotelPicturesCell"
    static let HOTEL_FEATURES_CELL = "HotelFeaturesCell"
    static let TABS_CELL = "TabsCollectionVeiwCell"
    static let PACKAGE_DETAILS = "PackageDetailsCell"
    static let PACKAGE_INFORMATION_CELL = "PaymentInformationCell"
    static let APPLICATION_DETAILS_CELL = "ApplicationDetailsCell"
    static let INVOICES_CELL = "InvoicesCell"
    static let APPLICATION_STATUS_CELL = "ApplicationStatusCell"
    static let FINANCE_CELL = "FinanceCell"
    static let DETAILED_INVOICE_CELL = "DetailedInvoiceCell"
    static let CUSTOM_UMRAH_PACKAGES_CELL = "CustomUmrahPackagesCell"
    static let PAYMENT_SUMMERY_CELL = "PaymentSummeryCell"
    static let TICKET_CELL = "TicketCell"
    static let CHARGES_CELL = "ChargesCell"
    static let HOTEL_CELL = "HotelCell"
    static let TRANSPORT_CELL = "TransportCell"
    static let PICK_AND_DROP_CELL = "PickAndDropCell"
    static let PASSPORT_CELL = "PassportCell"
    static let COMPLETED_CUSTOM_BOOKING_CELL = "CompletedCustomBookingCell"
    static let AQUIRED_SERVICES_CELL = "AquiredServicesCell"
    static let CUSTOM_BOOKING_CELL = "CustomBookingsCell"
    static let CUSTOM_BOOKING_DETAILS_CELL = "CustomBookingDetailsCell"
    static let VISA_BOOKING_CELL = "VisaBookingCell"
    static let TICKET_BOOKING_CELL = "TicketBookingCell"
    static let HOTEL_BOOKING_CELL = "HotelBookingCell"
    static let TRANSPORT_BOOKING_CELL = "TransportBookingCell"
    static let CUSTOM_BOOKING_INVOICE_CELL = "CustomBookingInvoiceCell"
    static let CUSTOM_DETAILED_INVOICE_CELL = "CustomDetailedInvoiceCell"
    static let AVAILABLE_DATES_CELL = "AvailableDatesCell"
    static let AVAILABLE_SUITS_CELL = "AvailableSuitsCell"
    static let PASSPORT_DATA_CELL = "PassportDataCell"
    static let AVAILABLE_ROOMS_CELL = "AvailableRoomsCell"
    static let TRANSPORT_INNER_CELL = "TransportInnerCell"
    static let HOTEL_INNER_CELL = "HotelInnerCell"
    static let PAYMENT_INFO_INNER_CELL = "PaymentInfoInnerCell"
}

//MARK: - Colors
struct ColorConstants {
    static let SPLASH_BACKGROUND_BLUE = UIColor(rgb: 0x1C3376)
    static let TEXTFIELD_BORDER_COLOR = UIColor(rgb: 0x484848)
    static let SEARCH_BAR_YELLOW_COLOR = UIColor(rgb: 0xEFC703)
    static let TEXTFIELD_LIGHT_GRAY = UIColor(rgb: 0xE6E6E6)
    static let TEXTFIELD_DARK_GRAY = UIColor(rgb: 0xBABABA)
    static let BORDER_COLOR_BLUE = UIColor(rgb: 0x2A4886)
    static let TABS_BORDER_YELLOW = UIColor(rgb: 0xEFC703)
    static let TABS_SELECTION = UIColor(rgb: 0xEFC703)
    static let BLUE_BACKGROUND = UIColor(rgb: 0x13357B)
    static let LIGHT_GREY_COLOR = UIColor(rgb: 0xDDDDDD)
    static let SEARCH_VIEW_BORDER_COLOR = UIColor(rgb: 0xDBDBDB)
    static let PENDING_STATUS_COLOR = UIColor(rgb: 0x295FCC)
    static let APPROVED_STATUS_COLOR = UIColor(rgb: 0x13357B)
    static let DOWNLOAD_PENDING_COLOR = UIColor(rgb: 0xFFEE9C)
    static let DOWNLOAD_APPROVED_COLOR = UIColor(rgb: 0xEFC703)
}

//MARK: - Fonts
struct Fonts {
    static let OUTFIT_MEDIUM = UIFont(name: "Outfit-Medium", size: 16.0)
    static let ROBOTO_MEDIUM_20 = UIFont(name: "Roboto-Medium", size: 20.0)
    static let ROBOTO_REGULAR_12 = UIFont(name: "Roboto-Medium", size: 12.0)
    static let ROBOTO_BOLD_14 = UIFont(name: "Roboto-Bold", size: 14.0)
    static let ROBOTO_BOLD_18 = UIFont(name: "Roboto-Bold", size: 18.0)
}

//MARK: - Images
struct ImageConstants {
    static let PASSWORD_PROTECTED = UIImage(named: "secure")
    static let PASSWORD_UN_PROTECTED = UIImage(named: "unsecure")
    static let RADIO_HOLLOW = UIImage(named: "radio_hollow")
    static let RADIO_FILLED = UIImage(named: "radio_filled")
    static let CHECK_BOX = UIImage(named: "check_box")
    static let CHECK_MARK = UIImage(named: "check_mark_icon")
    static let CHECK_MARK_BLUE = UIImage(named: "check_mark_blue")
    static let CHECK_BOX_GRAY = UIImage(named: "checkbox_gray")
    static let CHECK_BOX_MARKED = UIImage(named: "check_box_marked")
}

//MARK: - Error Strings
struct ErrorStrings {
    static let ERROR = "Error"
    static let OK = "OK"
    static let WHATSAPP_NOT_INSTALLED = "WhatsApp is not installed on your device."
    static let PHONE_CALL_NOT_INITIATED = "Your device cannot make phone calls."
    static let EMPTY_PASSWORD_FIELD = "This field can't be empty, Please enter a strong password!"
    static let EMPTY_EMAIL_FIELD = "Please enter a valid email!"
    static let INCORRECT_EMAIL_FORMAT = "Incorrect email, Please enter valid email address!"
    static let INCORRECT_PHONE_NO_FORMAT = "Incorrect phone number, Please enter valid phone number!"
    static let INCORRECT_RECORDS = "Records doesn't match, Incorrect password or email address!"
    static let USER_NOT_EXIST = "This user doesn't match with records, Please make sure your email and password are correct!"
    static let STRONG_PASSWORD_REQUIRED = "Password is not strong, It must be a combination of uppercase letters, lowercase letters, numbers, and symbols"
    static let SERVICE_NOT_SELECTED = "Please select atleast one service!"
    static let TOAST_EMPTY_FIELD = "Please select all fields to proceed!"
    static let TOAST_AGREE_TERMS_AND_CONDITIONS = "Please agree to the Terms & Conditions"
    static let TOAST_ALL_FIELDs = "Please fill all the fields to proceed!"
    static let BOTH_PASSWORD_NOT_MATCHED = "Both Passwords don't matched!"
    static let OLD_AND_NEW_PASSWORD_SAME = "Old and New Passwords can't be same!"
    static let TICKET_DATE_NOT_SELECTED = "Please select ticket date!"
    static let AIRPORT_NOT_SELECTED = "Please select Airport first!"
    static let NO_DATA_FOUND = "Currently No Data Found!"
    static let ROOM_NOT_SELECTED = "Please select room!"
    static let TRANSPORT_NOT_SELECTED = "Please select Transport!"
    static let PASSPORT_IMAGE = "Please Select an image for passport!"
    static let PASSPORT_NAME = "Please enter the fullname!"
    static let PASSPORT_PHONE = "Please enter the phone number!"
    static let PASSPORT_DATA_REQURIED = "Please fill the data for "
    static let EMPTY_TEXT_FIELD = "This field can't be empty!"
    static let DOWNLOAD_FAILED = "Failed to download invoice!"
    static let SHARE_FAILED = "Failed to share invoice!"
}

//MARK: - UserDefault Keys
struct UserdefaultKeys {
    static let USER_NAME = "USER_NAME_KEY"
    static let USER_EMAIL = "USER_EMAIL_KEY"
    static let USER_PHONE = "USER_PHONE_KEY"
    static let USER_CITY = "USER_CITY_KEY"
    static let USER_PASSWORD = "USER_PASSWORD_KEY"
    static let ACCESS_TOKEN = "ACCESS_TOKEN_KEY"
    static let USER_PROFILE = "USER_PROFILE_KEY"
    static let PASSPORT_USERNAME = "PASSPORT_USERNAME_KEY"
    static let PASSPORT_PHONE = "PASSPORT_PHONE_KEY"
    static let PASSPORT_EMAIL = "PASSPORT_EMAIL_KEY"
}

struct IntegerConstants {
    static let SEPERATOR_TAG = 987
    static let TOP_BORDER_TAD = 231
    static let RIGHT_BORDER_TAD = 654
    static let LEFT_BORDER_TAD = 738
}

//MARK: - Strings
struct StringConstants {
    static let USERNAME = "User name"
    static let PASSWORD = "Password"
    static let FULLNAME = "Full Name"
    static let NAME = "Name"
    static let EMAIL = "Email"
    static let PHONE = "Phone"
    static let CNIC = "CNIC"
    static let PHOHE_NUMBER = "Phone Number"
    static let COMPANY_NAME = "Company Name"
    static let CITY = "City"
    static let ADDRESS = "Address"
    static let BOOK_UMRAH = "Book Umrah"
    static let BOOK_UMRAH_IMAGE = "menu_icon_1"
    static let PACKAGE_BOOKING = "Package Booking"
    static let PACKAGE_BOOKING_IMAGE = "menu_icon_2"
    static let CUSTOM_BOOKING = "Custom Bookings"
    static let CUSTOM_BOOKING_IMAGE = "custom_booking_icon"
    static let COMPLETED_BOOKING = "Completed Packages Bookings"
    static let COMPLETED_BOOKING_IMAGE = "menu_icon_4"
    static let COMPLETED_CUSTOM_BOOKING = "Completed Custom Bookings"
    static let COMPLETED_CUSTOM_BOOKING_IMAGE = "completed_custom_booking_icon"
    static let FINANCE = "Finance"
    static let FINANCE_IMAGE = "menu_icon_5"
    static let PROFILE = "Profile"
    static let PROFILE_IMAGE = "menu_icon_6"
    static let LOG_OUT = "Log Out"
    static let LOG_OUT_IMAGE = "menu_icon_7"
    static let TERMS_CONDITIONS = "Terms and Condition"
    static let TERMS_CONDITIONS_IMAGE = "menu_icon_8"
    static let FAQs = "FAQs"
    static let FAQs_IMAGE = "menu_icon_9"
    static let CONTACT_US = "Contact Us"
    static let CONTACT_US_IMAGE = "menu_icon_10"
    static let ALERT = "Alert"
    static let HOTEL_IMAGE_1 = "hotel_image_1"
    static let HOTEL_IMAGE_2 = "hotel_image_2"
    static let HOTEL_IMAGE_3 = "hotel_image_3"
    static let FOOD_IMAGE_ICON = "Food"
    static let AC_IMAGE_ICON = "Air Condition"
    static let CLEANING_IMAGE_ICON = "Cleaning"
    static let TRANSPORT_IMAGE_ICON = "Transportation"
    static let FOOD = "Food"
    static let TRANSPORT = "Transport"
    static let AC = "AC"
    static let CLEANING = "Cleaning"
    static let PAYMENT_INFO = "Payment Info"
    static let VIEW_APPLICATION = "View Application"
    static let INOVICES = "Invoice"
    static let APPLICATION_STATUS = "Application Status"
    static let DOCUMENTS = "Documents"
    static let QUERIES = "Queries"
    static let VIEW_DETAILED_INVOICE = "View Detailed Invoice"
    static let ID = "ID"
    static let AMOUNT = "Amount"
    static let DATE = "Date"
    static let VISA = "VISA"
    static let VISA_IMAGE = "visa_image"
    static let TICKET = "Ticket"
    static let TICKET_IMAGE = "ticket_image"
    static let HOTEL = "Hotel"
    static let HOTEL_IMAGE = "hotel_image"
    static let TRANSPORT_IMAGE = "transport_image"
    static let SEARCH_FILTER_TEXT = "Use above Search filter to find Hotels"
    static let SELECT_PERSONS = "Select number of Persons"
    static let ONE = "1."
    static let TWO = "2."
    static let THREE = "3."
    static let FOUR = "4."
    static let PENDING = "Pending"
    static let UNAUTHENTICATED = "Unauthenticated."
    static let USER = "user"
    static let NO_IMAGE_PLACEHOLDER = "imageNotFound"
    static let PROFILE_IMAGE_ICON_PLACEHOLDER = "profile_icon_"
    static let PROFILE_IMAGE_PLACEHOLDER = "profile_icon"
    static let HOTEL_IMAGE_PLACEHOLDER = "hotel-placeholder"
    static let PASSWORD_CHANGED_SUCCESSFULLY = "Password Changed Successfully!"
    static let IMAGE_NOT_FOUND = "imageNotFound"
    static let SELECT_TICKET_DATES = "Select Ticket Dates"
    static let SELECT_ROOM = "Select Room"
    static let DISTANCE_ALONG_SPACE_COLUMN = "Distance : "
    static let PERSON_WITH_ = "Person-"
    static let CHOOSE_FROM_GALLERY = "Choose from Gallery"
    static let TAKE_PHOTO = "Take Photo"
    static let CANCEL = "Cancel"
    static let AGREE_TERM_CONDITIONS = "Please agree to our terms & conditions"
    static let SELECT_PILGRIMS = "Please select number of pilgrims"
    static let SELECT_ROOM_PREFERENCE = "Please select prefered room"
    static let DOUBLE_BED_ROOM = "Double Bed Room"
    static let QUARD_BED_ROOM = "Quad Bed Room"
    static let SHARING_BED_ROOM = "Sharing"
    static let TRIPLE_BED_ROOM = "Triple Bed Room"
    static let DASHBOARD = "Dashboard"
    static let MY_ACCOUNT = "My Account"
    static let OTHERS = "Others"
    static let CUSTOM = "custom"
    static let BOOKING = "booking"
    static let APPROVED = "Approved"
    static let PAYMENT = "Payment"
}
