//
//  VisaViewController.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 29/03/2024.
//

import UIKit

class VisaViewController: UIViewController {

    //MARK: - Variables
    private var numberofPersons : String?
    private var isPersonSelected : Bool = false
    private var isFromCountrySelected : Bool = false
    private var isToCountrySelected : Bool = false
    private var selectedServices = [Services]()
    private var fromCountryArray = [String]()
    private var toCountryArray = [String]()
    private var visaCharges : Int?
    private var visaServiceID: Int?
    private var visaFromID: Int?
    private var visaToID: Int?
    private var prices = [CustomPrices]()
    private var visaData : VisaServiceData?
    
    //MARK: - IBOutlets
    @IBOutlet weak var numberOfPersonsView: UIView!{
        didSet{
            numberOfPersonsView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(numberOfPersonsViewTapped(_:)))
            numberOfPersonsView.addGestureRecognizer(tapGesture)
            numberOfPersonsView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var visaFromCountryView: UIView!{
        didSet{
            visaFromCountryView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(visaFromCountryViewTapped(_:)))
            visaFromCountryView.addGestureRecognizer(tapGesture)
            visaFromCountryView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var visaToCountryView: UIView!{
        didSet{
            visaToCountryView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(visaToCountryViewTapped(_:)))
            visaToCountryView.addGestureRecognizer(tapGesture)
            visaToCountryView.isUserInteractionEnabled = true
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
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var totalChargesLabel: UILabel!
    @IBOutlet weak var numberOfPersonsLabel: UILabel!
    @IBOutlet weak var visaFromCountryLabel: UILabel!
    @IBOutlet weak var visaToCountryLabel: UILabel!
    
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
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - IBActions
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func nextButtonPressed(_ sender: Any){
        if !isToCountrySelected || !isFromCountrySelected || !isFromCountrySelected {
            self.showToast(message: ErrorStrings.TOAST_EMPTY_FIELD, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            //TODO: Go to next screen
            navigateToNextScreen(selectedServices: selectedServices)
        }
    }
    
    //MARK: - Objecitve Functions
    @objc private func numberOfPersonsViewTapped(_ sender: UITapGestureRecognizer){
        let options = [1,2,3,4,5,6,7,8,9,10]
        Utils.setDropdownMenu(options: options, originView: self.view, topAnchorView: numberOfPersonsView, height: 300){ selectedOption in
            self.numberOfPersonsLabel.text = selectedOption.description
            self.numberofPersons = selectedOption.description
            self.isPersonSelected = true
            let persons : Int = selectedOption.description.toInt() ?? 0
            let visaPrice = self.visaCharges ?? 0
            let totalCharges = visaPrice * persons
            self.totalChargesLabel.text = totalCharges.toString().formatPrice()
            self.prices.removeAll()
            let price = CustomPrices(serviceType: .VISA, service: "VISA", person: persons, servicePrice: visaPrice, days: nil, suitName: nil, totalCharges: totalCharges, suitId: nil)
            self.prices.append(price)
        }
    }
    
    @objc private func visaFromCountryViewTapped(_ sender: UITapGestureRecognizer){
        Utils.setDropdownMenu(options: fromCountryArray, originView: self.view, topAnchorView: visaFromCountryView, height: 70){ selectedOption in
            self.visaFromCountryLabel.text = selectedOption.description
            self.isFromCountrySelected = true
        }
    }
    
    @objc private func visaToCountryViewTapped(_ sender: UITapGestureRecognizer){
        Utils.setDropdownMenu(options: toCountryArray, originView: self.view, topAnchorView: visaToCountryView, height: 70){ selectedOption in
            self.visaToCountryLabel.text = selectedOption.description
            self.isToCountrySelected = true
            let toCountry = self.visaToID
            let persons = self.numberofPersons?.toInt() ?? 0
            let charges = self.visaCharges ?? 0
            let visaCost = persons * charges
            let fromCountry = self.visaFromID
            let visaServiceID = self.visaServiceID
            self.visaData = VisaServiceData(visaCost: visaCost, visaServiceID: visaServiceID, visaFromCountry: fromCountry, visaToCountry: toCountry)
        }
    }
    
    @objc private func summeryViewTapped(_ sender: UITapGestureRecognizer){
        let storyboard = Storyboards.POPUP
        let vc = storyboard.instantiateViewController(withIdentifier: Identifiers.Popups.PAYMENT_SUMMERY) as! PaymentSummeryPopup
        vc.didSetServicePrice(for: self.prices)
        self.present(vc, animated: true)
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        isPersonSelected = false
        isToCountrySelected = false
        isFromCountrySelected = false
        /// Get VisaDetails
        networkCallForGetVisaDetails()
    }
    
    private func directTowardsMakkahHotelScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.MAKKAH_HOTEL_SCREEN) as! MakkahHotelVC
        vc.didSetSelectedService(for: services)
        vc.didSetNumberOfPerson(persons: self.numberofPersons, with: prices)
        vc.didSetServices(visa: self.visaData, ticket: nil, MakkahHotel: nil, MadinaHotel: nil, OtherHotel: nil, transport: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directTowardsTicketScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.TICKET_SCREEN) as! TicketViewController
        vc.didSetSelectedService(for: services)
        vc.didSetNumberOfPerson(persons: self.numberofPersons, with: prices)
        vc.didSetServices(visa: self.visaData, ticket: nil, MakkahHotel: nil, MadinaHotel: nil, OtherHotel: nil, transport: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directTowardsTransportScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(identifier: Identifiers.Screens.TRANSPORT_SCREEN) as! TransportVC
        vc.didSetSelectedService(for: services)
        vc.didSetNumberOfPerson(persons: numberofPersons, with: prices)
        vc.didSetServices(visa: self.visaData, ticket: nil, MakkahHotel: nil, MadinaHotel: nil, OtherHotel: nil, transport: nil)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directTowardBasicDetailsScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.BASIC_DETAILS_SCREEN) as! BasicDetailsVC
        vc.didSetNumberOfPerson(persons: numberofPersons, with: prices)
        vc.didSetSelectedService(for: services)
        vc.didSetServices(visa: self.visaData, ticket: nil, MakkahHotel: nil, MadinaHotel: nil, OtherHotel: nil, transport: nil)
        self.navigationController?.pushViewController(vc, animated: true)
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
            directTowardsTicketScreen(services: selectedServices)
            return
        }
        /// Handle combinations of selected services
        if containsVisa {
            if containsHotel {
                if containsTransport {
                    if containsTicket {
                        //TODO: Visa, Hotel, Transport, and Ticket selected
                        directTowardsTicketScreen(services: selectedServices)
                        return
                    } else {
                        //TODO: Visa, Hotel, and Transport selected
                        directTowardsMakkahHotelScreen(services: selectedServices)
                        return
                    }
                } else if containsTicket {
                    //TODO: Visa, Hotel, and Ticket selected
                    directTowardsTicketScreen(services: selectedServices)
                    return
                } else {
                    //TODO: Visa and Hotel selected
                    directTowardsMakkahHotelScreen(services: selectedServices)
                    return
                }
            } else if containsTransport {
                if containsTicket {
                    //TODO: Visa, Transport, and Ticket selected
                    directTowardsTicketScreen(services: selectedServices)
                    return
                } else {
                    //TODO: Visa and Transport selected
                    directTowardsTransportScreen(services: selectedServices)
                    return
                }
            } else if containsTicket {
                //TODO: Visa and Ticket selected
                directTowardsTicketScreen(services: selectedServices)
                return
            } else {
                //TODO: Visa only selected
                directTowardBasicDetailsScreen(services: selectedServices)
                return
            }
        }
    }
}

//MARK: - API Manager
extension VisaViewController {
    private func networkCallForGetVisaDetails(){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getVisaDetails { [self](result : Result<VisaDetails, ApiError>) in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        let fromCountry = data.fromCountryName ?? ""
                        let toCountry = data.toCountryName ?? ""
                        self.visaFromID = data.fromCountryID ?? 0
                        self.visaToID = data.toCountryID ?? 0
                        self.visaServiceID = data.visaServiceID ?? 0
                        self.visaCharges = data.visaPrice ?? 0
                        self.fromCountryArray.removeAll()
                        self.toCountryArray.removeAll()
                        self.fromCountryArray.append(fromCountry)
                        self.toCountryArray.append(toCountry)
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
}

//MARK: - Selected Services Delegates
extension VisaViewController:SelectedServicesDelegates {
    func didSetServices(visa: VisaServiceData?, ticket: TicketServiceData?, MakkahHotel: HotelServiceData?, MadinaHotel: HotelServiceData?, OtherHotel: HotelServiceData?, transport: TransportServiceData?){
        /// Do Nothing Here 
    }
    
    func didSetNumberOfPerson(persons: String?, with prices: [CustomPrices]){
        /// Do nothing here
    }
    
    func didSetSelectedService(for services: [Services]){
        self.selectedServices = services
    }
}

