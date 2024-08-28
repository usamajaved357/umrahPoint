//
//  ChargesCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 01/04/2024.
//

import UIKit

class ChargesCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var totalChargesLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    //MARK: - Helping Functions
    func didSetData(for data: Charges){
        titleLabel.text = "\(data.service ?? "") Total Charges"
        totalChargesLabel.text = data.charges?.toString().formatPrice()
    }
}
