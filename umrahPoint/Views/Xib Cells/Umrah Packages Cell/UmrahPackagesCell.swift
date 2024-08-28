//
//  UmrahPackagesCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/03/2024.
//

import UIKit
import Cosmos

class UmrahPackagesCell: UITableViewCell {
    
    //MARK: - Variables
    private var delegate : UmrahPackgesCellDelegates?
    private var indexPath : IndexPath?
    private var makkahHotelFacilitiesArray : [String]?
    private var madinaHotelFacilitiesArray : [String]?
    private var priceIncludesArray : [String]?
    private var makkahFlowLayouts : UICollectionViewFlowLayout!
    private var madinaFlowLayouts : UICollectionViewFlowLayout!
    private var priceIncludesFlowLayouts : UICollectionViewFlowLayout!

    //MARK: - IBOutlets
    @IBOutlet weak var selectDateView: UIView!{
        didSet{
            selectDateView.addRadiusAndShadow(5)
            let gesture = UITapGestureRecognizer(target: self, action: #selector(selectedDateViewTapped(_:)))
            selectDateView.addGestureRecognizer(gesture)
            selectDateView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var makkahHotelNameLabel: UILabel!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(hotelDetailsMakkah(_:)))
            makkahHotelNameLabel.addGestureRecognizer(gesture)
            makkahHotelNameLabel.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var madinaHotelNameLabel: UILabel!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(hotelDetailsMadina(_:)))
            madinaHotelNameLabel.addGestureRecognizer(gesture)
            madinaHotelNameLabel.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var packageTitleLabel: UILabel!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(packageDetails(_:)))
            packageTitleLabel.addGestureRecognizer(gesture)
            packageTitleLabel.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.addBorder(5, ColorConstants.TEXTFIELD_DARK_GRAY)
        }
    }
    @IBOutlet weak var stayInMakkahLabel: UILabel!
    @IBOutlet weak var stayInMadinaLabel: UILabel!
    @IBOutlet weak var makkahHotelDistanceLabel: UILabel!
    @IBOutlet weak var madinaHotelDistanceLabel: UILabel!
    @IBOutlet weak var makkahHotelReviews: CosmosView!
    @IBOutlet weak var madinaHotelReviews: CosmosView!
    @IBOutlet weak var flightFromCityNameLabel: UILabel!
    @IBOutlet weak var flightFromShortCityNameLabel: UILabel!
    @IBOutlet weak var flightToCityNameLabel: UILabel!
    @IBOutlet weak var flightToShortCityNameLabel: UILabel!
    @IBOutlet weak var bookNowButtonOutlet: UIButton!
    @IBOutlet weak var packagePriceLabel: UILabel!
    @IBOutlet weak var makkahFacilitiesCollectionView: UICollectionView!
    @IBOutlet weak var madinaFacilitiesCollectionView: UICollectionView!
    @IBOutlet weak var priceIncludesCollectionView: UICollectionView!
    @IBOutlet weak var ticketSelectedDateLabel: UILabel!
    
    
    //MARK: - Cell Life cycle
    override func awakeFromNib(){
        super.awakeFromNib()
        setupCellDidLoad()
    }
    
    //MARK: - IBActions
    @IBAction func bookNowButtonPressed(_ sender: Any){
        delegate?.didTapBookNowButton(for: indexPath ?? IndexPath())
    }
    
    //MARK: - Objective Functions
    @objc private func hotelDetailsMakkah(_ sender: UITapGestureRecognizer){
        delegate?.didTapHotelDetailsButton(for: .Makkah, with: indexPath ?? IndexPath())
    }
    
    @objc private func hotelDetailsMadina(_ sender: UITapGestureRecognizer){
        delegate?.didTapHotelDetailsButton(for: .Madina, with: indexPath ?? IndexPath())
    }
    
    @objc private func packageDetails(_ sender: UITapGestureRecognizer){
        delegate?.didTapPackagesDetailsButton(for: indexPath ?? IndexPath())
    }
    
    @objc private func selectedDateViewTapped(_ sender: UITapGestureRecognizer){
        delegate?.didTapSelectedDatesButton(with: indexPath ?? IndexPath())
    }
    
    //MARK: - Helping Functions
    private func setupCellDidLoad(){
        setupCollectionViewDelegatesAndNib()
    }
    
    private func setupCollectionViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.HOTEL_FEATURES_CELL, bundle: nil)
        makkahFacilitiesCollectionView.register(nib, forCellWithReuseIdentifier: Identifiers.Cells.HOTEL_FEATURES_CELL)
        madinaFacilitiesCollectionView.register(nib, forCellWithReuseIdentifier: Identifiers.Cells.HOTEL_FEATURES_CELL)
        let priceNib = UINib(nibName: CellNames.AQUIRED_SERVICES_CELL, bundle: nil)
        priceIncludesCollectionView.register(priceNib, forCellWithReuseIdentifier: Identifiers.Cells.AQUIRED_SERVICES_CELL)
        makkahFacilitiesCollectionView.delegate = self
        makkahFacilitiesCollectionView.dataSource = self
        madinaFacilitiesCollectionView.delegate = self
        madinaFacilitiesCollectionView.dataSource = self
        priceIncludesCollectionView.delegate = self
        priceIncludesCollectionView.dataSource = self
        flowLayoutsMakkahCollectionView()
        flowLayoutsMadinaCollectionView()
        flowLayoutsPriceIncludesCollectionView()
    }
    
    func setCellDatasources(for data:AvailablePackage){
        packageTitleLabel.text = data.title ?? ""
        makkahHotelNameLabel.text = data.makkahHotel ?? ""
        stayInMakkahLabel.text = data.makkahHotelStay ?? ""
        makkahHotelDistanceLabel.text = data.makkahHotelDistance ?? ""
        makkahHotelReviews.rating = Double(data.makkahHotelStars ?? "") ?? 0
        makkahHotelReviews.isUserInteractionEnabled = false
        madinaHotelNameLabel.text = data.madinahHotel ?? ""
        stayInMadinaLabel.text = data.madinahHotelStay ?? ""
        madinaHotelDistanceLabel.text = data.madinahHotelDistance ?? ""
        madinaHotelReviews.rating = Double(data.madinahHotelStars ?? "") ?? 0
        madinaHotelReviews.isUserInteractionEnabled = false
        flightFromCityNameLabel.text = data.fromCity ?? ""
        flightToCityNameLabel.text = data.toCity ?? ""
        packagePriceLabel.text = data.price?.toString().formatPrice()
        if let makkahFacilities = data.makkahHotelFacilities {
            self.makkahHotelFacilitiesArray = makkahFacilities
            self.makkahFacilitiesCollectionView.reloadData()
        }
        if let madinaFacilities = data.madinahHotelFacilities {
            self.madinaHotelFacilitiesArray = madinaFacilities
            self.madinaFacilitiesCollectionView.reloadData()
        }
        if let priceIncludes = data.priceInclude {
            self.priceIncludesArray = priceIncludes
            self.priceIncludesCollectionView.reloadData()
        }
    }
}

