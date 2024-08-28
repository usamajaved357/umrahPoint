//
//  CompletedCustomBookingCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 14/04/2024.
//

import UIKit

class CompletedCustomBookingCell: UITableViewCell {
    
    //MARK: - Variables
    private var flowLayoutsCollectionView : UICollectionViewFlowLayout!
    private var servicesArray = [String]()
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var bookingIDView: UIView!
    @IBOutlet weak var bookingIDLabel: UILabel!
    @IBOutlet weak var nameView: UIView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var priceLabel: UILabel!

    //MARK: - Cell life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        initCollectionViewDelegatesAndNib()
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        nameView.roundCorners(corners: [.topRight], radius: 10)
        bookingIDView.roundCorners(corners: [.topLeft], radius: 10)
        containerView.addRadiusAndShadow(10)
    }
    
    //MARK: - Helping Functions
    private func initCollectionViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.AQUIRED_SERVICES_CELL, bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: Identifiers.Cells.AQUIRED_SERVICES_CELL)
        collectionView.delegate = self
        collectionView.dataSource = self
        flowLayouts()
    }
    
    func didSetData(for data: BookingCustom){
        let services = data.acquiredServices ?? ""
        self.servicesArray = services.components(separatedBy: ", ")
        bookingIDLabel.text = data.uid ?? ""
        nameLabel.text = data.customerName ?? ""
        priceLabel.text = data.amount?.formatPrice()
    }
}

//MARK: - CollectionView Delegates And Datasources
extension CompletedCustomBookingCell: UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return servicesArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.AQUIRED_SERVICES_CELL, for: indexPath) as! AquiredServicesCell
        cell.setupCell(data: servicesArray[indexPath.row])
        return cell
    }
    
    private func flowLayouts(){
        let sectionInsets = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 0.0)
        let itemsPerRow : CGFloat = 4.5
        let paddingSpace = sectionInsets.left * (itemsPerRow)
        let avaliableWidth = self.collectionView.frame.width - paddingSpace
        let widhtPerItem = avaliableWidth / itemsPerRow
        if flowLayoutsCollectionView == nil {
            flowLayoutsCollectionView = UICollectionViewFlowLayout()
            flowLayoutsCollectionView.itemSize = CGSize(width: widhtPerItem, height: widhtPerItem)
            self.collectionView.showsHorizontalScrollIndicator = false
            collectionView.setCollectionViewLayout(flowLayoutsCollectionView, animated: true)
        }
    }
}
