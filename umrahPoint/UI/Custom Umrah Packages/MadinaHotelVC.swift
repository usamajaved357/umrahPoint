//
//  MadinaHotelVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 05/04/2024.
//

import UIKit

class MadinaHotelVC: UIViewController {
    
    //MARK: - Variables
    private var numberofPersons : String?
    private var isPersonSelected = false
    private var isCheckinDateSelected = false
    private var isCheckoutDateSelected = false
    private var checkinDate : String?
    private var checkoutDate : String?
    private var selectedServices = [Services]()
    private var prices = [CustomPrices]()
    private var hotelsArray = [HotelList]()
    private var selectedIndex : IndexPath?
    private var selectedSuitID: [IndexPath: Int] = [:]
    private var selectedRoomType: [IndexPath: String] = [:]
    private var isRoomSelected : Bool = false
    private var hotelID: Int?
    private var totalExpenses = [Charges]()
    private var visaData: VisaServiceData?
    private var ticketData: TicketServiceData?
    private var makkahHotelData: HotelServiceData?
    private var madinaHotelData: HotelServiceData?
    
    //MARK: - IBOutlets
    @IBOutlet weak var personView: UIView!{
        didSet{
            personView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(personsViewTapped(_:)))
            personView.addGestureRecognizer(tapGesture)
            personView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var checkinDateView: UIView!{
        didSet{
            checkinDateView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(checkInDateViewTapped(_:)))
            checkinDateView.addGestureRecognizer(tapGesture)
            checkinDateView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var checkOutDateView: UIView!{
        didSet{
            checkOutDateView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(checkOutDateViewTapped(_:)))
            checkOutDateView.addGestureRecognizer(tapGesture)
            checkOutDateView.isUserInteractionEnabled = true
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
    @IBOutlet weak var personLabel: UILabel!
    @IBOutlet weak var checkInDateLabel: UILabel!
    @IBOutlet weak var checkOutDateLabel: UILabel!
    @IBOutlet weak var hotelTableViewContainer: UIView!
    @IBOutlet weak var hotelTableView: UITableView!
    @IBOutlet weak var chargesTableView: UITableView!
    @IBOutlet weak var chargesTableViewContainer: UIView!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var amountView: UIView!
    @IBOutlet weak var emptyListImageView: UIImageView!
    @IBOutlet weak var hotelTableViewHeightAnchor: NSLayoutConstraint!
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
        if numberofPersons == nil || numberofPersons == "" {
            self.personLabel.text = StringConstants.SELECT_PERSONS
            self.isPersonSelected = false
        } else {
            initNumberOfPersons()
        }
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
        if !isRoomSelected {
            self.showToast(message: ErrorStrings.ROOM_NOT_SELECTED, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            showAddHotelPopupView(services: selectedServices)
        }
    }
    
    
    //MARK: - Objective Functions
    @objc private func personsViewTapped(_ sender: UITapGestureRecognizer){
        initNumberOfPersons()
    }
    
    @objc private func checkInDateViewTapped(_ sender: UITapGestureRecognizer){
        let vc = Storyboards.POPUP.instantiateViewController(withIdentifier: Identifiers.Popups.DATE_PICKER_POPUP) as! DatePickerPopup
        vc.didSetDelegates(with: self, type: .checkin)
        self.present(vc, animated: true)
    }
    
    @objc private func checkOutDateViewTapped(_ sender: UITapGestureRecognizer){
        let vc = Storyboards.POPUP.instantiateViewController(withIdentifier: Identifiers.Popups.DATE_PICKER_POPUP) as! DatePickerPopup
        vc.didSetDelegates(with: self, type: .checkout)
        self.present(vc, animated: true)
    }
    
    @objc private func searchViewTapped(_ sender: UITapGestureRecognizer){
        if !isPersonSelected || !isCheckinDateSelected || !isCheckoutDateSelected {
            self.showToast(message: ErrorStrings.TOAST_EMPTY_FIELD, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            let persons = numberofPersons?.toInt()
            let checkInDate = checkinDate ?? ""
            let checkOutDate = checkoutDate ?? ""
            let dateRange = "\(checkInDate) to \(checkOutDate)"
            let city = "Madina"
            let data = GetHotelsParams(persons: persons, dateRange: dateRange, city: city)
            networkCallForGetHotels(data: data)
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
        isPersonSelected = false
        isCheckinDateSelected = false
        isCheckoutDateSelected = false
    }
    
    private func initTableViewDelegatesAndNib(){
        let chargesNib = UINib(nibName: CellNames.CHARGES_CELL, bundle: nil)
        chargesTableView.register(chargesNib, forCellReuseIdentifier: Identifiers.Cells.CHARGES_CELL)
        let hotelNib = UINib(nibName: CellNames.HOTEL_CELL, bundle: nil)
        hotelTableView.register(hotelNib, forCellReuseIdentifier: Identifiers.Cells.HOTEL_CELL)
        hotelTableView.delegate = self
        hotelTableView.dataSource = self
        chargesTableView.delegate = self
        chargesTableView.dataSource = self
    }
    
    private func setupViews(){
        hotelTableView.isHidden = true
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
                self.hotelTableViewContainer.layoutIfNeeded()
                self.hotelTableViewContainer.layoutSubviews()
                self.hotelTableView.layoutIfNeeded()
                self.hotelTableView.layoutSubviews()
                self.chargesTableViewContainer.layoutIfNeeded()
                self.chargesTableViewContainer.layoutSubviews()
                self.chargesTableView.layoutIfNeeded()
                self.chargesTableView.layoutSubviews()
                self.view.layoutSubviews()
                self.view.layoutIfNeeded()
                self.hotelTableView.reloadData()
                self.chargesTableView.reloadData()
            }){(complete) in
                self.hotelTableViewHeightAnchor.constant = self.hotelTableView.contentSize.height
                self.chargesTableViewHeightAnchor.constant = self.chargesTableView.contentSize.height
            }
        }
        emptyListImageView.isHidden = true
        searchFilterLabel.isHidden = true
        searchFilterLabel.text = ""
        searchFilterTopAnchor.constant = 0
        hotelTableView.isHidden = false
        amountView.isHidden = false
        chargesTableViewContainer.isHidden = false
        summeryView.isHidden = false
        nextButtonOutlet.isHidden = false
        chargesTableViewHeightAnchor.constant = 10000
        hotelTableViewHeightAnchor.constant = 100000
    }
    
    private func initNumberOfPersons(){
        if numberofPersons != nil && numberofPersons != "" {
            self.personLabel.text = numberofPersons
            self.isPersonSelected = true
        } else {
            let options = [1,2,3,4,5,6,7,8,9,10]
            Utils.setDropdownMenu(options: options, originView: self.view, topAnchorView: personView, height: 300){ selectedOption in
                self.personLabel.text = selectedOption.description
                self.numberofPersons = selectedOption.description
                self.isPersonSelected = true
            }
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
        initHotelTableViewDatasources()
    }
    
    private func showAddHotelPopupView(services: [Services]){
        let vc = Storyboards.POPUP.instantiateViewController(identifier: Identifiers.Popups.ADD_HOTEL_POPUP) as! AddHotelPopup
        vc.didSetDelegates(self)
        self.present(vc, animated: true)
    }
    
    private func directTowardsTransportScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(identifier: Identifiers.Screens.TRANSPORT_SCREEN) as! TransportVC
        vc.didSetSelectedService(for: services)
        vc.didSetNumberOfPerson(persons: numberofPersons, with: prices)
        vc.didSetServices(visa: self.visaData, ticket: self.ticketData, MakkahHotel: self.makkahHotelData, MadinaHotel: self.madinaHotelData, OtherHotel: nil, transport: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directTowardBasicDetailsScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.BASIC_DETAILS_SCREEN) as! BasicDetailsVC
        vc.didSetNumberOfPerson(persons: numberofPersons, with: prices)
        vc.didSetSelectedService(for: services)
        vc.didSetServices(visa: self.visaData, ticket: self.ticketData, MakkahHotel: self.makkahHotelData, MadinaHotel: self.madinaHotelData, OtherHotel: nil, transport: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

//MARK: - TableView Delegates And Datasources
extension MadinaHotelVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == chargesTableView {
            return totalExpenses.count
        } else {
            return hotelsArray.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == chargesTableView {
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.CHARGES_CELL, for: indexPath) as! ChargesCell
            cell.didSetData(for: totalExpenses[indexPath.row])
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.HOTEL_CELL, for: indexPath) as! HotelCell
            cell.didSetDelegates(self, with: indexPath)
            cell.didSetDatasource(for: self.hotelsArray[indexPath.row])
            if indexPath == selectedIndex {
                cell.selectButtonOutlet.backgroundColor = ColorConstants.BLUE_BACKGROUND
                cell.selectButtonOutlet.setTitleColor(.white, for: .normal)
                cell.selectButtonOutlet.layer.borderColor = ColorConstants.SEARCH_BAR_YELLOW_COLOR.cgColor
                cell.selectButtonOutlet.layer.borderWidth = 1
            } else {
                cell.selectButtonOutlet.backgroundColor = ColorConstants.SEARCH_BAR_YELLOW_COLOR
                cell.selectButtonOutlet.setTitleColor(.black, for: .normal)
            }
            if let selectedRoom = selectedRoomType[indexPath]{
                cell.selectRoomLabel.text = selectedRoom
            } else {
                cell.selectRoomLabel.text = StringConstants.SELECT_ROOM
            }
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == hotelTableView {
            return 185
        } else {
            return UITableView.automaticDimension
        }
    }
}

//MARK: - API Manager
extension MadinaHotelVC {
    private func networkCallForGetHotels(data: GetHotelsParams){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getHotels(data: data){(result: Result<CustomHotels, ApiError>) in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        self.hotelsArray = data
                        self.updateTotalCharges()
                    }
                } else {
                    print(response.message ?? "")
                    self.sessionOut()
                }
            case .failure(let failure):
                let error = failure.message
                self.showToast(message: error, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
}

//MARK: - Hotel Cell Delegates
extension MadinaHotelVC: HotelCellDelegates {
    func didSelectRoom(for indexpath: IndexPath){
        self.hotelID = hotelsArray[indexpath.row].id
        if let rooms = self.hotelsArray[indexpath.row].rooms {
            let vc = Storyboards.POPUP.instantiateViewController(withIdentifier: Identifiers.Popups.AVAILABLE_ROOMS_POPUP) as! AvailableRoomsPopup
            vc.didSetDatasources(for: rooms, with: indexpath)
            vc.didSetDelegates(for: self)
            self.present(vc, animated: true)
        }
    }
    func didSelectedHotel(for indexPath: IndexPath){
        guard let selectedIndex = selectedIndex, selectedIndex == indexPath, isRoomSelected else {
            self.showToast(message: ErrorStrings.ROOM_NOT_SELECTED, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            return
        }
    }
}

//MARK: - Selected Services Delegates
extension MadinaHotelVC: SelectedServicesDelegates {
    func didSetServices(visa: VisaServiceData?, ticket: TicketServiceData?, MakkahHotel: HotelServiceData?, MadinaHotel: HotelServiceData?, OtherHotel: HotelServiceData?, transport: TransportServiceData?){
        self.visaData = visa
        self.ticketData = ticket
        self.makkahHotelData = MakkahHotel
    }
    
    func didSetNumberOfPerson(persons: String?, with prices: [CustomPrices]){
        self.numberofPersons = persons
        self.prices = prices
    }
    
    func didSetSelectedService(for services: [Services]){
        self.selectedServices = services
    }
}

//MARK: - Add Hotel Popup Delegates
extension MadinaHotelVC : AddHotelPopupDelegates {
    func skipButtonPressed(){
        skipButtonAction(selectedServices: selectedServices)
    }
    
    func addButtonPressed(){
        directTowardsAddAnotherHotelScreen(services: selectedServices)
    }
    
    private func directTowardsAddAnotherHotelScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.ADD_ANOTHER_HOTEL_SCREEN) as! AddAnotherHotelVC
        vc.didSetSelectedService(for: services)
        vc.didSetNumberOfPerson(persons: numberofPersons, with: prices)
        vc.didSetServices(visa: self.visaData, ticket: self.ticketData, MakkahHotel: self.makkahHotelData, MadinaHotel: self.madinaHotelData, OtherHotel: nil, transport: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func skipButtonAction(selectedServices: [Services]){
        /// Check which services are selected
        var containsVisa = false
        var containsHotel = false
        var containsTransport = false
        var containsTicket = false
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
            directTowardsTransportScreen(services: selectedServices)
            return
        }
        /// Handle combinations of selected services
        if containsVisa {
            if containsHotel {
                if containsTransport {
                    if containsTicket {
                        //TODO: Visa, Hotel, Transport, and Ticket selected
                        directTowardsTransportScreen(services: selectedServices)
                        return
                    } else {
                        //TODO: Visa, Hotel, and Transport selected
                        directTowardsTransportScreen(services: selectedServices)
                        return
                    }
                } else if containsTicket {
                    //TODO: Visa, Hotel, and Ticket selected
                    directTowardBasicDetailsScreen(services: selectedServices)
                    return
                } else {
                    //TODO: Visa and Hotel selected
                    directTowardBasicDetailsScreen(services: selectedServices)
                    return
                }
            }
        } else if containsHotel {
            if containsTransport {
                if containsTicket {
                    //TODO: Hotel, Transport, and Ticket selected
                    directTowardsTransportScreen(services: selectedServices)
                    return
                } else {
                    //TODO: Hotel and Transport selected
                    directTowardsTransportScreen(services: selectedServices)
                    return
                }
            } else if containsTicket {
                //TODO: Hotel and Ticket selected
                directTowardBasicDetailsScreen(services: selectedServices)
                return
            } else {
                //TODO: Hotel only selected
                directTowardBasicDetailsScreen(services: selectedServices)
                return
            }
        }
    }
}

//MARK: - DatePickerPopupDelegate
extension MadinaHotelVC : DatePickerPopupDelegate {
    func didSetSelectedDate(with date: String?, for type: DatePicker?){
        switch type {
        case .checkin:
            checkinDate = date
            checkInDateLabel.text = date ?? "Select Check in Date"
            isCheckinDateSelected = true
        case .checkout:
            checkoutDate = date
            checkOutDateLabel.text = date ?? "Select Check out Date"
            isCheckoutDateSelected = true
        case .none:
            print("Do Nothing")
        }
    }
}

//MARK: - AvailableRoomsPopupDelegates
extension MadinaHotelVC: AvailableRoomsPopupDelegates {
    func didSelectRoom(_ room: Room, selection: Bool, with indexPath: IndexPath?){
        guard let indexPath = indexPath else { return }
        removePreviouslySelectedRoom(at: indexPath)
        let checkinDate = self.checkinDate ?? ""
        let checkoutDate = self.checkoutDate ?? ""
        let days = Utils.calculateDaysBetween(checkinDate: checkinDate, checkoutDate: checkoutDate) ?? 0
        let persons = self.numberofPersons?.toInt() ?? 0
        let suitPrice = room.suitePrice ?? 0
        let suitName = room.suiteName ?? ""
        let suiteID = room.suiteID ?? 0
        let totalHotelCharges = days * persons * suitPrice
        let customPrice = CustomPrices(serviceType: .HOTEL, service: "Madina Hotel", person: persons, servicePrice: suitPrice, days: days, suitName: suitName, totalCharges: totalHotelCharges, suitId: suiteID)
        self.madinaHotelData = HotelServiceData(dateFrom: self.checkinDate, dateTo: self.checkoutDate, suidID: suiteID, hotelID: hotelID, hotelCost: totalHotelCharges)
        prices.append(customPrice)
        selectedIndex = indexPath
        selectedRoomType[indexPath] = suitName
        selectedSuitID[indexPath] = suiteID
        isRoomSelected = selection
        if let cell = hotelTableView.cellForRow(at: indexPath) as? HotelCell {
            cell.selectRoomLabel.text = room.suiteName ?? ""
            cell.selectButtonOutlet.backgroundColor = ColorConstants.BLUE_BACKGROUND
            cell.selectButtonOutlet.setTitleColor(.white, for: .normal)
            cell.selectButtonOutlet.layer.borderColor = ColorConstants.SEARCH_BAR_YELLOW_COLOR.cgColor
            cell.selectButtonOutlet.layer.borderWidth = 1
        }
        /// update Total Charges
        updateTotalCharges()
    }
    
    private func removePreviouslySelectedRoom(at indexPath: IndexPath?){
        if let previousIndex = selectedIndex, previousIndex != indexPath {
            selectedSuitID[previousIndex] = nil
            selectedRoomType[previousIndex] = nil
            if let previousCell = hotelTableView.cellForRow(at: previousIndex) as? HotelCell {
                previousCell.selectRoomLabel.text = StringConstants.SELECT_ROOM
                previousCell.selectButtonOutlet.backgroundColor = ColorConstants.SEARCH_BAR_YELLOW_COLOR
                previousCell.selectButtonOutlet.setTitleColor(.black, for: .normal)
            }
            if let indexToRemove = prices.firstIndex(where: {$0.serviceType == .HOTEL }){
                prices.remove(at: indexToRemove)
            }
        } else {
            if let suitIDToRemove = selectedSuitID[indexPath ?? IndexPath()]{
                let subIndexesToRemove = prices.indices.filter { prices[$0].suitId == suitIDToRemove }
                for subIndexToRemove in subIndexesToRemove {
                    prices.remove(at: subIndexToRemove)
                }
            }
        }
    }
}
