//
//  ApplicationDetailsCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 22/03/2024.
//

import UIKit

class ApplicationDetailsCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var applicationStatusLabel: UILabel!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var phoneNumberLabel: UILabel!
    @IBOutlet weak var emailLabel: UILabel!
    @IBOutlet weak var packageTypeLabel: UILabel!
    @IBOutlet weak var flyFromCityLabel: UILabel!
    @IBOutlet weak var numberOfPilgrimsLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    func didSetApplication(for data: Application){
        applicationStatusLabel.text = data.applicationStatus
        nameLabel.text = data.name
        phoneNumberLabel.text = data.phoneNumber
        emailLabel.text = data.phoneNumber
        packageTypeLabel.text = data.packageType
        flyFromCityLabel.text = data.flyFromCity
        numberOfPilgrimsLabel.text = data.numberOfPilgrims
    }
    
}
