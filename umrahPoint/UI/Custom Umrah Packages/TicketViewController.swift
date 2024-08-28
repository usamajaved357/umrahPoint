//
//  TicketViewController.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 31/03/2024.
//

import UIKit

class TicketViewController: UIViewController {
    
    //MARK: - Variables
    private var numberofPersons : String?
    private var isPersonSelected: Bool = false
    private var isFromAirportSelected: Bool = false
    private var fromAirportID : Int?
    private var toAirportID: Int?
    private var selectedDate: String?
    private var isToAirportSelected: Bool = false
    private var isDateSelected: Bool = false
    private var selectedServices = [Services]()
    private var prices = [CustomPrices]()
    private var airportArray = [AirPortList]()
    private var availableDatesArray = [AvailabaleDatesList]()
    private var ticketsArray = [TicketList]()
    private var totalExpenses = [Charges]()
    private var selectedIndex : IndexPath?
    private var ticketData : TicketServiceData?
    private var visaData : VisaServiceData?
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var personsLabel: UILabel!
    @IBOutlet weak var flyingFromLabel: UILabel!
    @IBOutlet weak var flyingToLabel: UILabel!
    @IBOutlet weak var selectedDateLabel: UILabel!
    @IBOutlet weak var ticketTableViewContainer: UIView!
    @IBOutlet weak var ticketTableView: UITableView!
    @IBOutlet weak var ticketTableViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var chargesTableViewContainer: UIView!
    @IBOutlet weak var chargesTableView: UITableView!
    @IBOutlet weak var chargesTableViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var totalChargesLabel: UILabel!
    @IBOutlet weak var emptyListImageView: UIImageView!
    @IBOutlet weak var searchFilterLabel: UILabel!
    @IBOutlet weak var searchFilterTopAnchor: NSLayoutConstraint!
    @IBOutlet weak var amountView: UIView!
    @IBOutlet weak var personView: UIView!{
        didSet{
            personView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(personViewTapped(_:)))
            personView.addGestureRecognizer(tapGesture)
            personView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var flyingFromView: UIView!{
        didSet{
            flyingFromView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(flyingFromViewTapped(_:)))
            flyingFromView.addGestureRecognizer(tapGesture)
            flyingFromView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var flyingToView: UIView!{
        didSet{
            flyingToView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(flyingToViewTapped(_:)))
            flyingToView.addGestureRecognizer(tapGesture)
            flyingToView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var flyingDateView: UIView!{
        didSet{
            flyingDateView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(flyingDateViewTapped(_:)))
            flyingDateView.addGestureRecognizer(tapGesture)
            flyingDateView.isUserInteractionEnabled = true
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
    @IBOutlet weak var summeryView: UIView!{
        didSet{
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(summeryViewTapped(_:)))
            summeryView.addGestureRecognizer(tapGesture)
            summeryView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var nextButtonOutlet: UIButton!{
        didSet{
            nextButtonOutlet.layer.cornerRadius = 10
            nextButtonOutlet.layer.masksToBounds = true
        }
    }
    
    //MARK: - View Life Span
    override func viewDidLoad() {
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.navigationBar.isHidden = true
        if numberofPersons == nil || numberofPersons == "" {
            self.personsLabel.text = StringConstants.SELECT_PERSONS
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
        //TODO: Next screen
        navigateToNextScreen(selectedServices: selectedServices)
    }
    
    //MARK: - Objective Functions
    @objc private func personViewTapped(_ sender: UITapGestureRecognizer){
        initNumberOfPersons()
    }
    
    @objc private func flyingFromViewTapped(_ sender: UITapGestureRecognizer){
        let options = self.airportArray
        Utils.setDropdownMenu(options: options, originView: self.view, topAnchorView: flyingFromView, height: 300){ selectedOption in
            self.flyingFromLabel.text = selectedOption.airPortName ?? ""
            self.fromAirportID = selectedOption.airPortID ?? 0
            self.isFromAirportSelected = true
        }
    }
    
    @objc private func flyingToViewTapped(_ sender: UITapGestureRecognizer){
        let options = self.airportArray
        Utils.setDropdownMenu(options: options, originView: self.view, topAnchorView: flyingToView, height: 300){ selectedOption in
            self.flyingToLabel.text = selectedOption.airPortName ?? ""
            self.toAirportID = selectedOption.airPortID ?? 0
            self.isToAirportSelected = true
        }
    }
    
    @objc private func flyingDateViewTapped(_ sender: UITapGestureRecognizer){
        let options = self.availableDatesArray
        Utils.setDropdownMenu(options: options, originView: self.view, topAnchorView: flyingToView, height: 300){ selectedOption in
            self.selectedDateLabel.text = selectedOption.displayText()
            self.selectedDate = selectedOption.dateRangeValue ?? ""
            self.isDateSelected = true
        }
    }
    
    @objc private func summeryViewTapped(_ sender: UITapGestureRecognizer){
        let storyboard = Storyboards.POPUP
        let vc = storyboard.instantiateViewController(withIdentifier: Identifiers.Popups.PAYMENT_SUMMERY) as! PaymentSummeryPopup
        vc.didSetServicePrice(for: prices)
        self.present(vc, animated: true)
    }
    
    @objc private func searchViewTapped(_ sender: UITapGestureRecognizer){
        if !isPersonSelected || !isFromAirportSelected || !isToAirportSelected || !isDateSelected {
            self.showToast(message: ErrorStrings.TOAST_EMPTY_FIELD, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            //TODO: NetworkCall Ticket List
            let persons = self.numberofPersons?.toInt() ?? 0
            let fromAirportID = self.fromAirportID ?? 0
            let toAirportID = self.toAirportID ?? 0
            let selectedDate = self.selectedDate ?? ""
            let data = TicketParams(fromAirportID: fromAirportID, toAirportID: toAirportID, ticketDate: selectedDate, noOfTickets: persons)
            networkCallGetTicketsList(for: data)
        }
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        setupViews()
        networkCallGetTicketDatesAndAirport()
    }
    
    private func initTableViewDelegatesAndNib(){
        defer {
            UIView.animate(withDuration: 0, animations: {
                self.ticketTableViewContainer.layoutIfNeeded()
                self.ticketTableViewContainer.layoutSubviews()
                self.ticketTableView.layoutIfNeeded()
                self.ticketTableView.layoutSubviews()
                self.chargesTableViewContainer.layoutIfNeeded()
                self.chargesTableViewContainer.layoutSubviews()
                self.chargesTableView.layoutIfNeeded()
                self.chargesTableView.layoutSubviews()
                self.view.layoutSubviews()
                self.view.layoutIfNeeded()
                self.ticketTableView.reloadData()
                self.chargesTableView.reloadData()
            }){(complete) in
                self.ticketTableViewHeightAnchor.constant = self.ticketTableView.contentSize.height
                self.chargesTableViewHeightAnchor.constant = self.chargesTableView.contentSize.height
            }
        }
        let ticketNib = UINib(nibName: CellNames.TICKET_CELL, bundle: nil)
        ticketTableView.register(ticketNib, forCellReuseIdentifier: Identifiers.Cells.TICKET_CELL)
        let chargesNib = UINib(nibName: CellNames.CHARGES_CELL, bundle: nil)
        chargesTableView.register(chargesNib, forCellReuseIdentifier: Identifiers.Cells.CHARGES_CELL)
        ticketTableView.delegate = self
        ticketTableView.dataSource = self
        chargesTableView.delegate = self
        chargesTableView.dataSource = self
        ticketTableViewHeightAnchor.constant = 100000
        chargesTableViewHeightAnchor.constant = 100000
        emptyListImageView.isHidden = true
        searchFilterLabel.isHidden = true
        searchFilterLabel.text = ""
        searchFilterTopAnchor.constant = 0
        ticketTableView.isHidden = false
        amountView.isHidden = false
        chargesTableViewContainer.isHidden = false
        summeryView.isHidden = false
        nextButtonOutlet.isHidden = false
    }
    
    private func setupViews(){
        ticketTableView.isHidden = true
        chargesTableViewContainer.isHidden = true
        summeryView.isHidden = true
        amountView.isHidden = true
        nextButtonOutlet.isHidden = true
        /// Show Empty List
        emptyListImageView.isHidden = false
        searchFilterLabel.isHidden = false
        searchFilterLabel.text = StringConstants.SEARCH_FILTER_TEXT
        searchFilterTopAnchor.constant = 10
    }
    
    private func directTowardsMakkahHotelScreen(services: [Services]){
        let storyboard = Storyboards.MAIN
        let vc = storyboard.instantiateViewController(withIdentifier: Identifiers.Screens.MAKKAH_HOTEL_SCREEN) as! MakkahHotelVC
        vc.didSetSelectedService(for: services)
        vc.didSetNumberOfPerson(persons: numberofPersons, with: prices)
        vc.didSetServices(visa: self.visaData, ticket: self.ticketData, MakkahHotel: nil, MadinaHotel: nil, OtherHotel: nil, transport: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directTowardsTransportScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(identifier: Identifiers.Screens.TRANSPORT_SCREEN) as! TransportVC
        vc.didSetSelectedService(for: services)
        vc.didSetNumberOfPerson(persons: numberofPersons, with: prices)
        vc.didSetServices(visa: self.visaData, ticket: self.ticketData, MakkahHotel: nil, MadinaHotel: nil, OtherHotel: nil, transport: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directTowardBasicDetailsScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.BASIC_DETAILS_SCREEN) as! BasicDetailsVC
        vc.didSetNumberOfPerson(persons: numberofPersons, with: prices)
        vc.didSetSelectedService(for: services)
        vc.didSetServices(visa: self.visaData, ticket: self.ticketData, MakkahHotel: nil, MadinaHotel: nil, OtherHotel: nil, transport: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func initNumberOfPersons(){
        if numberofPersons != nil && numberofPersons != "" {
            self.personsLabel.text = numberofPersons
            self.isPersonSelected = true
        } else {
            let options = [1,2,3,4,5,6,7,8,9,10]
            Utils.setDropdownMenu(options: options, originView: self.view, topAnchorView: personView, height: 300){ selectedOption in
                self.personsLabel.text = selectedOption.description
                self.numberofPersons = selectedOption.description
                self.isPersonSelected = true
            }
        }
    }
    
    private func updateTotalCharges(){
        totalChargesLabel.text = "0".formatPrice()
        totalExpenses.removeAll()
        for price in prices {
            if let charges = price.totalCharges, let service = price.service {
                let expense = Charges(service: service, charges: charges)
                totalExpenses.append(expense)
            }
        }
        let totalCharges = totalExpenses.reduce(0){$0 + ($1.charges ?? 0)}
        totalChargesLabel.text = totalCharges.toString().formatPrice()
        initTableViewDelegatesAndNib()
    }
    
    private func navigateToNextScreen(selectedServices: [Services]){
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
            directTowardsMakkahHotelScreen(services: selectedServices)
            return
        }
        /// Handle combinations of selected services
        if containsVisa {
            if containsHotel {
                if containsTransport {
                    if containsTicket {
                        //TODO: Visa, Hotel, Transport, and Ticket selected
                        directTowardsMakkahHotelScreen(services: selectedServices)
                        return
                    }
                } else if containsTicket {
                    //TODO: Visa, Hotel, and Ticket selected
                    directTowardsMakkahHotelScreen(services: selectedServices)
                    return
                }
            } else if containsTransport {
                if containsTicket {
                    //TODO: Visa, Transport, and Ticket selected
                    directTowardsTransportScreen(services: selectedServices)
                    return
                }
            } else if containsTicket {
                //TODO: Visa and Ticket selected
                directTowardBasicDetailsScreen(services: selectedServices)
                return
            }
        } else if containsHotel {
            if containsTransport {
                if containsTicket {
                    //TODO: Hotel, Transport, and Ticket selected
                    directTowardsMakkahHotelScreen(services: selectedServices)
                    return
                }
            } else if containsTicket {
                //TODO: Hotel and Ticket selected
                directTowardsMakkahHotelScreen(services: selectedServices)
                return
            }
        } else if containsTransport {
            if containsTicket {
                //TODO: Transport and Ticket selected
                directTowardsTransportScreen(services: selectedServices)
                return
            }
        } else if containsTicket {
            //TODO: Ticket only selected
            directTowardBasicDetailsScreen(services: selectedServices)
            return
        } else {
            //TODO: No services selected
            return
        }
    }
}

//MARK: - API Manger
extension TicketViewController {
    private func networkCallGetTicketDatesAndAirport(){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getTicketDatesAndAirPort { result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        if let airports = data.airPortList {
                            self.airportArray = airports
                        }
                        if let availbleDates = data.availabaleDatesList {
                            self.availableDatesArray = availbleDates
                        }
                    }
                } else {
                    self.sessionOut()
                }
            case .failure(let failure):
                let message = self.didGetError(with: failure)
                print(message)
            }
        }
    }
    
    private func networkCallGetTicketsList(for data: TicketParams){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getTicketsList(data: data){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        if let tickets = data.ticketList {
                            if tickets.count > 0 {
                                self.ticketsArray = tickets
                                self.updateTotalCharges()
                            } else {
                                self.searchFilterLabel.text = "No Tickets Found!"
                            }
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

//MARK: - TableView Delegates And Datasources
extension TicketViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == ticketTableView {
            return ticketsArray.count
        } else {
            return totalExpenses.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if tableView == ticketTableView {
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.TICKET_CELL, for: indexPath) as! TicketCell
            cell.didSetData(data: ticketsArray[indexPath.row])
            cell.didSetDelegates(self, with: indexPath)
            if indexPath == selectedIndex {
                cell.selectButtonOutlet.backgroundColor = ColorConstants.BLUE_BACKGROUND
                cell.selectButtonOutlet.setTitleColor(.white, for: .normal)
            } else {
                cell.selectButtonOutlet.backgroundColor = ColorConstants.SEARCH_BAR_YELLOW_COLOR
                cell.selectButtonOutlet.setTitleColor(.black, for: .normal)
            }
            return cell
        } else {
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.CHARGES_CELL, for: indexPath) as! ChargesCell
            cell.didSetData(for: totalExpenses[indexPath.row])
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

//MARK: - Selected Services Delegates
extension TicketViewController: SelectedServicesDelegates {
    func didSetServices(visa: VisaServiceData?, ticket: TicketServiceData?, MakkahHotel: HotelServiceData?, MadinaHotel: HotelServiceData?, OtherHotel: HotelServiceData?, transport: TransportServiceData?){
        self.visaData = visa
    }
    
    func didSetNumberOfPerson(persons: String?, with prices: [CustomPrices]){
        self.numberofPersons = persons
        self.prices = prices
    }
    
    func didSetSelectedService(for services: [Services]){
        self.selectedServices = services
    }
}

//MARK: - TicketCellDelegates
extension TicketViewController: TicketCellDelegates {
    func didSelectTicket(at indexPath: IndexPath?){
        guard let indexPath = indexPath else { return }
        if selectedIndex == indexPath { return }
        ///Remove previously selected ticket price if any
        removePreviouslySelectedTicket(at: selectedIndex)
        let ticket = ticketsArray[indexPath.row]
        let id = ticket.ticketID ?? 0
        let persons = self.numberofPersons?.toInt() ?? 0
        let ticketPrice = ticket.ticketPrice ?? 0
        let totalCharges = persons * ticketPrice
        let ticketData = TicketServiceData(ticketID: id, ticketCost: totalCharges)
        let customPrice = CustomPrices(serviceType: .TICKET, service: "Tickets", person: persons, servicePrice: ticketPrice, days: nil, suitName: nil, totalCharges: totalCharges, suitId: nil)
        self.ticketData = ticketData
        self.prices.append(customPrice)
        selectedIndex = indexPath
        if let cell = ticketTableView.cellForRow(at: indexPath) as? TicketCell {
            cell.selectButtonOutlet.backgroundColor = ColorConstants.BLUE_BACKGROUND
            cell.selectButtonOutlet.setTitleColor(.white, for: .normal)
        }
        ///Update total charges
        updateTotalCharges()
    }
    
    private func removePreviouslySelectedTicket(at indexPath: IndexPath?){
        guard let previousIndex = indexPath else { return }
        if let previousCell = ticketTableView.cellForRow(at: previousIndex) as? TicketCell {
            previousCell.selectButtonOutlet.backgroundColor = ColorConstants.SEARCH_BAR_YELLOW_COLOR
            previousCell.selectButtonOutlet.setTitleColor(.black, for: .normal)
        }
        if let indexToRemove = prices.firstIndex(where: { $0.serviceType == .TICKET }){
            prices.remove(at: indexToRemove)
        }
    }
}

