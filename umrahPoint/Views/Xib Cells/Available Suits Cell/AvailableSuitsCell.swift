//
//  AvailableSuitsCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 12/05/2024.
//

import UIKit

class AvailableSuitsCell: UICollectionViewCell {
    
    //MARK: - Variables
    private var featuresArray = [String]()
    private var featuresCollectionViewFlowLayout : UICollectionViewFlowLayout!
    
    //MARK: - IBOutlets
    @IBOutlet weak var featuresCollectionView : UICollectionView!
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.addRadiusAndShadow(5)
        }
    }
    @IBOutlet weak var hotelImageView: UIImageView!{
        didSet{
            hotelImageView.layer.cornerRadius = 5
            hotelImageView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var hotelImageIndicator: UIActivityIndicatorView!
    @IBOutlet weak var ratingView: UIView!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var personsLabel: UILabel!
    @IBOutlet weak var ratingLabel: UILabel!
    @IBOutlet weak var suitNameLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        initCollectionViewDelegatesAndNib()
        flowLayoutsFeaturesCollectionView()
    }
    
    //MARK: - Helping Methods
    func setData(for suit : Suite){
        hotelImageView.loadImage(imageUrl: suit.image ?? "", placeHolderName: StringConstants.IMAGE_NOT_FOUND, activiyIndicator: hotelImageIndicator)
        priceLabel.text = "Rs." + String(describing: suit.price ?? "")
        personsLabel.text = String(describing: suit.persons ?? 0) + " Person"
        ratingLabel.text = String(describing: suit.star ?? "") + " Star"
        suitNameLabel.text = suit.name ?? ""
        if let features = suit.features {
            self.featuresArray = features
            self.featuresCollectionView.reloadData()
        }
    }
    
    private func initCollectionViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.HOTEL_FEATURES_CELL, bundle: nil)
        featuresCollectionView.register(nib, forCellWithReuseIdentifier: Identifiers.Cells.HOTEL_FEATURES_CELL)
        featuresCollectionView.delegate = self
        featuresCollectionView.dataSource = self
    }
}

//MARK: - CollectionView Delegates and Datasources
extension AvailableSuitsCell : UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return featuresArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.HOTEL_FEATURES_CELL, for: indexPath) as! HotelFeaturesCell
        cell.setupUI(For: featuresArray[indexPath.row], For: .HOTEL_DETAILS)
        return cell
    }
    
    private func flowLayoutsFeaturesCollectionView(){
        let minimumInteritemSpacing: CGFloat = 17.0
        let sectionInsets = UIEdgeInsets(top: 15.0, left: 15.0, bottom: 15.0, right: 15.0)
        let itemsPerRow : CGFloat = 4.0
        let totalSpacingWidth = minimumInteritemSpacing * (itemsPerRow - 1)
        let width = (featuresCollectionView.bounds.width - sectionInsets.left - sectionInsets.right - totalSpacingWidth) / itemsPerRow
        let aspectRatio = 1.5
        let height = width * aspectRatio
        if featuresCollectionViewFlowLayout == nil {
            featuresCollectionViewFlowLayout = UICollectionViewFlowLayout()
            featuresCollectionViewFlowLayout.itemSize = CGSize(width: width, height: height)
            self.featuresCollectionView.showsHorizontalScrollIndicator = false
            featuresCollectionView.setCollectionViewLayout(featuresCollectionViewFlowLayout, animated: true)
        }
    }
}
