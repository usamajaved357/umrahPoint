//
//  HotelCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 05/04/2024.
//

import UIKit
import Cosmos

class HotelCell: UITableViewCell {
    
    //MARK: - Variables
    private var indexpath : IndexPath?
    private var delegate : HotelCellDelegates?
    private var featuresArray : [String]?
    private var flowLayoutsCollectionView : UICollectionViewFlowLayout!
    
    //MARK: - IBOutlets
    @IBOutlet weak var hotelImgeIndicator: UIActivityIndicatorView!
    @IBOutlet weak var featuresCollectionView: UICollectionView!
    @IBOutlet weak var selectionView: UIView!
    @IBOutlet weak var selectRoomLabel: UILabel!
    @IBOutlet weak var hotelNameLabel: UILabel!
    @IBOutlet weak var hotelAddressLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var hotelImageView: UIImageView!
    @IBOutlet weak var hotelRatingView: CosmosView!
    @IBOutlet weak var pictureView: UIView!
    @IBOutlet weak var selectRoomsView: UIView!{
        didSet{
            selectRoomsView.addRadiusAndShadow(5)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(selectRoomsViewTapped(_:)))
            selectRoomsView.addGestureRecognizer(tapGesture)
            selectRoomsView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var selectButtonOutlet: UIButton!{
        didSet{
            selectButtonOutlet.layer.cornerRadius = 5
            selectButtonOutlet.layer.masksToBounds = true
        }
    }
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        initCollectionViewDeletagesAndNib()
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        hotelImageView.roundCorners(corners: [.topRight, .bottomRight], radius: 10)
        pictureView.roundCorners(corners: [.topRight, .bottomRight], radius: 10)
    }
    
    //MARK: - Objecitve Functions
    @objc private func selectRoomsViewTapped(_ sender: UITapGestureRecognizer){
        delegate?.didSelectRoom(for: indexpath ?? IndexPath())
    }
    
    //MARK: - IBActions
    @IBAction func selectButtonPressed(_ sender: Any){
        delegate?.didSelectedHotel(for: indexpath ?? IndexPath())
    }
    
    //MARK: - Helping Functions
    func didSetDatasource(for data : HotelList){
        let rating = Double(data.stars ?? "")
        hotelNameLabel.text = data.name ?? ""
        hotelRatingView.rating = rating ?? 0
        hotelRatingView.isUserInteractionEnabled = false
        hotelImageView.loadImage(imageUrl: data.image ?? "", placeHolderName: StringConstants.HOTEL_IMAGE_PLACEHOLDER, activiyIndicator: hotelImgeIndicator)
        let address = data.location ?? ""
        if let firstPart = address.split(separator: ",").first {
            let firstAddress = String(firstPart)
            hotelAddressLabel.text = firstAddress
        }
        priceLabel.text = data.priceStartingFrom?.toString().formatPrice()
        if let features = data.facilities {
            self.featuresArray = features
            self.featuresCollectionView.reloadData()
        }
    }
    
    private func initCollectionViewDeletagesAndNib(){
        let featuresNib = UINib(nibName: CellNames.AQUIRED_SERVICES_CELL, bundle: nil)
        featuresCollectionView.register(featuresNib, forCellWithReuseIdentifier: Identifiers.Cells.AQUIRED_SERVICES_CELL)
        featuresCollectionView.delegate = self
        featuresCollectionView.dataSource = self
    }
}


//MARK: - CollecitonView Delegates And Datasources
extension HotelCell : UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return featuresArray?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.AQUIRED_SERVICES_CELL, for: indexPath) as! AquiredServicesCell
        if let feature = featuresArray?[indexPath.row]{
            cell.setupCell(data: feature)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        guard let featuresArray = featuresArray, !featuresArray.isEmpty else {
            return CGSize(width: 50, height: 20)
        }
        let itemsPerRow: CGFloat = 2
        let paddingSpace = 5 * (itemsPerRow - 1)
        let availableWidth = collectionView.bounds.width - paddingSpace
        let widthPerItem = availableWidth / itemsPerRow
        let feature = featuresArray[indexPath.row]
        let text = feature as NSString
        let boundingBox = text.boundingRect(with: CGSize(width: widthPerItem, height: .greatestFiniteMagnitude),options: .usesLineFragmentOrigin, attributes: [.font: UIFont.systemFont(ofSize: 14)], context: nil)
        let itemWidth = min(widthPerItem, boundingBox.width + 20)
        return CGSize(width: itemWidth, height: 20)
    }

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 5.0
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 5.0
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0.0, left: 5.0, bottom: 0.0, right: 5.0)
    }
}

//MARK: - Bridge Extensions
extension HotelCell: BridgeCellDelegate {
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?) {
        self.delegate = delegate as? HotelCellDelegates
        self.indexpath = indexpath
    }
    
    func didSetScreenOption(_ type: Any) {
        
    }
}
