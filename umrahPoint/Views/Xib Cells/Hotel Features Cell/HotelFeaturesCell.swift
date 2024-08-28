//
//  HotelFeaturesCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 17/03/2024.
//

import UIKit

class HotelFeaturesCell: UICollectionViewCell {

    
    //MARK: - IBOutlets
    @IBOutlet weak var featureImageView: UIImageView!
    @IBOutlet weak var featureName: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    //MARK: - Helping Funciton
    func setupUI(For data: String, For cellType: ShowFeatures){
        featureImageView.image = UIImage(named: data)
        switch cellType {
        case .UMRAH_PACKAGE:
            featureName.text = ""
            featureName.isHidden = true
        case .UMRAH_PACKAGES_DETAILS:
            featureName.text = data
        case .HOTEL_DETAILS:
            featureName.text = ""
            featureName.isHidden = true
        }
    }
}
