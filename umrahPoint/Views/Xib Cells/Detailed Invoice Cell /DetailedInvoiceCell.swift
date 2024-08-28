//
//  DetailedInvoiceCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 27/03/2024.
//

import UIKit

class DetailedInvoiceCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var invoiceIdLabel: UILabel!
    @IBOutlet weak var packageNameLabel: UILabel!
    @IBOutlet weak var personsLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        
    }
    
    //MARK: - Helping Functions
    func didSetData(for invoice: PackageInvoicesData){
        invoiceIdLabel.text = "1"
        packageNameLabel.text = invoice.packageType ?? ""
        personsLabel.text = invoice.persons?.toString()
        priceLabel.text = invoice.amount ?? ""
    }
}
