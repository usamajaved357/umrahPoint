//
//  CustomBookingDetailsCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 16/04/2024.
//

import UIKit

class CustomBookingDetailsCell: UITableViewCell {
    
    //MARK: - Variables
    private var flowLayoutsCollectionView : UICollectionViewFlowLayout!
    private var aquiredServicesArray = [String]()
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.backgroundColor = .white
            containerView.layer.shadowColor = UIColor.black.cgColor
            containerView.layer.shadowOpacity = 1
            containerView.layer.shadowOffset = CGSize(width: 1, height: 1)
            containerView.layer.shadowRadius = 2
        }
    }
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var bookingDateLabel: UILabel!
    @IBOutlet weak var personsLabel: UILabel!
    @IBOutlet weak var amountLabel: UILabel!
    @IBOutlet weak var sideView: UIView!
    

    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        initCollectionViewDelegatesAndNib()
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        sideView.roundCorners(corners: [.topLeft], radius: 10)
    }
    
    
    //MARK: - Helping Functions
    private func initCollectionViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.AQUIRED_SERVICES_CELL, bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: Identifiers.Cells.AQUIRED_SERVICES_CELL)
        collectionView.delegate = self
        collectionView.dataSource = self
        flowLayouts()
    }
    
    func didSetData(for data: CustomPaymentInfo){
        let services = data.acquiredServices ?? ""
        self.aquiredServicesArray = services.components(separatedBy: ", ")
        let amount = data.amount ?? ""
        let persons = data.persons ?? 0
        let status = data.status ?? ""
        let bookingDate = data.bookingDate ?? ""
        statusLabel.text = status
        bookingDateLabel.text = bookingDate
        amountLabel.text = amount.formatPrice()
        personsLabel.text = persons.toString()
    }
}

//MARK: - CollectionView Delegates
extension CustomBookingDetailsCell : UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return aquiredServicesArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.AQUIRED_SERVICES_CELL, for: indexPath) as! AquiredServicesCell
        cell.setupCell(data: aquiredServicesArray[indexPath.row])
        return cell
    }
    
    private func flowLayouts(){
        let minimumInteritemSpacing: CGFloat = 5.0
        let sectionInsets = UIEdgeInsets(top: 0.0, left: 5.0, bottom: 0.0, right: 5.0)
        let itemsPerRow : CGFloat = 2.0
        let totalSpacingWidth = minimumInteritemSpacing * (itemsPerRow - 1)
        let width = (collectionView.bounds.width - sectionInsets.left - sectionInsets.right - totalSpacingWidth) / itemsPerRow
        if flowLayoutsCollectionView == nil {
            flowLayoutsCollectionView = UICollectionViewFlowLayout()
            flowLayoutsCollectionView.itemSize = CGSize(width: width, height: 20.0)
            self.collectionView.showsHorizontalScrollIndicator = false
            collectionView.setCollectionViewLayout(flowLayoutsCollectionView, animated: true)
        }
    }
}
