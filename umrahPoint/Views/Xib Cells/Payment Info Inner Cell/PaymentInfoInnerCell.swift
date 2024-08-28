//
//  PaymentInfoInnerCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 10/06/2024.
//

import UIKit

class PaymentInfoInnerCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var bankNameLabel: UILabel!
    @IBOutlet weak var accountTitleLabel: UILabel!
    @IBOutlet weak var accountNumberLabel: UILabel!
    @IBOutlet weak var ibanLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        
    }
    
    //MARK: - Helper Function
    func didSetPaymentInformation(for data: PaymentOption){
        let payment = data
        bankNameLabel.text = payment.name ?? ""
        accountTitleLabel.text = payment.title ?? ""
        accountNumberLabel.text = payment.accountNo ?? ""
        ibanLabel.text = payment.iban ?? ""
    }
}
