//
//  TransportVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/04/2024.
//

import UIKit

class TransportVC: UIViewController {
    
    //MARK: - Variables
    private var numberofPersons : String?
    private var isPickupSelected = false
    private var isDropoffSelected = false
    private var isDateSelected = false
    private var isTimeSelected = false
    private var selectedServices = [Services]()
    private var prices = [CustomPrices]()
    private var containsVisa = false
    private var containsHotel = false
    private var containsTransport = false
    private var containsTicket = false
    private var pickupID : Int?
    private var dropoffID : Int?
    private var selectedDate : String?
    private var selectedTime : String?
    private var selectedVehicleIndexPath: IndexPath?
    private var vehicleCounts: [IndexPath: Int] = [:]
    private var selectedVehicleIndexPaths: Set<IndexPath> = []
    private var pickupPlaces = [PickupData]()
    private var dropOffPlaces = [DropOffData]()
    private var transportArray = [TransportData]()
    private var totalExpenses = [Charges]()
    private var transportCost: Int?
    private var selectedTransportCounts: String?
    private var selectedTransportdIds : String?
    private var visaData: VisaServiceData?
    private var ticketData: TicketServiceData?
    private var makkahHotelData: HotelServiceData?
    private var madinaHotelData: HotelServiceData?
    private var otherHotelData: HotelServiceData?
    private var transportData: TransportServiceData?
    
