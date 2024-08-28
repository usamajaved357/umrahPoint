//
//  TicketBookingCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 16/04/2024.
//

import UIKit

class TicketBookingCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.addRadiusAndShadow(10)
        }
    }
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var statusVIew: UIView!
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var departureDateLabel: UILabel!
    @IBOutlet weak var departureFromLabel: UILabel!
    @IBOutlet weak var deprtureToLabel: UILabel!
    @IBOutlet weak var departureCompanyLabel: UILabel!
    @IBOutlet weak var returningCompanyLabel: UILabel!
    @IBOutlet weak var returningDateLabel: UILabel!
    @IBOutlet weak var returningFromLabel: UILabel!
    @IBOutlet weak var returningToLabel: UILabel!
    @IBOutlet weak var amountLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        topView.roundCorners(corners: [.topLeft, .topRight], radius: 10)
        statusVIew.roundCorners(corners: [.topRight], radius: 10)
    }
    
    //MARK: - Helper Function
    func didSetTicketDetails(for data: TicketDetail){
        statusLabel.text = data.status ?? ""
        departureDateLabel.text = data.departure ?? ""
        departureFromLabel.text = data.from ?? ""
        deprtureToLabel.text = data.to ?? ""
        departureCompanyLabel.text = data.airline ?? ""
        returningDateLabel.text = data.returning ?? ""
        returningCompanyLabel.text = data.returningAirline ?? ""
        returningFromLabel.text = data.returningFrom ?? ""
        returningToLabel.text = data.returningTo ?? ""
        amountLabel.text = data.price?.formatPrice() ?? ""
    }
    
}
