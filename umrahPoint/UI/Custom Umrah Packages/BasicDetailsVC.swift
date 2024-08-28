//
//  BasicDetailsVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/04/2024.
//

import UIKit
import StripePaymentSheet

class BasicDetailsVC: UIViewController {
    
    //MARK: - Variables
    private var numberofPersons : String?
    private var isPersonSelected = false
    private var count : Int?
    private var person : String?
    private var isCitySelected = false
    private var isCheckBoxMarked = false
    private var passportDatasource = [Int]()
    private var prices = [CustomPrices]()
    private var totalExpenses = [Charges]()
    private var visaData: VisaServiceData?
    private var ticketData: TicketServiceData?
    private var makkahHotelData: HotelServiceData?
    private var madinaHotelData: HotelServiceData?
    private var otherHotelData: HotelServiceData?
    private var transportData: TransportServiceData?
    private var passportArray = [Passport]()
    private var passports : String?
    private var paymentID : String?
    
    //MARK: - IBOutlets
    @IBOutlet weak var passportTableviewContainerHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var basicDetailsViewLeadingAnchor: NSLayoutConstraint!
    @IBOutlet weak var basicDetailsViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var basicDetailsViewBottomAnchor: NSLayoutConstraint!
    @IBOutlet weak var basicDetailsView: UIView!
    @IBOutlet weak var passportTableViewContainerBottomAnchor: NSLayoutConstraint!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var passportTableviewContainer: UIView!
    @IBOutlet weak var chargesTableviewContainer: UIView!
    @IBOutlet weak var passportTableview: UITableView!
    @IBOutlet weak var chargesTableview: UITableView!
    @IBOutlet weak var passportTableviewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var chargesTableviewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var amountView: UIView!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var checkBoxImageView: UIImageView!{
        didSet{
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(checkBoxImageTapped(_:)))
            checkBoxImageView.addGestureRecognizer(tapGesture)
            checkBoxImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var confirmButtonOutlet: UIButton!{
        didSet{
            confirmButtonOutlet.layer.cornerRadius = 10
            confirmButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var summeryView: UIView!{
        didSet{
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(summeryViewTapped(_:)))
            summeryView.addGestureRecognizer(tapGesture)
            summeryView.isUserInteractionEnabled = true
        }
    }
    
    //MARK: - View Life Span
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
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - IBActions
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func confirmButtonPressed(_ sender: Any){
        if isCheckBoxMarked{
            self.showToast(message: ErrorStrings.TOAST_AGREE_TERMS_AND_CONDITIONS, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            if self.numberofPersons != nil {
                if passportArray.count > 0  && count == passportArray.count {
                    networkCallCreateStripCustomer()
                } else {
                    let person = self.person ?? "Person-1"
                    let errorMessage = ErrorStrings.PASSPORT_DATA_REQURIED + String(describing: person)
                    self.showToast(message: errorMessage, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                }
            } else {
                networkCallCreateStripCustomer()
            }
        }
    }
    
    //MARK: - Objective Functions
    @objc private func summeryViewTapped(_ sender: UITapGestureRecognizer){
        let vc = Storyboards.POPUP.instantiateViewController(withIdentifier: Identifiers.Popups.PAYMENT_SUMMERY) as! PaymentSummeryPopup
        vc.didSetServicePrice(for: prices)
        self.present(vc, animated: true)
    }
    
    @objc private func checkBoxImageTapped(_ sender: UITapGestureRecognizer){
        if isCheckBoxMarked {
            checkBoxImageView.image = ImageConstants.CHECK_BOX_MARKED
            isCheckBoxMarked = false
        } else {
            checkBoxImageView.image = ImageConstants.CHECK_BOX_GRAY
            isCheckBoxMarked = true
        }
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        updatePassports()
        updateTotalCharges()
        isCheckBoxMarked = true
    }
    
    private func initChargesTableViewDelegatesAndNib(){
        defer {
            UIView.animate(withDuration: 0, animations: {
                self.chargesTableviewContainer.layoutIfNeeded()
                self.chargesTableviewContainer.layoutSubviews()
                self.chargesTableview.layoutIfNeeded()
                self.chargesTableview.layoutSubviews()
                self.view.layoutSubviews()
                self.view.layoutIfNeeded()
                self.chargesTableview.reloadData()
            }){(complete) in
                self.chargesTableviewHeightAnchor.constant = self.chargesTableview.contentSize.height
            }
        }
        let chargesNib = UINib(nibName: CellNames.CHARGES_CELL, bundle: nil)
        chargesTableview.register(chargesNib, forCellReuseIdentifier: Identifiers.Cells.CHARGES_CELL)
        chargesTableview.delegate = self
        chargesTableview.dataSource = self
        chargesTableviewHeightAnchor.constant = 1000
    }
    
    private func initPassportTableViewDelegatesAndNib(){
        defer {
            UIView.animate(withDuration: 0, animations: {
                self.passportTableviewContainer.layoutIfNeeded()
                self.passportTableviewContainer.layoutSubviews()
                self.passportTableview.layoutIfNeeded()
                self.passportTableview.layoutSubviews()
                self.view.layoutSubviews()
                self.view.layoutIfNeeded()
                self.passportTableview.reloadData()
            }){(complete) in
                self.passportTableviewHeightAnchor.constant = self.passportTableview.contentSize.height
            }
        }
        let passportNib = UINib(nibName: CellNames.PASSPORT_DATA_CELL, bundle: nil)
        passportTableview.register(passportNib, forCellReuseIdentifier: Identifiers.Cells.PASSPORT_DATA_CELL)
        passportTableview.delegate = self
        passportTableview.dataSource = self
        passportTableviewHeightAnchor.constant = 1000
    }
    
    private func updatePassports(){
        if passportDatasource.count > 0 {
            initPassportTableViewDelegatesAndNib()
        } else {
            basicDetailsViewBottomAnchor.constant = 0
            basicDetailsViewHeightAnchor.constant = 0
            passportTableViewContainerBottomAnchor.constant = 0
            passportTableviewContainerHeightAnchor.constant = 0
            passportTableviewHeightAnchor.constant = 0
            passportTableviewContainer.isHidden = true
            passportTableview.isHidden = true
        }
    }
    
    private func updateTotalCharges(){
        priceLabel.text = "0".formatPrice()
        totalExpenses.removeAll()
        for price in prices {
            if let charges = price.totalCharges, let service = price.service {
                let expense = Charges(service: service, charges: charges)
                totalExpenses.append(expense)
            }
        }
        let totalCharges = totalExpenses.reduce(0){$0 + ($1.charges ?? 0)}
        priceLabel.text = totalCharges.toString().formatPrice()
        initChargesTableViewDelegatesAndNib()
    }
    
    private func calculateTotalAmount() -> Int {
        let visaCharges = visaData?.visaCost ?? 0
        let ticketCharges = ticketData?.ticketCost ?? 0
        let makkahHotelCost = makkahHotelData?.hotelCost ?? 0
        let madinaHotelCost = madinaHotelData?.hotelCost ?? 0
        let otherHotelCost = otherHotelData?.hotelCost ?? 0
        let transportCost = transportData?.transportCost ?? 0
        let sum = visaCharges + ticketCharges + makkahHotelCost + madinaHotelCost + otherHotelCost + transportCost
        return sum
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
    
    private func didSetDataForSaveCustomBooking(paymentID: String?, brand: String?, cardLast4Digits: Int?, chargeID:String?, paymentStatus:String?){
        let name = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_NAME)
        let email = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_EMAIL)
        let phone = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_PHONE)
        let city = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_CITY)
        let visa = self.visaData
        let ticket = self.ticketData
        let makkahHotel = self.makkahHotelData
        let madinaHotel = self.madinaHotelData
        let otherHotel = self.otherHotelData
        let transport = self.transportData
        let persons = self.numberofPersons?.toInt() ?? 0
        let total = calculateTotalAmount()
        let visaCost = visa?.visaCost ?? 0
        let ticketCost = ticket?.ticketCost ?? 0
        let makkahHotelCost = makkahHotel?.hotelCost ?? 0
        let madinaHotelCost = madinaHotel?.hotelCost ?? 0
        let otherHotelCost = otherHotel?.hotelCost ?? 0
        let totalHotelCost = makkahHotelCost + madinaHotelCost + otherHotelCost
        let transportCost = transport?.transportCost ?? 0
        if let jsonData = didConvertArrayToDictionary(passports: passportArray){
            if let passports = JSONHandler.arrangedResponseData(jsonData){
                self.passports = passports
            }
        }
        let passports = self.passports ?? ""
        let visaServiceID = visa?.visaServiceID ?? 0
        let visaFrom = visa?.visaToCountry ?? 0
        let visaTo = visa?.visaToCountry ?? 0
        let paymentID = paymentID ?? ""
        let brand = brand ?? ""
        let chargeID = chargeID ?? ""
        let cardLast4Digits = cardLast4Digits ?? 0
        let ticketID = ticket?.ticketID ?? 0
        let makkahDateFrom = Utils.didConvertHotelDateFormat(makkahHotel?.dateFrom)
        let makkahDateTo = Utils.didConvertHotelDateFormat(makkahHotel?.dateTo)
        let makkahSuitID = makkahHotel?.suidID ?? 0
        let makkahHotelID = makkahHotel?.hotelID ?? 0
        let madinaDateFrom = Utils.didConvertHotelDateFormat(madinaHotel?.dateFrom)
        let madinaDateTo = Utils.didConvertHotelDateFormat(madinaHotel?.dateTo)
        let madinaSuitID = madinaHotel?.suidID ?? 0
        let madinaHotelID = madinaHotel?.hotelID ?? 0
        let otherDateFrom = Utils.didConvertHotelDateFormat(otherHotel?.dateFrom)
        let otherDateTo = Utils.didConvertHotelDateFormat(otherHotel?.dateTo)
        let otherSuitID = otherHotel?.suidID ?? 0
        let otherHotelID = otherHotel?.hotelID ?? 0
        let vehiclesQuantity = transport?.vehicleQuantity ?? ""
        let vehicleIDs = transport?.vehicleId ?? ""
        let transportFrom = transport?.transportFrom ?? 0
        let transportTo = transport?.transportTo ?? 0
        let transportDate = Utils.didConvertTransportDateFormat(transport?.transportDate)
        let transportTime = transport?.transportTime ?? ""
        let selectedServicesParams = SelectedServicesParams(name: name, email: email, phone: phone, city: city, paymentStatus: paymentStatus, persons: persons, total: total, visaCost: visaCost, ticketCost: ticketCost, totalHotelCost: totalHotelCost, transportCost: transportCost, passsports: passports, visaServiceID: visaServiceID, visaFrom: visaFrom, visaTo: visaTo, paymentID: paymentID, brand: brand, chargeId: chargeID, cardLast4Digits: cardLast4Digits, ticketID: ticketID, makkahDateFrom: makkahDateFrom, makkahDateTo: makkahDateTo, makkahSuitID: makkahSuitID, makkahHotelID: makkahHotelID, makkahHotelCost: makkahHotelCost, madinaDateFrom: madinaDateFrom, madinaDateTo: madinaDateTo, madinaSuitID: madinaSuitID, madinaHotelID: madinaHotelID, madinaHotelCost: madinaHotelCost, otherDateFrom: otherDateFrom, otherDateTo: otherDateTo, otherSuitID: otherSuitID, otherHotelID: otherHotelID, otherHotelCost: otherHotelCost, vehiclesQuantity: vehiclesQuantity, vehicleIDs: vehicleIDs, transportFrom: transportFrom, transportTo: transportTo, transportDate: transportDate, transportTime: transportTime)
        networkCallSaveCustomBooking(data: selectedServicesParams)
    }
}

//MARK: - TableView Delegates And Datasources
extension BasicDetailsVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == chargesTableview {
            return totalExpenses.count
        } else {
            return passportDatasource.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == chargesTableview {
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.CHARGES_CELL, for: indexPath) as! ChargesCell
            cell.didSetData(for: totalExpenses[indexPath.row])
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.PASSPORT_DATA_CELL, for: indexPath) as! PassportDataCell
            cell.didSetData(for: passportDatasource[indexPath.row])
            cell.didSetDelegates(for: self, indexPath: indexPath, person: passportDatasource[indexPath.row])
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

//MARK: - Services Delegates
extension BasicDetailsVC: SelectedServicesDelegates {
    func didSetServices(visa: VisaServiceData?, ticket: TicketServiceData?, MakkahHotel: HotelServiceData?, MadinaHotel: HotelServiceData?, OtherHotel: HotelServiceData?, transport: TransportServiceData?){
        self.visaData = visa
        self.ticketData = ticket
        self.makkahHotelData = MakkahHotel
        self.madinaHotelData = MadinaHotel
        self.otherHotelData = OtherHotel
        self.transportData = transport
    }
    