    //MARK: - IBOutlets
    @IBOutlet weak var pickupView: UIView!{
        didSet{
            pickupView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(pickupViewTapped(_:)))
            pickupView.addGestureRecognizer(tapGesture)
            pickupView.isUserInteractionEnabled = true
        }
    }
    
    @IBOutlet weak var dropoffView: UIView!{
        didSet{
            dropoffView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dropoffViewTapped(_:)))
            dropoffView.addGestureRecognizer(tapGesture)
            dropoffView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var dateView: UIView!{
        didSet{
            dateView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dateViewTapped(_:)))
            dateView.addGestureRecognizer(tapGesture)
            dateView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var timeView: UIView!{
        didSet{
            timeView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(timeViewTapped(_:)))
            timeView.addGestureRecognizer(tapGesture)
            timeView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var searchView: UIView!{
        didSet{
            searchView.layer.cornerRadius = 10
            searchView.layer.masksToBounds = true
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(searchViewTapped(_:)))
            searchView.addGestureRecognizer(tapGesture)
            searchView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var nextButtonOutlet: UIButton!{
        didSet{
            nextButtonOutlet.layer.cornerRadius = 10
            nextButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var summeryView: UIView!{
        didSet{
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(summeryViewTapped(_:)))
            summeryView.addGestureRecognizer(tapGesture)
            summeryView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var pickupLabel: UILabel!
    @IBOutlet weak var dropoffLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var timeLabel: UILabel!
    @IBOutlet weak var transportTableViewContainer: UIView!
    @IBOutlet weak var transportTableView: UITableView!
    @IBOutlet weak var chargesTableView: UITableView!
    @IBOutlet weak var chargesTableViewContainer: UIView!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var amountView: UIView!
    @IBOutlet weak var emptyListImageView: UIImageView!
    @IBOutlet weak var transportTableViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var chargesTableViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var searchFilterLabel: UILabel!
    @IBOutlet weak var searchFilterTopAnchor: NSLayoutConstraint!
    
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
    
    @IBAction func nextButtonPressed(_ sender: Any){
        /// Next button tapped
        if selectedVehicleIndexPaths.count == 0 {
            self.showToast(message: ErrorStrings.TRANSPORT_NOT_SELECTED, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            navigateToNextScreen(selectedServices: selectedServices)
        }
    }
    
    //MARK: - Objective Functions
    @objc private func pickupViewTapped(_ sender: UITapGestureRecognizer){
        let options = self.pickupPlaces
        Utils.setDropdownMenu(options: options, originView: self.view, topAnchorView: pickupLabel, height: 300){ selectedOption in
            let selectedPickupID = selectedOption.pickupID ?? 0
            let place = selectedOption.name?.description ?? ""
            self.pickupID = selectedOption.pickupID
            self.pickupLabel.text = place
            self.isPickupSelected = true
            /// Network Call Dropoff Places
            self.networkCallGetDropOffPlaces(pickupID: selectedPickupID)
        }
    }
    
    @objc private func dropoffViewTapped(_ sender: UITapGestureRecognizer){
        if !isPickupSelected {
            self.showToast(message: "Please select pickup place first!", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            let options = self.dropOffPlaces
            Utils.setDropdownMenu(options: options, originView: self.view, topAnchorView: dropoffView, height: 300){ selectedOption in
                self.dropoffLabel.text = selectedOption.name?.description ?? ""
                self.dropoffID = selectedOption.id?.toInt()
                self.isDropoffSelected = true
            }
        }
    }
    
    @objc private func dateViewTapped(_ sender: UITapGestureRecognizer){
        let vc = Storyboards.POPUP.instantiateViewController(withIdentifier: Identifiers.Popups.DATE_PICKER_POPUP) as! DatePickerPopup
        vc.didSetDelegates(with: self, type: nil)
        self.present(vc, animated: true)
    }
    
    @objc private func timeViewTapped(_ sender: UITapGestureRecognizer){
        let vc = Storyboards.POPUP.instantiateViewController(withIdentifier: Identifiers.Popups.TIME_PICKER_POPUP) as! TimePickerPopup
        vc.didSetDelegates(self)
        self.present(vc, animated: true)
    }
    
    @objc private func searchViewTapped(_ sender: UITapGestureRecognizer){
        if !isDropoffSelected || !isPickupSelected || !isTimeSelected || !isDateSelected {
            self.showToast(message: ErrorStrings.TOAST_EMPTY_FIELD, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            //Network Call Transport List
            let date = selectedDate ?? ""
            let pickupPlaceID = pickupID ?? 0
            let dropoffPlaceID = dropoffID ?? 0
            _ = selectedTime ?? ""
            networkCallGetTransportList(pickupID: pickupPlaceID, dropoffID: dropoffPlaceID, date: date)
        }
    }
    
    @objc private func summeryViewTapped(_ sender: UITapGestureRecognizer){
        let vc = Storyboards.POPUP.instantiateViewController(withIdentifier: Identifiers.Popups.PAYMENT_SUMMERY) as! PaymentSummeryPopup
        vc.didSetServicePrice(for: prices)
        self.present(vc, animated: true)
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        initTableViewDelegatesAndNib()
        setupViews()
        ///Network Call PickupPlaces
        networkCallGetPickupPlaces()
    }
    
    private func initTableViewDelegatesAndNib(){
        let chargesNib = UINib(nibName: CellNames.CHARGES_CELL, bundle: nil)
        chargesTableView.register(chargesNib, forCellReuseIdentifier: Identifiers.Cells.CHARGES_CELL)
        let transportNib = UINib(nibName: CellNames.TRANSPORT_CELL, bundle: nil)
        transportTableView.register(transportNib, forCellReuseIdentifier: Identifiers.Cells.TRANSPORT_CELL)
        transportTableView.delegate = self
        transportTableView.dataSource = self
        chargesTableView.delegate = self
        chargesTableView.dataSource = self
    }
    
    private func setupViews(){
        transportTableView.isHidden = true
        amountView.isHidden = true
        chargesTableViewContainer.isHidden = true
        summeryView.isHidden = true
        nextButtonOutlet.isHidden = true
        /// Show Empty List
        emptyListImageView.isHidden = false
        searchFilterLabel.isHidden = false
        searchFilterLabel.text = StringConstants.SEARCH_FILTER_TEXT
        searchFilterTopAnchor.constant = 20
    }
    
    private func initHotelTableViewDatasources(){
        defer {
            UIView.animate(withDuration: 0, animations: {
                self.transportTableViewContainer.layoutIfNeeded()
                self.transportTableViewContainer.layoutSubviews()
                self.transportTableView.layoutIfNeeded()
                self.transportTableView.layoutSubviews()
                self.chargesTableViewContainer.layoutIfNeeded()
                self.chargesTableViewContainer.layoutSubviews()
                self.chargesTableView.layoutIfNeeded()
                self.chargesTableView.layoutSubviews()
                self.view.layoutSubviews()
                self.view.layoutIfNeeded()
                self.transportTableView.reloadData()
                self.chargesTableView.reloadData()
            }){(complete) in
                self.transportTableViewHeightAnchor.constant = self.transportTableView.contentSize.height
                self.chargesTableViewHeightAnchor.constant = self.chargesTableView.contentSize.height
            }
        }
        emptyListImageView.isHidden = true
        searchFilterLabel.isHidden = true
        searchFilterLabel.text = ""
        searchFilterTopAnchor.constant = 0
        transportTableView.isHidden = false
        amountView.isHidden = false
        chargesTableViewContainer.isHidden = false
        summeryView.isHidden = false
        nextButtonOutlet.isHidden = false
        chargesTableViewHeightAnchor.constant = 10000
        transportTableViewHeightAnchor.constant = 100000
    }
    
    private func directTowardBasicDetailsScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.BASIC_DETAILS_SCREEN) as! BasicDetailsVC
        vc.didSetNumberOfPerson(persons: numberofPersons, with: prices)
        vc.didSetServices(visa: self.visaData, ticket: self.ticketData, MakkahHotel: self.makkahHotelData, MadinaHotel: self.madinaHotelData, OtherHotel: self.otherHotelData, transport: self.transportData)
        self.navigationController?.pushViewController(vc, animated: true)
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
        initHotelTableViewDatasources()
    }
    
    private func navigateToNextScreen(selectedServices: [Services]){
        /// Check which services are selected
        for service in selectedServices {
            switch service.serviceName {
            case StringConstants.VISA:
                containsVisa = true
            case StringConstants.HOTEL:
                containsHotel = true
            case StringConstants.TRANSPORT:
                containsTransport = true
            case StringConstants.TICKET:
                containsTicket = true
            default:
                break
            }
        }
        /// Check if all services were previously selected
        let allServicesSelected = selectedServices.count == 4
        /// Handle individual services
        if allServicesSelected {
            //TODO: All services selected
            directTowardBasicDetailsScreen()
            return
        }
        /// Handle combinations of selected services
        if containsVisa {
            if containsHotel {
                if containsTransport {
                    if containsTicket {
                        //TODO: Visa, Hotel, Transport, and Ticket selected
                        directTowardBasicDetailsScreen()
                        return
                    } else {
                        //TODO: Visa, Hotel, and Transport selected
                        directTowardBasicDetailsScreen()
                        return
                    }
                }
            } else if containsTransport {
                if containsTicket {
                    //TODO: Visa, Transport, and Ticket selected
                    directTowardBasicDetailsScreen()
                    return
                } else {
                    //TODO: Visa and Transport selected
                    directTowardBasicDetailsScreen()
                    return
                }
            }
        } else if containsHotel {
            if containsTransport {
                if containsTicket {
                    //TODO: Hotel, Transport, and Ticket selected
                    directTowardBasicDetailsScreen()
                    return
                } else {
                    //TODO: Hotel and Transport selected
                    directTowardBasicDetailsScreen()
                    return
                }
            }
        } else if containsTransport {
            if containsTicket {
                //TODO: Transport and Ticket selected
                directTowardBasicDetailsScreen()
                return
            } else {
                //TODO: Transport only selected
                self.numberofPersons = nil
                directTowardBasicDetailsScreen()
                return
            }
        } else {
            //TODO: No Service Selected
            return
        }
    }
}

//MARK: - TableView Delegates And Datasources
extension TransportVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == chargesTableView {
            return totalExpenses.count
        } else {
            return transportArray.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == chargesTableView {
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.CHARGES_CELL, for: indexPath) as! ChargesCell
            cell.didSetData(for: totalExpenses[indexPath.row])
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.TRANSPORT_CELL, for: indexPath) as! TransportCell
            cell.didSetData(for: transportArray[indexPath.row])
            cell.didSetDelegates(self, with: indexPath)
            cell.resetView()
            if selectedVehicleIndexPaths.contains(indexPath){
                cell.incrementView.isHidden = false
                cell.selectButtonOutlet.isHidden = true
            } else {
                cell.incrementView.isHidden = true
                cell.selectButtonOutlet.isHidden = false
            }
            if vehicleCounts[indexPath] == nil {
                vehicleCounts[indexPath] = 1
            }
            let count = vehicleCounts[indexPath] ?? 1
            cell.numberOfVehicleLabel.text = "\(count)"
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}


//MARK: - API Manager
extension TransportVC {
    private func networkCallGetPickupPlaces(){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getPickupPlaces { result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        self.pickupPlaces = data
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
    
    private func networkCallGetDropOffPlaces(pickupID: Int?){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getDropOffPlaces(pickupID: pickupID){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        self.dropOffPlaces = data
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
    
    private func networkCallGetTransportList(pickupID:Int?, dropoffID:Int?, date:String?){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getTransportList(pickupID: pickupID, dropoffID: dropoffID, date: date){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        if data.count > 0 {
                            self.transportArray = data
                            self.updateTotalCharges()
                        } else {
                            self.setupViews()
                            self.searchFilterLabel.text = "No data found!"
                        }
                    }
                } else {
                    let message = response.message ?? ""
                    print(message)
                    self.sessionOut()
                }
            case .failure(let failure):
                let errorMessage = failure.message
                self.showToast(message: errorMessage, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
}

//MARK: - DataPickerPopupDelegates
extension TransportVC : DatePickerPopupDelegate {
    func didSetSelectedDate(with date: String?, for type: DatePicker?){
        self.dateLabel.text = date ?? ""
        self.selectedDate = date
        self.isDateSelected = true
    }
}

//MARK: - Selected Services Delegates
extension TransportVC: SelectedServicesDelegates {
    func didSetServices(visa: VisaServiceData?, ticket: TicketServiceData?, MakkahHotel: HotelServiceData?, MadinaHotel: HotelServiceData?, OtherHotel: HotelServiceData?, transport: TransportServiceData?){
        self.visaData = visa
        self.ticketData = ticket
        self.makkahHotelData = MakkahHotel
        self.madinaHotelData = MadinaHotel
        self.otherHotelData = OtherHotel
    }
    
    func didSetNumberOfPerson(persons: String?, with prices: [CustomPrices]){
        self.numberofPersons = persons
        self.prices = prices
    }
    
    func didSetSelectedService(for services: [Services]){
        self.selectedServices = services
    }
}

//MARK: - TimePickerPopup Delegates
extension TransportVC: TimePickerDelegates {
    func setSelectedTime(time: String){
        self.timeLabel.text = time
        self.selectedTime = time
        self.isTimeSelected = true
    }
}

//MARK: - TransportCell Delegates
extension TransportVC: TransportCellDelegates {
    func didIncreaseVehicleCount(at indexPath: IndexPath?, with value: Int?) {
        guard let indexPath = indexPath else { return }
        vehicleCounts[indexPath, default: 1] += 1
        updateSelectedCountsAndIds()
        updatePrices()
        transportTableView.reloadRows(at: [indexPath], with: .none)
    }
    
    func didDecreaseVehicleCount(at indexPath: IndexPath?, with value: Int?){
        guard let indexPath = indexPath else { return }
        let currentValue = vehicleCounts[indexPath, default: 1]
        if currentValue > 1 {
            vehicleCounts[indexPath] = currentValue - 1
            updateSelectedCountsAndIds()
            updatePrices()
            transportTableView.reloadRows(at: [indexPath], with: .none)
        } else {
            vehicleCounts[indexPath] = nil
            selectedVehicleIndexPaths.remove(indexPath)
            let cell = transportTableView.cellForRow(at: indexPath) as? TransportCell
            cell?.resetView()
            cell?.incrementView.isHidden = true
            cell?.selectButtonOutlet.isHidden = false
            updateSelectedCountsAndIds()
            updatePrices()
            transportTableView.reloadRows(at: [indexPath], with: .none)
        }
    }
    
    func didSelectVehicle(at indexPath: IndexPath?){
        guard let indexPath = indexPath else { return }
        if selectedVehicleIndexPaths.contains(indexPath){
            selectedVehicleIndexPaths.remove(indexPath)
            vehicleCounts[indexPath] = nil
            let cell = transportTableView.cellForRow(at: indexPath) as? TransportCell
            cell?.resetView()
            cell?.incrementView.isHidden = true
            cell?.selectButtonOutlet.isHidden = false
        } else {
            selectedVehicleIndexPaths.insert(indexPath)
            let cell = transportTableView.cellForRow(at: indexPath) as? TransportCell
            cell?.incrementView.isHidden = false
            cell?.selectButtonOutlet.isHidden = true
            if vehicleCounts[indexPath] == nil {
                vehicleCounts[indexPath] = 1
            }
        }
        updateSelectedCountsAndIds()
        updatePrices()
        transportTableView.reloadRows(at: [indexPath], with: .none)
    }
    
    private func updatePrices(){
        var totalPersons = 0
        var totalCharges = 0
        for indexPath in selectedVehicleIndexPaths {
            let data = transportArray[indexPath.row]
            let count = vehicleCounts[indexPath] ?? 1
            let vehiclePrice = data.price ?? 0
            totalPersons += count
            totalCharges += count * vehiclePrice
        }
        if let index = prices.firstIndex(where:{$0.serviceType == .TRANSPORT}){
            if totalPersons == 0 {
                prices.remove(at: index)
            } else {
                prices[index].person = totalPersons
                prices[index].totalCharges = totalCharges
            }
        } else if totalPersons > 0 {
            let price = CustomPrices(serviceType: .TRANSPORT, service: "Transport", person: totalPersons, servicePrice: 0, days: nil, suitName: nil, totalCharges: totalCharges, suitId: nil)
            prices.append(price)
        }
        let vehicleQuantity = self.selectedTransportCounts ?? ""
        let vehicleIds = self.selectedTransportdIds ?? ""
        let transportTime = self.selectedTime ?? ""
        let transportDate = self.selectedDate ?? ""
        let transportFrom = self.pickupID ?? 0
        let transportTo = self.dropoffID ?? 0
        let transportData = TransportServiceData(transportCost: totalCharges, vehicleQuantity: vehicleQuantity, vehicleId: vehicleIds, transportFrom: transportFrom, transportTo: transportTo, transportDate: transportDate, transportTime: transportTime)
        self.transportData = transportData
        updateTotalCharges()
    }
    
    private func updateSelectedCountsAndIds(){
        var selectedCounts = [String]()
        var selectedIds = [String]()
        for indexPath in selectedVehicleIndexPaths {
            let count = vehicleCounts[indexPath] ?? 1
            let transport = transportArray[indexPath.row]
            if let id = transport.id {
                selectedIds.append("\(id)")
            }
            selectedCounts.append("\(count)")
        }
        selectedTransportCounts = selectedCounts.joined(separator: ",")
        selectedTransportdIds = selectedIds.joined(separator: ",")
    }
}

