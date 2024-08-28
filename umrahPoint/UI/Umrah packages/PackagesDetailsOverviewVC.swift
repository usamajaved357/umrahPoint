//
//  PackagesDetailsOverviewVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/03/2024.
//

import UIKit

class PackagesDetailsOverviewVC: UIViewController {

    //MARK: - Variables
    private var makkahHotelFeaturesArray : [String]?
    private var madinaHotelFeaturesArray : [String]?
    private var makkahCollectionViewFlowLayout : UICollectionViewFlowLayout!
    private var madinaCollectionViewFlowLayout : UICollectionViewFlowLayout!
    private var availablePackage : AvailablePackage?
    private var isDateSelected : Bool = false
    private var tickedID : Int?
    private var packageID : Int?
    private var dateRange: String?
    
    //MARK: - IBOutlets
    @IBOutlet weak var selectedDateLabel: UILabel!
    @IBOutlet weak var makkahHotelCollectionView: UICollectionView!
    @IBOutlet weak var madinaHotelCollectionView: UICollectionView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var toCityLabel: UILabel!
    @IBOutlet weak var fromCityLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var selectDateView: UIView!{
        didSet{
            selectDateView.addRadiusAndShadow(5)
            let gesture = UITapGestureRecognizer(target: self, action: #selector(selectDateViewTapped(_:)))
            selectDateView.addGestureRecognizer(gesture)
            selectDateView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var bookNowButtonOutllet: UIButton!{
        didSet{
            bookNowButtonOutllet.layer.cornerRadius = 10
            bookNowButtonOutllet.layer.masksToBounds = true
        }
    }
    
    
    //MARK: - View Life cycles
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = true
    }

    override func viewWillDisappear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = false 
    }
    
    override func viewWillLayoutSubviews(){
        super.viewWillLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - IBActions
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func bookNowButtonPressed(_ sender: Any){
        if !isDateSelected {
            self.showToast(message: ErrorStrings.TICKET_DATE_NOT_SELECTED, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            directToPackagesDetailsScreen()
        }
    }
    
    //MARK: - Objective Functions
    @objc private func selectDateViewTapped(_ sender: UITapGestureRecognizer){
        if let availableDates = self.availablePackage?.availableDates {
            let vc = Storyboards.POPUP.instantiateViewController(withIdentifier: Identifiers.Popups.AVAILABLE_DATES_POPUP) as! AvailableDatesPopup
            vc.didSetDelegate(for: self)
            vc.didSetDatasource(for: .TICKET, for: nil, with: availableDates)
            self.present(vc, animated: true)
        }
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        initCollectionViewDelegatesAndNib()
        flowLayoutsMakkahCollectionView()
        flowLayoutsMadinaCollectionView()
        updateUIForPackageDetails()
    }
    
    private func initCollectionViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.HOTEL_FEATURES_CELL, bundle: nil)
        makkahHotelCollectionView.register(nib, forCellWithReuseIdentifier: Identifiers.Cells.HOTEL_FEATURES_CELL)
        madinaHotelCollectionView.register(nib, forCellWithReuseIdentifier: Identifiers.Cells.HOTEL_FEATURES_CELL)
        makkahHotelCollectionView.delegate = self
        makkahHotelCollectionView.dataSource = self
        madinaHotelCollectionView.delegate = self
        madinaHotelCollectionView.dataSource = self
    }
    
    private func directToPackagesDetailsScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.UMRAH_PACKAGES_DETAILS_SCREEN) as! UmrahPackagesDetailsVC
        vc.didSetPackageInfo(ticketID: self.tickedID, packageID: self.packageID, dateRange: self.dateRange)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func updateUIForPackageDetails(){
        titleLabel.text = availablePackage?.title ?? ""
        fromCityLabel.text = availablePackage?.fromCity ?? ""
        toCityLabel.text = availablePackage?.toCity ?? ""
        priceLabel.text = availablePackage?.price?.toString().formatPrice()
        packageID = availablePackage?.id ?? 0
        if let makkahFacilities = availablePackage?.makkahHotelFacilities {
            self.makkahHotelFeaturesArray = makkahFacilities
        }
        if let madinaFacilities = availablePackage?.madinahHotelFacilities {
            self.madinaHotelFeaturesArray = madinaFacilities
        }
    }
}