//MARK: - BridgeCellDelegates
extension UmrahPackagesCell : BridgeCellDelegate {
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?){
        self.indexPath = indexpath
        self.delegate = delegate as? UmrahPackgesCellDelegates
    }
    
    func didSetScreenOption(_ type: Any){
        
    }
}

//MARK: - CollectionView Delegates and Datasources
extension UmrahPackagesCell : UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == makkahFacilitiesCollectionView {
            return makkahHotelFacilitiesArray?.count ?? 4
        } else if collectionView == priceIncludesCollectionView {
            return priceIncludesArray?.count ?? 0
        } else {
            return madinaHotelFacilitiesArray?.count ?? 4
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == makkahFacilitiesCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.HOTEL_FEATURES_CELL, for: indexPath) as! HotelFeaturesCell
            if let facilities = makkahHotelFacilitiesArray?[indexPath.row]{
                cell.setupUI(For:facilities , For: .UMRAH_PACKAGE)
            }
            return cell
        } else if collectionView == priceIncludesCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.AQUIRED_SERVICES_CELL, for: indexPath) as! AquiredServicesCell
            if let price = priceIncludesArray?[indexPath.row]{
                cell.setupCell(data: price)
            }
            return cell
        } else {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.HOTEL_FEATURES_CELL, for: indexPath) as! HotelFeaturesCell
            if let facilities = madinaHotelFacilitiesArray?[indexPath.row]{
                cell.setupUI(For:facilities , For: .UMRAH_PACKAGE)
            }
            return cell
        }
    }
    
    private func flowLayoutsMakkahCollectionView(){
        let minimumInteritemSpacing: CGFloat = 15.0
        let sectionInsets = UIEdgeInsets(top: 5.0, left: 5.0, bottom: 5.0, right: 5.0)
        let count = self.makkahHotelFacilitiesArray?.count
        let itemsPerRow : CGFloat = CGFloat(count ?? Int(4.0))
        let totalSpacingWidth = minimumInteritemSpacing * (itemsPerRow - 1)
        let width = (makkahFacilitiesCollectionView.bounds.width - sectionInsets.left - sectionInsets.right - totalSpacingWidth) / itemsPerRow
        if makkahFlowLayouts == nil {
            makkahFlowLayouts = UICollectionViewFlowLayout()
            makkahFlowLayouts.itemSize = CGSize(width: width, height: 18)
            self.makkahFacilitiesCollectionView.showsHorizontalScrollIndicator = false
            makkahFacilitiesCollectionView.setCollectionViewLayout(makkahFlowLayouts, animated: true)
        }
    }
    
    private func flowLayoutsMadinaCollectionView(){
        let minimumInteritemSpacing: CGFloat = 15.0
        let sectionInsets = UIEdgeInsets(top: 5.0, left: 5.0, bottom: 5.0, right: 5.0)
        let count = self.madinaHotelFacilitiesArray?.count
        let itemsPerRow : CGFloat = CGFloat(count ?? Int(4.0))
        let totalSpacingWidth = minimumInteritemSpacing * (itemsPerRow - 1)
        let width = (madinaFacilitiesCollectionView.bounds.width - sectionInsets.left - sectionInsets.right - totalSpacingWidth) / itemsPerRow
        if madinaFlowLayouts == nil {
            madinaFlowLayouts = UICollectionViewFlowLayout()
            madinaFlowLayouts.itemSize = CGSize(width: width, height: 18)
            self.madinaFacilitiesCollectionView.showsHorizontalScrollIndicator = false
            madinaFacilitiesCollectionView.setCollectionViewLayout(madinaFlowLayouts, animated: true)
        }
    }
    
    private func flowLayoutsPriceIncludesCollectionView(){
        let sectionInsets = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 0.0)
        let itemsPerRow : CGFloat = 6.0
        let paddingSpace = sectionInsets.left * (itemsPerRow)
        let avaliableWidth = self.priceIncludesCollectionView.frame.width - paddingSpace
        let widhtPerItem = avaliableWidth / itemsPerRow
        if priceIncludesFlowLayouts == nil {
            priceIncludesFlowLayouts = UICollectionViewFlowLayout()
            priceIncludesFlowLayouts.itemSize = CGSize(width: widhtPerItem, height: widhtPerItem)
            self.priceIncludesCollectionView.showsHorizontalScrollIndicator = false
            priceIncludesCollectionView.setCollectionViewLayout(priceIncludesFlowLayouts, animated: true)
        }
    }
}
