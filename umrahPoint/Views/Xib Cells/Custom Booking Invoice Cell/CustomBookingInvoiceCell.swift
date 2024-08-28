//
//  CustomBookingInvoiceCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 18/04/2024.
//

import UIKit

class CustomBookingInvoiceCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.backgroundColor = .clear
            containerView.layer.shadowColor = UIColor.black.cgColor
            containerView.layer.shadowOpacity = 1
            containerView.layer.shadowOffset = CGSize(width: 1, height: 1)
            containerView.layer.shadowRadius = 2
        }
    }
    @IBOutlet weak var idView: UIView!
    @IBOutlet weak var numberView: UIView!
    @IBOutlet weak var idLabel: UILabel!
    @IBOutlet weak var paymentMethodLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var amountLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        idView.roundCorners(corners: [.topLeft], radius: 10)
        numberView.roundCorners(corners: [.topLeft], radius: 10)
    }
    
    //MARK: - Helper Functions
    func didSetData(for data: InvoiceInfo){
        idLabel.text = data.id ?? ""
        paymentMethodLabel.text = data.paymentMedium ?? ""
        dateLabel.text = data.date ?? ""
        amountLabel.text = data.amount?.formatPrice()
    }
}