    func didSetSelectedService(for services: [Services]){
        /// Do Nothing
    }
    
    func didSetNumberOfPerson(persons: String?, with prices: [CustomPrices]){
        self.numberofPersons = persons
        self.count = persons?.toInt()
        self.prices = prices
        if let person = persons {
            if let number = Int(person){
                for i in 1...number {
                    self.passportDatasource.append(i)
                }
            }
        }
    }
}

//MARK: - PassportDataCellDelegates
extension BasicDetailsVC : PassportDataCellDelegate {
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

//MARK: - API Manger
extension BasicDetailsVC {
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
                let amount = self.calculateTotalAmount()
                let aggrigateAmount = amount * 100
                let paymentIntent = PaymentIntent(amount: aggrigateAmount, customerID: customer, currency: "pkr", secret: data.secret ?? "", description: "Umrah Flex payment for package booking ID :")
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
                    self.paymentID = response.id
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
                self.didSetDataForSaveCustomBooking(paymentID: self.paymentID, brand: "Visa", cardLast4Digits: 0, chargeID: "0", paymentStatus: "succeed")
            case .canceled:
                self.showToast(message: "Payment was cancelled!", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            case .failed(let error):
                let message = error.localizedDescription
                self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
    
    private func networkCallSaveCustomBooking(data: SelectedServicesParams){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.saveCustomBooking(data: data){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if response.data != nil {
                        self.directToSuccessScreen()
                    }
                } else {
                    let message = response.message ?? ""
                    self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                }
            case .failure(let failure):
                let errorMessage = failure.message
                self.showToast(message: errorMessage, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
}
