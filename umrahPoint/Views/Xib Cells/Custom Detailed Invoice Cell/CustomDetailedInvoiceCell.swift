//
//  CustomDetailedInvoiceCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 19/04/2024.
//

import UIKit

class CustomDetailedInvoiceCell: UITableViewCell {
    
    //MARK: - IBOutlets
    @IBOutlet weak var numberLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var serviceNameLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        
    }
    
    //MARK: - Helping Functions
    func didSetData(for service: ServicesDetail){
        numberLabel.text = service.srNo?.toString()
        priceLabel.text = service.amount ?? "0"
        serviceNameLabel.text = service.service ?? ""
    }
}
