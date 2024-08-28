//
//  VisaBookingCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 16/04/2024.
//

import UIKit

class VisaBookingCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.addRadiusAndShadow(10)
        }
    }
    @IBOutlet weak var statusView: UIView!
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var numberLabel: UILabel!
    @IBOutlet weak var fromCountryLabel: UILabel!
    @IBOutlet weak var toCountryLabel: UILabel!
    @IBOutlet weak var amountLabel: UILabel!
    @IBOutlet weak var topView: UIView!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        statusView.roundCorners(corners: [.topRight], radius: 10)
        topView.roundCorners(corners: [.topLeft, .topRight], radius: 10)
    }
    
    //MARK: - Helper Functions
    func didSetVisaDetails(for data: VisaDetail){
        statusLabel.text = data.status ?? ""
        numberLabel.text = "01"
        fromCountryLabel.text = data.from ?? ""
        toCountryLabel.text = data.to ?? ""
        amountLabel.text = data.amount?.formatPrice() ?? ""
    }
}
