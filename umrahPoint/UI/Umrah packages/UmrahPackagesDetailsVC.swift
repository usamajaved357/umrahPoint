//
//  UmrahPackagesDetailsVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 08/03/2024.
//

import UIKit
import Cosmos
import Stripe
import StripePaymentSheet

class UmrahPackagesDetailsVC: UIViewController {

    //MARK: - Variables
    private var paymentMethod : String = ""
    private var ischeckBoxEnabled : Bool = false
    private var ticketId : Int?
    private var packageId : Int?
    private var dateRange : String?
    private var cities : [City]?
    private var packageAmount :Int?
    private var datasourceArray = [Int]()
    private var passportArray = [Passport]()
    private var person : String?
    private var isPersonSelected = false
    private var isRoomSharingSelected = false
    private var count = 0
    private var totalAmount : Int?
    private var isChecked: Bool = false
    private var roomPreference : String?
    private var bookingId : Int?
    
    //MARK: - IBOutlets
    @IBOutlet weak var tableViewContainerView: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewContainerHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var tableViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var detailsView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var numberOfPilgrimsLabel: UITextField!
    @IBOutlet weak var roomSharingTextField: UITextField!
    @IBOutlet weak var bankRadioButtonOutlet: UIButton!
    @IBOutlet weak var cardRadioButtonOutlet: UIButton!
    @IBOutlet weak var ratingView: UIView!
    @IBOutlet weak var ratingViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var makkahHotelDistance: UILabel!
    @IBOutlet weak var makkahHotelRatingView: CosmosView!
    @IBOutlet weak var makkahHotelNameLabel: UILabel!
    @IBOutlet weak var madinahHotelNameLabel: UILabel!
    @IBOutlet weak var madinahHotelDistanceLabel: UILabel!
    @IBOutlet weak var madinahHotelRatingView: CosmosView!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var totalPersonsLabel: UILabel!
    @IBOutlet weak var packageTitleLabel: UILabel!
    @IBOutlet weak var packageDateRangeLabel: UILabel!
    @IBOutlet weak var packagePriceLabel: UILabel!
    @IBOutlet weak var PersonsLabel: UILabel!
    @IBOutlet weak var totalAmountLabel: UILabel!
    
