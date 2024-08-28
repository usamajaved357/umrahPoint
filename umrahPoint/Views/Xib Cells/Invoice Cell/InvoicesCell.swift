//
//  InvoicesCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 25/03/2024.
//

import UIKit

class InvoicesCell: UITableViewCell {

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
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var invoiceNumberLabel: UILabel!
    @IBOutlet weak var amountLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        topView.roundCorners(corners: [.topLeft, .topRight], radius: 10)
    }
    
    func didSetData(for invoice: PackageInvoice){
        invoiceNumberLabel.text = "01"
        amountLabel.text = invoice.amount ?? ""
        dateLabel.text = invoice.date ?? ""
    }
}
