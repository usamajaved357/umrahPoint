//
//  CustomUmrahPackagesVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 29/03/2024.
//

import UIKit

class CustomUmrahPackagesVC: UIViewController {
    
    //MARK: - Variables
    private var servicesArray = [Services]()
    private var collectionViewFlowlayout : UICollectionViewFlowLayout!
    private var selectedCombination = Set<String>()
    
    //MARK:  - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var nextButtonOutlet: UIButton!{
        didSet{
            nextButtonOutlet.layer.cornerRadius = 10
            nextButtonOutlet.layer.masksToBounds = true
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
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - IBActions
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func nextButtonPressed(_ sender: Any){
        let selectedServices = servicesArray.filter {$0.isSelected}
        if selectedServices.isEmpty {
            self.showToast(message: ErrorStrings.SERVICE_NOT_SELECTED, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            return
        }
        var selectedServicesArray = [Services]()
        for service in selectedServices {
            let name = service.serviceName
            if let serviceType = ServicesType(localizedString: name){
                switch serviceType {
                case .VISA, .HOTEL, .TICKET, .TRANSPORT:
                    selectedServicesArray.append(service)
                }
            } else {
                print("Service Type not found for \(name)")
            }
        }
        navigateToNextScreen(selectedServices: selectedServicesArray)
    }
    
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        initCollectionViewDelegatesAndNib()
        flowLayoutsCollectionView()
    }
    
    private func initCollectionViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.CUSTOM_UMRAH_PACKAGES_CELL, bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: Identifiers.Cells.CUSTOM_UMRAH_PACKAGES_CELL)
        collectionView.delegate = self
        collectionView.dataSource = self
        
        servicesArray.append(Services(serviceName: StringConstants.VISA, isSelected: false, serviceImage: StringConstants.VISA_IMAGE))
        servicesArray.append(Services(serviceName: StringConstants.TICKET, isSelected: false, serviceImage: StringConstants.TICKET_IMAGE))
        servicesArray.append(Services(serviceName: StringConstants.HOTEL, isSelected: false, serviceImage: StringConstants.HOTEL_IMAGE))
        servicesArray.append(Services(serviceName: StringConstants.TRANSPORT, isSelected: false, serviceImage: StringConstants.TRANSPORT_IMAGE))
    }
    
    private func directTowardsVisaScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.VISA_SCREEN) as! VisaViewController
        vc.didSetSelectedService(for: services)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directTowardsTicketScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.TICKET_SCREEN) as! TicketViewController
        vc.didSetSelectedService(for: services)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directTowardsMakkahHotelScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.MAKKAH_HOTEL_SCREEN) as! MakkahHotelVC
        vc.didSetSelectedService(for: services)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directTowardsTransportScreen(services: [Services]){
        let vc = Storyboards.MAIN.instantiateViewController(identifier: Identifiers.Screens.TRANSPORT_SCREEN) as! TransportVC
        vc.didSetSelectedService(for: services)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func navigateToNextScreen(selectedServices: [Services]){
        /// Check which services are selected
        var containsVisa = false
        var containsHotel = false
        var containsTransport = false
        var containsTicket = false
        for service in selectedServices {
            if service.isSelected {
                /// If selected, insert the service name into the set
                selectedCombination.insert(service.serviceName)
            } else {
                /// If deselected, remove the service name from the set
                selectedCombination.remove(service.serviceName)
            }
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
            //TODO: All Services selected
            directTowardsVisaScreen(services: selectedServices)
            return
        }
        /// Handle combinations of selected services
        if containsVisa {
            if containsHotel {
                if containsTransport {
                    if containsTicket {
                        print("")
                        //TODO: Visa, Hotel, Transport, and Ticket selected
                        directTowardsVisaScreen(services: selectedServices)
                        return
                    } else {
                        //TODO: Visa, Hotel, and Transport selected
                        directTowardsVisaScreen(services: selectedServices)
                        return
                    }
                } else if containsTicket {
                    //TODO: Visa, Hotel, and Ticket selected
                    directTowardsVisaScreen(services: selectedServices)
                    return
                } else {
                    //TODO: Visa and Hotel selected
                    directTowardsVisaScreen(services: selectedServices)
                    return
                }
            } else if containsTransport {
                if containsTicket {
                    //TODO: Visa, Transport, and Ticket selected
                    directTowardsVisaScreen(services: selectedServices)
                    return
                } else {
                    //TODO: Visa and Transport selected
                    directTowardsVisaScreen(services: selectedServices)
                    return
                }
            } else if containsTicket {
                //TODO: Visa and Ticket selected
                directTowardsVisaScreen(services: selectedServices)
                return
            } else {
                //TODO: Only Visa Selected
                directTowardsVisaScreen(services: selectedServices)
                return
            }
        } else if containsHotel {
            if containsTransport {
                if containsTicket {
                    //TODO: Hotel, Transport, and Ticket selected
                    directTowardsTicketScreen(services: selectedServices)
                    return
                } else {
                    //TODO: Hotel and Transport selected
                    directTowardsMakkahHotelScreen(services: selectedServices)
                    return
                }
            } else if containsTicket {
                //TODO: Hotel and Ticket selected
                directTowardsTicketScreen(services: selectedServices)
                return
            } else {
                //TODO: Only Hotel selected
                directTowardsMakkahHotelScreen(services: selectedServices)
                return
            }
        } else if containsTransport {
            if containsTicket {
                //TODO: Transport and Ticket selected
                directTowardsTicketScreen(services: selectedServices)
                return
            } else {
                //TODO: Transport only selected
                directTowardsTransportScreen(services: selectedServices)
                return
            }
        } else if containsTicket {
            //TODO: Only Ticket Selected
            directTowardsTicketScreen(services: selectedServices)
            return
        } else {
            //TODO: No Service Selected
            return
        }
    }
}

//MARK: - CollectionView Delegates and Datasources
extension CustomUmrahPackagesVC : UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return servicesArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.CUSTOM_UMRAH_PACKAGES_CELL, for: indexPath) as! CustomUmrahPackagesCell
        cell.setupCell(for: servicesArray[indexPath.row])
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath){
        servicesArray[indexPath.row].isSelected = !(servicesArray[indexPath.row].isSelected)
        collectionView.reloadData()
    }
    
    private func flowLayoutsCollectionView(){
        let sectionInsets = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0.0, right: 0.0)
        let itemsPerRow : CGFloat = 2.1
        let paddingSpace = sectionInsets.left * (itemsPerRow)
        let avaliableWidth = self.collectionView.frame.width - paddingSpace
        let widhtPerItem = avaliableWidth / itemsPerRow
        if collectionViewFlowlayout == nil {
            collectionViewFlowlayout = UICollectionViewFlowLayout()
            collectionViewFlowlayout.itemSize = CGSize(width: widhtPerItem, height: widhtPerItem)
            self.collectionView.showsHorizontalScrollIndicator = false
            collectionView.setCollectionViewLayout(collectionViewFlowlayout, animated: true)
        }
    }
}
