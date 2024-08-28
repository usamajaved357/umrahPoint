//
//  Utils.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 03/03/2024.
//

import Foundation
import UIKit

class Utils {
    
    ///Password Validation
    static func isPasswordValid(_ password : String) -> Bool {
        let passWordRegEx = "[a-zA-Z0-9!@#$%^&*]+"
        let passwordTest = NSPredicate(format: "SELF MATCHES %@", passWordRegEx)
        let returingValue = passwordTest.evaluate(with: password)
        return returingValue
    }
    
    ///Email Validation
    static func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPred = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailPred.evaluate(with: email)
    }
    
    static func isValidPhoneNumber(_ phoneNumber: String) -> Bool {
        let phoneRegex = #"^\+?\d{11,12}$"#
        guard let regex = try? NSRegularExpression(pattern: phoneRegex) else {
            return false
        }
        let matches = regex.matches(in: phoneNumber, range: NSRange(location: 0, length: phoneNumber.count))
        return !matches.isEmpty
    }
    
    static func calculateDaysBetween(checkinDate: String, checkoutDate: String) -> Int? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        guard let checkin = dateFormatter.date(from: checkinDate),
              let checkout = dateFormatter.date(from: checkoutDate) else {
            return nil
        }
        let calendar = Calendar.current
        let components = calendar.dateComponents([.day], from: checkin, to: checkout)
        return components.day
    }
    
    static func didConvertHotelDateFormat(_ date: String?) -> String {
        guard let dateString = date else {
            return ""
        }
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "dd-MM-yyyy"
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "EEE MMM dd yyyy"
        guard let dateObj = inputFormatter.date(from: dateString) else {
            return ""
        }
        let formattedDateString = outputFormatter.string(from: dateObj)
        return formattedDateString
    }
    
    static func didConvertTransportDateFormat(_ date: String?) -> String {
        guard let dateString = date else {
            return ""
        }
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "dd-MM-yyyy"
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "yyyy-MM-dd"
        guard let dateObj = inputFormatter.date(from: dateString) else {
            return ""
        }
        let formattedDateString = outputFormatter.string(from: dateObj)
        return formattedDateString
    }

    
    static func setDropdownMenu<T:Displayable>(options: [T], originView: UIView, topAnchorView: UIView, height: CGFloat, didSelectOption: @escaping (T) -> Void){
        let dropdownMenu = DropdownMenu<T>()
        dropdownMenu.options = options
        dropdownMenu.didSelectOption = { selectedOption in
            didSelectOption(selectedOption)
            dropdownMenu.removeFromSuperview()
        }
        /// Customize the dropdown menu's appearance
        dropdownMenu.layer.shadowColor = UIColor.gray.cgColor
        dropdownMenu.layer.shadowOpacity = 0.5
        dropdownMenu.layer.shadowOffset = CGSize(width: 1, height: 1)
        dropdownMenu.layer.shadowRadius = 5
        /// Add the dropdown menu to the specified view
        originView.addSubview(dropdownMenu)
        dropdownMenu.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            dropdownMenu.topAnchor.constraint(equalTo: topAnchorView.bottomAnchor, constant: 0),
            dropdownMenu.centerXAnchor.constraint(equalTo: originView.centerXAnchor),
            dropdownMenu.widthAnchor.constraint(equalToConstant: 350),
            dropdownMenu.heightAnchor.constraint(equalToConstant: height)
        ])
    }
    
    static func setRoomsDropdownMenu<T:Displayable>(options: [T], originView: UIView, topAnchorView: UILabel, height: CGFloat, didSelectOption: @escaping (T) -> Void){
        let dropdownMenu = RoomsDropdownMenu<T>()
        dropdownMenu.options = options
        dropdownMenu.didSelectOption = { selectedOption in
            didSelectOption(selectedOption)
            dropdownMenu.removeFromSuperview()
        }
        /// Customize the dropdown menu's appearance
        dropdownMenu.layer.shadowColor = UIColor.gray.cgColor
        dropdownMenu.layer.shadowOpacity = 0.5
        dropdownMenu.layer.shadowOffset = CGSize(width: 1, height: 1)
        dropdownMenu.layer.shadowRadius = 5
        /// Add the dropdown menu to the specified view
        originView.addSubview(dropdownMenu)
        dropdownMenu.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            dropdownMenu.topAnchor.constraint(equalTo: topAnchorView.bottomAnchor, constant: 0),
            dropdownMenu.centerXAnchor.constraint(equalTo: originView.centerXAnchor),
            dropdownMenu.widthAnchor.constraint(equalToConstant: 120),
            dropdownMenu.heightAnchor.constraint(equalToConstant: height)
        ])
    }
}
