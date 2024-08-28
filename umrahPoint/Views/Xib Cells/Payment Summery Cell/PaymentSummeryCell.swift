//
//  PaymentSummeryCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 31/03/2024.
//

import UIKit

class PaymentSummeryCell: UITableViewCell {

    //MARK: - Variables
    
    //MARK: - IBOutlets
    @IBOutlet weak var personTitleLabel: UILabel!
    @IBOutlet weak var serviceTitleLabel: UILabel!
    @IBOutlet weak var numberOfpersonsLabel: UILabel!
    @IBOutlet weak var priceAndPersonsLabel: UILabel!
    @IBOutlet weak var totalPriceLabel: UILabel!
    @IBOutlet weak var serviceLabel: UILabel!
    @IBOutlet weak var expenseDetailsLabel: UILabel!
    @IBOutlet weak var daysLabel: UILabel!
    @IBOutlet weak var daysUiLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    //MARK: - Helping Functions
    func didSetServicePayment(for data: CustomPrices){
        let person = data.person ?? 0
        let service = data.service ?? ""
        let servicePrice = data.servicePrice ?? 0
        let totalExpense = data.totalCharges ?? 0
        let days = data.days ?? 0
        let suitName = data.suitName ?? ""
        if let serviceType = data.serviceType {
            switch serviceType {
            case .VISA:
                serviceTitleLabel.text = service
                numberOfpersonsLabel.text = person.toString()
                priceAndPersonsLabel.text = "\(person.toString()) x \(servicePrice.toString().formatPriceWithoutCurrency())"
                serviceLabel.text = "\(service)'s"
                expenseDetailsLabel.text = "Total \(service)'s Expenses"
                totalPriceLabel.text = totalExpense.toString().formatPrice()
                daysLabel.text = ""
                daysUiLabel.text = ""
                daysLabel.isHidden = true
                daysUiLabel.isHidden = true
            case .TICKET:
                serviceTitleLabel.text = service
                numberOfpersonsLabel.text = person.toString()
                priceAndPersonsLabel.text = "\(person.toString()) x \(servicePrice.toString().formatPriceWithoutCurrency())"
                serviceLabel.text = "\(service)"
                expenseDetailsLabel.text = "Total \(service) Expenses"
                totalPriceLabel.text = totalExpense.toString().formatPrice()
                daysLabel.text = ""
                daysUiLabel.text = ""
                daysLabel.isHidden = true
                daysUiLabel.isHidden = true
            case .HOTEL:
                serviceTitleLabel.text = service
                numberOfpersonsLabel.text = person.toString()
                priceAndPersonsLabel.text = suitName
                serviceLabel.text = "Room Type"
                expenseDetailsLabel.text = "Total Hotel Expenses"
                totalPriceLabel.text = totalExpense.toString().formatPrice()
                daysLabel.text = days.toString()
            case .TRANSPORT:
                serviceTitleLabel.text = service
                totalPriceLabel.text = totalExpense.toString().formatPrice()
                expenseDetailsLabel.text = "Total Transport Expenses"
                serviceLabel.text = "No of Vehicles"
                priceAndPersonsLabel.text = person.toString()
                personTitleLabel.text = ""
                numberOfpersonsLabel.text = ""
                daysLabel.text = ""
                daysUiLabel.text = ""
                daysLabel.isHidden = true
                daysUiLabel.isHidden = true
                personTitleLabel.isHidden = true
                numberOfpersonsLabel.isHidden = true
            }
        }
    }
}
