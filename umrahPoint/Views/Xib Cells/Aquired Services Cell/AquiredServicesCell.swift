//
//  AquiredServicesCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 15/04/2024.
//

import UIKit

class AquiredServicesCell: UICollectionViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var checkMarkImageView: UIImageView!
    @IBOutlet weak var serviceNameLabel: UILabel!
    
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    func setupCell(data: String){
        serviceNameLabel.text = data
    }
    
}