    @IBOutlet weak var roomSharingView: UIView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(roomSharingViewTapped(_:)))
            roomSharingView.addGestureRecognizer(gesture)
            roomSharingView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var piligrimsView: UIView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(pilgrimsViewTapped(_:)))
            piligrimsView.addGestureRecognizer(gesture)
            piligrimsView.isUserInteractionEnabled = true
        }
    }
    
    @IBOutlet weak var checkBoxImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(checkBoxTriggered(_:)))
            checkBoxImageView.addGestureRecognizer(gesture)
            checkBoxImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var moreDetailsView: UIView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(showMoreDetails(_:)))
            moreDetailsView.addGestureRecognizer(gesture)
            moreDetailsView.isUserInteractionEnabled = true
        }
    }
    
    @IBOutlet weak var priceSummeryView: UIView!{
        didSet{
            priceSummeryView.layer.cornerRadius = 10
            priceSummeryView.layer.masksToBounds = true
        }
    }
    
    @IBOutlet weak var pricesView: UIView!{
        didSet{
            pricesView.addRadiusAndShadow(10)
        }
    }
    @IBOutlet weak var bookNowButtonOutlet: UIButton!{
        didSet{
            bookNowButtonOutlet.layer.cornerRadius = 10
            bookNowButtonOutlet.layer.masksToBounds = true
        }
    }
    
    //MARK: - View Life cycles
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.navigationBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.navigationController?.navigationBar.isHidden = false
    }
    
    override func viewDidLayoutSubviews(){
        super.viewDidLayoutSubviews()
        roundCorners(corners: [.topLeft, .topRight], radius: 30, containerView: containerView)
    }

    //MARK: - IBActions
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func bookNowButtonPressed(_ sender: Any){
        didBookNowButtonTapped()
    }
    
    @IBAction func bankRadioButtonPressed(_ sender: Any){
        bankRadioButtonOutlet.setImage(ImageConstants.RADIO_FILLED, for: .normal)
        cardRadioButtonOutlet.setImage(ImageConstants.RADIO_HOLLOW, for: .normal)
        paymentMethod = PaymentMethod.bank.rawValue
    }
    
    @IBAction func cardRadioButtonPressed(_ sender: Any){
        cardRadioButtonOutlet.setImage(ImageConstants.RADIO_FILLED, for: .normal)
        bankRadioButtonOutlet.setImage(ImageConstants.RADIO_HOLLOW, for: .normal)
        paymentMethod = PaymentMethod.card.rawValue
    }
    
    //MARK: - Helping Functions
    @objc private func showMoreDetails(_ sender: UITapGestureRecognizer){
        ratingViewHeightAnchor.constant = 60
        ratingView.isHidden = false
        moreDetailsView.isHidden = true
        priceSummeryView.isHidden = false
    }
    @objc private func roomSharingViewTapped(_ sender: UITapGestureRecognizer){
        let options = [
            StringConstants.DOUBLE_BED_ROOM,
            StringConstants.TRIPLE_BED_ROOM,
            StringConstants.QUARD_BED_ROOM,
            StringConstants.SHARING_BED_ROOM
        ]
        Utils.setDropdownMenu(options: options, originView: self.view, topAnchorView: roomSharingView, height: 180){ selectedOption in
            self.roomSharingTextField.text = selectedOption.description
            self.roomPreference = selectedOption.description
            self.isRoomSharingSelected = true
        }
    }
    
    @objc private func checkBoxTriggered(_ sender: UITapGestureRecognizer){
        if ischeckBoxEnabled {
            checkBoxImageView.image = ImageConstants.CHECK_MARK
            ischeckBoxEnabled = false
            isChecked = true
        } else {
            checkBoxImageView.image = ImageConstants.CHECK_BOX
            ischeckBoxEnabled = true
            isChecked = false
        }
    }
    
    @objc private func pilgrimsViewTapped(_ sender: UITapGestureRecognizer){
        let vc = Storyboards.POPUP.instantiateViewController(withIdentifier: Identifiers.Popups.NUMBER_OF_PILGRIMS_POPUP) as! NumberOfPilgrimsPopup
        vc.didSetDelegates(self)
        self.present(vc, animated: true)
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        cardRadioButtonOutlet.setImage(ImageConstants.RADIO_FILLED, for: .normal)
        paymentMethod = PaymentMethod.card.rawValue
        ratingViewHeightAnchor.constant = 0
        ratingView.isHidden = true
        priceSummeryView.isHidden = true
        ischeckBoxEnabled = true
        scrollView.delegate = self
        initTableViewDelegatesAndNib()
        /// Network Call Apply Packages Get Data
        if let ticket = ticketId, let package = packageId {
            networkCallForApplyPackageGet(tickedID: ticket, packageID: package)
        }
    }
    
    private func initTableViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.PASSPORT_DATA_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.PASSPORT_DATA_CELL)
        tableView.delegate = self
        tableView.dataSource = self
        /// Set Height to 0 when ViewDidLoad
        tableViewHeightAnchor.constant = 0
    }
    
    private func didBookNowButtonTapped(){
        if isPersonSelected {
            if passportArray.count > 0  && count == passportArray.count {
                if !isRoomSharingSelected {
                    self.showToast(message: StringConstants.SELECT_ROOM_PREFERENCE, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                } else if !isChecked {
                    self.showToast(message: StringConstants.AGREE_TERM_CONDITIONS, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                } else {
                    didSetDataForNetworkCall()
                }
            } else {
                let person = self.person ?? "Person-1"
                let errorMessage = ErrorStrings.PASSPORT_DATA_REQURIED + String(describing: person)
                self.showToast(message: errorMessage, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        } else {
            self.showToast(message: StringConstants.SELECT_PILGRIMS, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        }
    }
    
    private func directToSuccessScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.SUCCESS_SCREEN)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func didConvertArrayToDictionary(passports: [Passport]) -> Data? {
        let dictionaries = passports.map { passport -> [String: String] in
            var dict: [String: String] = [:]
            dict[Constants.Parameters.name] = passport.name ?? ""
            dict[Constants.Parameters.image] = passport.image ?? ""
            dict[Constants.Parameters.email] = passport.email ?? ""
            dict[Constants.Parameters.phone] = passport.phone ?? ""
            return dict
        }
        do {
            let jsonData = try JSONEncoder().encode(dictionaries)
            return jsonData
        } catch {
            print("Error encoding JSON: \(error)")
            return nil
        }
    }
    
    private func didSetDataForNetworkCall(){
        let name = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_NAME)
        let email = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_EMAIL)
        let phone = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_PHONE)
        let city = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_CITY)
        let persons = self.count
        let packageID = self.packageId
        let totalCost = self.totalAmount
        let selectedDates = self.dateRange
        let roomPreference = self.roomPreference
        let paymentType = paymentMethod == PaymentMethod.card.rawValue ? "card" : (paymentMethod == PaymentMethod.bank.rawValue ? "bank_transfer" : "")
        let ticketID = self.ticketId
        if let jsonData = didConvertArrayToDictionary(passports: passportArray){
            if let passports = JSONHandler.arrangedResponseData(jsonData){
                let applyPackages = ApplyPackageParam(name: name, email: email, phone: phone, city: city, passport: passports, persons: persons, packageID: packageID, totalCost: totalCost, ticketID: ticketID, selectedDates: selectedDates, roomPreference: roomPreference, paymentType: paymentType)
                networkCallForApplyPackages(data: applyPackages)
            }
        }
    }
}

