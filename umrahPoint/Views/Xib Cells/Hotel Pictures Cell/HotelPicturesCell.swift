//
//  HotelPicturesCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 17/03/2024.
//

import UIKit

class HotelPicturesCell: UICollectionViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var hotelImageView: UIImageView!{
        didSet{
            /// uncomment the following code when need to give radius to image
            hotelImageView.layer.cornerRadius = 5
            hotelImageView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var indicatorView: UIActivityIndicatorView!
    
    
    //MARK: - Cell life Span
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    func setHotelImages(for image:String){
        hotelImageView.loadImage(imageUrl: image, placeHolderName: "imageNotFound", activiyIndicator: indicatorView)
    }
}
