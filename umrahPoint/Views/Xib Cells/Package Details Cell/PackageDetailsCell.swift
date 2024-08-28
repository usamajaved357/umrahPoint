//
//  PackageDetailsCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 22/03/2024.
//

import UIKit

class PackageDetailsCell: UITableViewCell {
    
    //MARK: - IBOutlets
    @IBOutlet weak var paymentStatusLabel: UILabel!
    @IBOutlet weak var packageTypeLabel: UILabel!
    @IBOutlet weak var roomPreferencesLabel: UILabel!
    @IBOutlet weak var packageDurationLabel: UILabel!
    @IBOutlet weak var transportTypeLabel: UILabel!
    @IBOutlet weak var bookingDateLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var containerView: UIView!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    //MARK: - Helping Functions 
    func didSetPackageDetails(for data : PaymentInfo){
        paymentStatusLabel.text = data.status
        packageTypeLabel.text = data.packageType
        roomPreferencesLabel.text = data.roomPreference
        packageDurationLabel.text = data.packageDuration
        transportTypeLabel.text = data.transportType
        bookingDateLabel.text = data.bookingDate
        priceLabel.text = data.price.formatPrice()
    }
}
