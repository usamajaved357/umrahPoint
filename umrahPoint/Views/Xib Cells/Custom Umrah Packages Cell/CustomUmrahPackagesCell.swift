//
//  CustomUmrahPackagesCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 29/03/2024.
//

import UIKit

class CustomUmrahPackagesCell: UICollectionViewCell {
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var serviceImageView: UIImageView!
    @IBOutlet weak var serviceLabel: UILabel!
    @IBOutlet weak var checkBoxImageView: UIImageView!
    @IBOutlet weak var checkMarkImageView: UIImageView!
    @IBOutlet weak var backgroundImageView: UIImageView!
    @IBOutlet weak var frameImageView: UIImageView!
    
    //MARK: - Cell Life span
    override func awakeFromNib(){
        super.awakeFromNib()
        checkMarkImageView.isHidden = true
        frameImageView.isHidden = true
    }

    //MARK: - Helping Functions
    func setupCell(for data: Services){
        serviceLabel.text = data.serviceName
        serviceImageView.image = UIImage(named: data.serviceImage)
        if data.isSelected {
            checkMarkImageView.isHidden = false
            frameImageView.isHidden = false
        } else {
            checkMarkImageView.isHidden = true
            frameImageView.isHidden = true
        }
    }
}
