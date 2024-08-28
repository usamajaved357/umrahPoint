//
//  CustomBookingsCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 15/04/2024.
//

import UIKit

class CustomBookingsCell: UITableViewCell {
    
    //MARK: - Variables
    private var flowLayoutsCollectionView : UICollectionViewFlowLayout!
    private var aquiredServicesArray = [String]()
    private var delegate : CustomBookingDelegates?
    private var indexpath : IndexPath?
    private var bookingType : BookingTypes?
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var bookingIdView: UIView!
    @IBOutlet weak var nameView: UIView!
    @IBOutlet weak var bookingIdLabel: UILabel!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var checkBoxImageView: UIImageView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var checkMarkImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(checkMarkImageTapped(_:)))
            checkMarkImageView.addGestureRecognizer(gesture)
            checkMarkImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var viewDetailsButtonOutlet: UIButton!{
        didSet{
            viewDetailsButtonOutlet.layer.cornerRadius = 10
            viewDetailsButtonOutlet.layer.masksToBounds = true
        }
    }

    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        initCollectionViewDelegatesAndNib()
        handleUI()
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        containerView.addRadiusAndShadow(10)
        bookingIdView.roundCorners(corners: [.topLeft], radius: 10)
    }
    
    //MARK: - Objective Functions
    @objc private func checkMarkImageTapped(_ sender: UITapGestureRecognizer){
        delegate?.didCompleteCustomBooking(for: indexpath)
    }
    
    //MARK: - IBActions
    @IBAction func viewDetailsButtonPressed(_ sender: Any){
        self.delegate?.viewDetailsTapped(for: indexpath)
    }
    
    //MARK: - Helping Functions
    private func initCollectionViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.AQUIRED_SERVICES_CELL, bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: Identifiers.Cells.AQUIRED_SERVICES_CELL)
        collectionView.delegate = self
        collectionView.dataSource = self
        flowLayouts()
    }
    
    private func handleUI(){
        let type = bookingType
        switch type {
        case .PACKAGE_BOOKING:
            self.checkBoxImageView.isHidden = false
            self.checkMarkImageView.isHidden = false
        case .COMPLETED_PACKAGES_BOOKING:
            self.checkBoxImageView.isHidden = true
            self.checkMarkImageView.isHidden = true
        case .none:
            print("Do nothing")
        }
    }
    
    func didSetData(for data: BookingCustom){
        let services = data.acquiredServices ?? ""
        self.aquiredServicesArray = services.components(separatedBy: ", ")
        bookingIdLabel.text = data.uid ?? ""
        nameLabel.text = data.customerName ?? ""
        priceLabel.text = data.amount?.formatPrice()
    }
}

//MARK: - CollectionView Delegates And Datasources
extension CustomBookingsCell: UICollectionViewDelegate, UICollectionViewDataSource {
    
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

//MARK: - Bridge Cell Delegates
extension CustomBookingsCell : BridgeCellDelegate {
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?){
        self.delegate = delegate as? CustomBookingDelegates
        self.indexpath = indexpath
    }
    func didSetScreenOption(_ type: Any){
        self.bookingType = type as? BookingTypes
        handleUI()
    }
}