//MARK: - CollecitonView Delegates and Datasources
extension PackagesDetailsOverviewVC: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == self.makkahHotelCollectionView {
            return makkahHotelFeaturesArray?.count ?? 0
        } else {
            return madinaHotelFeaturesArray?.count ?? 0
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == makkahHotelCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.HOTEL_FEATURES_CELL, for: indexPath) as! HotelFeaturesCell
            if let features = makkahHotelFeaturesArray?[indexPath.row]{
                cell.setupUI(For: features, For: .UMRAH_PACKAGES_DETAILS)
            }
            return cell
        } else {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.HOTEL_FEATURES_CELL, for: indexPath) as! HotelFeaturesCell
            if let features = madinaHotelFeaturesArray?[indexPath.row]{
                cell.setupUI(For: features, For: .UMRAH_PACKAGES_DETAILS)
            }
            return cell
        }
    }
    
    private func flowLayoutsMakkahCollectionView(){
        let sectionInsets = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 0.0)
        let count = self.makkahHotelFeaturesArray?.count
        let itemsPerRow : CGFloat = CGFloat(count ?? Int(4.0))
        let paddingSpace = sectionInsets.left * (itemsPerRow)
        let avaliableWidth = self.makkahHotelCollectionView.frame.width - paddingSpace
        let widhtPerItem = avaliableWidth / itemsPerRow
        if makkahCollectionViewFlowLayout == nil {
            makkahCollectionViewFlowLayout = UICollectionViewFlowLayout()
            makkahCollectionViewFlowLayout.itemSize = CGSize(width: widhtPerItem, height: widhtPerItem)
            self.makkahHotelCollectionView.showsHorizontalScrollIndicator = false
            makkahHotelCollectionView.setCollectionViewLayout(makkahCollectionViewFlowLayout, animated: true)
        }
    }
    
    private func flowLayoutsMadinaCollectionView(){
        let sectionInsets = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 0.0)
        let count = self.madinaHotelFeaturesArray?.count
        let itemsPerRow : CGFloat = CGFloat(count ?? Int(4.0))
        let paddingSpace = sectionInsets.left * (itemsPerRow)
        let avaliableWidth = self.madinaHotelCollectionView.frame.width - paddingSpace
        let widhtPerItem = avaliableWidth / itemsPerRow
        if madinaCollectionViewFlowLayout == nil {
            madinaCollectionViewFlowLayout = UICollectionViewFlowLayout()
            madinaCollectionViewFlowLayout.itemSize = CGSize(width: widhtPerItem, height: widhtPerItem)
            self.madinaHotelCollectionView.showsHorizontalScrollIndicator = false
            madinaHotelCollectionView.setCollectionViewLayout(madinaCollectionViewFlowLayout, animated: true)
        }
    }
}

//MARK: - PackagesDetailsOverview Datasources
extension PackagesDetailsOverviewVC : PackageDetailsOverviewDatasource {
    func setData(for data: AvailablePackage){
        self.availablePackage = data
    }
}

//MARK: - AvailableDatesPopup Delegates
extension PackagesDetailsOverviewVC : AvailableDatePopupDelegates {
    func didSelectDate(_ date: AvailableDate, with selection: Bool, for indexPath: IndexPath?){
        self.priceLabel.text = date.packagePriceWithTicket?.toString().formatPrice()
        self.selectedDateLabel.text = date.dateRange ?? ""
        self.isDateSelected = selection
        self.tickedID = date.ticketID ?? 0
        self.dateRange = date.value ?? ""
    }
}