//MARK: - TableView Delegates And Datasources
extension UmrahPackagesDetailsVC : UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return datasourceArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.PASSPORT_DATA_CELL, for: indexPath) as! PassportDataCell
        cell.didSetData(for: datasourceArray[indexPath.row])
        cell.didSetDelegates(for: self, indexPath: indexPath, person: datasourceArray[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

//MARK: - ScrollView Delegates
extension UmrahPackagesDetailsVC : UIScrollViewDelegate {
    
    func scrollViewDidScroll(_ scrollView: UIScrollView){
        roundCorners(corners: [.topLeft, .topRight], radius: 30, containerView: containerView)
    }
    
    func roundCorners(corners: UIRectCorner, radius: CGFloat, containerView: UIView){
        let maskPath = UIBezierPath(roundedRect: containerView.bounds, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        let maskLayer = CAShapeLayer()
        maskLayer.frame = containerView.bounds
        maskLayer.path = maskPath.cgPath
        containerView.layer.mask = maskLayer
    }
}

//MARK: - API Manager
extension UmrahPackagesDetailsVC {
    private func networkCallForApplyPackageGet(tickedID:Int, packageID: Int){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.applyPackageGet(tickedID: tickedID, packageID: packageID){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        self.cities = data.cities
                        self.packageTitleLabel.text = data.package?.title ?? ""
                        self.packageDateRangeLabel.text = self.dateRange ?? ""
                        self.packageAmount = data.package?.price ?? 0
                        self.makkahHotelNameLabel.text = data.package?.makkahHotel ?? ""
                        self.madinahHotelNameLabel.text = data.package?.madinahHotel ?? ""
                        let makkahHotelDistance = String(describing: data.package?.makkahHotelDistance ?? "")
                        let madinaHotelDistance = String(describing: data.package?.madinahHotelDistance ?? "")
                        self.makkahHotelDistance.text = StringConstants.DISTANCE_ALONG_SPACE_COLUMN + makkahHotelDistance
                        self.madinahHotelDistanceLabel.text = StringConstants.DISTANCE_ALONG_SPACE_COLUMN + madinaHotelDistance
                        self.makkahHotelRatingView.rating = Double(data.package?.makkahHotelStars ?? "") ?? 0
                        self.madinahHotelRatingView.rating = Double(data.package?.madinahHotelStars ?? "") ?? 0
                        self.packagePriceLabel.text = data.package?.price?.toString().formatPrice()
                        self.priceLabel.text = data.package?.price?.toString().formatPrice()
                        self.totalAmountLabel.text = data.package?.price?.toString().formatPrice()
                    }
                } else {
                    self.sessionOut()
                }
            case .failure(let failure):
                let error = self.didGetError(with: failure)
                print(error)
            }
        }
    }
    
    private func networkCallForApplyPackages(data: ApplyPackageParam){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.applyPackages(data: data){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        let bookingId = data.bookingID ?? 0
                        self.bookingId = bookingId
                        if self.paymentMethod == PaymentMethod.card.rawValue {
                            /// Integrate Payment By Card
                            self.networkCallCreateStripCustomer()
                        } else {
                            self.directToSuccessScreen()
                        }
                    }
                } else {
                    print(response.message ?? "")
                }
            case .failure(let failure):
                let error = self.didGetError(with: failure)
                print(error)
            }
        }
    }
    
    private func networkCallUpdateCardPayment(bookingID:Int, Status:String){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.updateCardPayment(bookingID: bookingID, status: Status){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if response.message != nil {
                        self.directToSuccessScreen()
                    }
                } else {
                    let message = response.message ?? ""
                    self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                }
            case .failure(let failure):
                let error = failure.message
                self.showToast(message: error, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
    
    private func networkCallCreateStripCustomer(){
        ProgressView.shared.startAnimating(in: self.view)
        PaymentManager.shared.createStripeCustomer { result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let customer):
                if let id = customer.id {
                    self.networkCallCreateEphemeralKeys(customer: id)
                }
            case .failure(let failure):
                let message = failure.error?.message ?? ""
                self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
    
    private func networkCallCreateEphemeralKeys(customer:String){
        ProgressView.shared.startAnimating(in: self.view)
        PaymentManager.shared.createEphemeralKeys(customer: customer){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let data):
                let amount = self.totalAmount ?? 0
                let aggrigateAmount = amount * 100
                let paymentIntent = PaymentIntent(amount: aggrigateAmount, customerID: customer, currency: "pkr", secret: data.secret ?? "", description: "Umrah Flex payment")
                self.networkCallPaymentIntent(data: paymentIntent)
            case .failure(let failure):
                let message = failure.error?.message ?? ""
                self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
    
    private func networkCallPaymentIntent(data: PaymentIntent){
        ProgressView.shared.startAnimating(in: self.view)
        PaymentManager.shared.createPaymentIntent(data: data){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let clientSecret = response.clientSecret {
                    self.paymentIntent(clientSecret: clientSecret, data: data)
                }
            case .failure(let failure):
                let message = failure.error?.message ?? ""
                self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
    
    private func paymentIntent(clientSecret: String?, data: PaymentIntent){
        guard let clientSecret = clientSecret else {
            self.showToast(message: "Something Went Wrong!", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            return
        }
        STPAPIClient.shared.publishableKey = Constants.STRIPE_PUBLISHABLE_KEY
        var configuration = PaymentSheet.Configuration()
        configuration.merchantDisplayName = "UMRAH POINT"
        configuration.customer = .init(id: data.customerID ?? "", ephemeralKeySecret: data.secret ?? "")
        configuration.primaryButtonColor = .systemBlue
        let paymentSheet = PaymentSheet(paymentIntentClientSecret: clientSecret, configuration: configuration)
        paymentSheet.present(from: self){ result in
            switch result {
            case .completed:
                self.showToast(message: "Payment was successfull!", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                let bookingId = self.bookingId ?? 0
                self.networkCallUpdateCardPayment(bookingID: bookingId, Status: "succeed")
            case .canceled:
                self.showToast(message: "Payment was cancelled!", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            case .failed(let error):
                let message = error.localizedDescription
                self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                
            }
        }
    }
}

//MARK: - UmrahPacakgesDetailsVC Datasource
extension UmrahPackagesDetailsVC : UmrahPackagesDetailsScreenDatasources {
    func didSetPackageInfo(ticketID: Int?, packageID: Int?, dateRange:String?){
        self.ticketId = ticketID
        self.packageId = packageID
        self.dateRange = dateRange
    }
}

//MARK: - NumberOfPilgrimsPopup Delegates
extension UmrahPackagesDetailsVC : NumberOfPilgrimPopupDelegates {
    func didSetNumberOfPilgrims(with persons: String){
        /// Update TableView
        self.isPersonSelected = true
        self.datasourceArray.removeAll()
        let personInt = Int(persons) ?? 1
        for i in 1...personInt {
            self.datasourceArray.append(i)
        }
        defer {
            UIView.animate(withDuration: 0, animations: {
                self.tableViewContainerView.layoutIfNeeded()
                self.tableViewContainerView.layoutIfNeeded()
                self.tableView.layoutIfNeeded()
                self.tableView.layoutSubviews()
                self.view.layoutSubviews()
                self.view.layoutIfNeeded()
            }){(complete) in
                self.tableViewHeightAnchor.constant = self.tableView.contentSize.height
            }
        }
        self.numberOfPilgrimsLabel.text = persons
        self.totalPersonsLabel.text = persons + " Person"
        self.PersonsLabel.text = persons
        let amount = self.packageAmount ?? 0
        let person = Int(persons) ?? 1
        self.count = person
        let totalAmount = amount * person
        self.totalAmount = totalAmount
        self.totalAmountLabel.text = totalAmount.toString().formatPrice()
        self.priceLabel.text = totalAmount.toString().formatPrice()
        self.tableViewHeightAnchor.constant = 10000
        self.tableView.reloadData()
    }
}

//MARK: - PassportDataCellDelegates
extension UmrahPackagesDetailsVC : PassportDataCellDelegate {
    func didFindError(with error: Errors?){
        let errorMessage = error?.localizedErrors ?? ""
        self.showToast(message: errorMessage, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
    }
    
    func didTapChooseFile(for passport: Passport?, for person: String?){
        self.person = person
        if let passport = passport {
            self.passportArray.append(passport)
        }
        UserDefaults.standard.removeObject(forKey: UserdefaultKeys.PASSPORT_EMAIL)
        UserDefaults.standard.removeObject(forKey: UserdefaultKeys.PASSPORT_PHONE)
        UserDefaults.standard.removeObject(forKey: UserdefaultKeys.PASSPORT_USERNAME)
        UserDefaults.standard.synchronize()
    }
}
