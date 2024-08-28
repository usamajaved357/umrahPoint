//
//  CustomBookingSummeryVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 15/04/2024.
//

import UIKit

class CustomBookingSummeryVC: UIViewController {
    
    //MARK: - Variables
    private var id : Int?
    private var tabsArray = [Tabs]()
    private var changeCell : ChangeTableViewCell = .PAYMENT_INFO
    private var flowLayoutsCollectionView : UICollectionViewFlowLayout!
    private var paymentInfoList = [CustomPaymentInfo]()
    private var invoiceInfoList = [InvoiceInfo]()
    private var availedServiceInvoices : AvailedServicesInvoice?
    private var visaDetailsList = [VisaDetail]()
    private var ticketDetailsList = [TicketDetail]()
    private var hotelDetailsList = [HotelDetail]()
    private var transportDetailsList = [TransportDetail]()
    private var applicationStatusList = [ApplicationStatus]()
    
    //MARK: - IBOutlets
    @IBOutlet weak var noDataView: UIView!
    @IBOutlet weak var collectionViewContainer: UIView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var bookingIdLabel: UILabel!
    @IBOutlet weak var tabsCollectionView: UICollectionView!
    @IBOutlet weak var tableViewContainerTopAnchor: NSLayoutConstraint!
    @IBOutlet weak var tableViewContainer: UIView!
    @IBOutlet weak var tableView: UITableView!

    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = true
        initViewWillAppear()
    }
    
    override func viewWillDisappear(_ animated: Bool){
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
    
    //MARK: - Objective Functioons
    @objc private func viewDetailedInvoiceButtonPressed(){
        directToDetailedInvoiceScreen()
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        initTabsCollectionViewDelegates()
        initTableViewDelegatesAndNib()
        selectFirstIndex()
    }
    
    private func initViewWillAppear(){
        let bookingID = self.id ?? 0
        networkCallCustomBookingDetails(id: bookingID)
    }
    
    private func initTabsCollectionViewDelegates(){
        let nib = UINib(nibName: CellNames.TABS_CELL, bundle: nil)
        tabsCollectionView.register(nib, forCellWithReuseIdentifier: Identifiers.Cells.TABS_CELL)
        tabsCollectionView.delegate = self
        tabsCollectionView.dataSource = self
        tabsArray.append(Tabs(isSelected: false, title: StringConstants.PAYMENT_INFO))
        tabsArray.append(Tabs(isSelected: false, title: StringConstants.VIEW_APPLICATION))
        tabsArray.append(Tabs(isSelected: false, title: StringConstants.INOVICES))
        tabsArray.append(Tabs(isSelected: false, title: StringConstants.APPLICATION_STATUS))
        tabsArray.append(Tabs(isSelected: false, title: StringConstants.DOCUMENTS))
        tabsArray.append(Tabs(isSelected: false, title: StringConstants.QUERIES))
        tabsCollectionView.allowsMultipleSelection = true
        tabsCollectionViewFlowLayouts()
    }
    
    private func initTableViewDelegatesAndNib(){
        let bookingDetailsNib = UINib(nibName: CellNames.CUSTOM_BOOKING_DETAILS_CELL, bundle: nil)
        let applictionStatusCellNib = UINib(nibName: CellNames.APPLICATION_STATUS_CELL, bundle: nil)
        let visaCellNib = UINib(nibName: CellNames.VISA_BOOKING_CELL, bundle: nil)
        let ticketCellNib = UINib(nibName: CellNames.TICKET_BOOKING_CELL, bundle: nil)
        let hotelCellNib = UINib(nibName: CellNames.HOTEL_BOOKING_CELL, bundle: nil)
        let transportCellNib = UINib(nibName: CellNames.TRANSPORT_BOOKING_CELL, bundle: nil)
        let invoiceCellNib = UINib(nibName: CellNames.CUSTOM_BOOKING_INVOICE_CELL, bundle: nil)
        tableView.register(visaCellNib, forCellReuseIdentifier: Identifiers.Cells.VISA_BOOKING_CELL)
        tableView.register(invoiceCellNib, forCellReuseIdentifier: Identifiers.Cells.CUSTOM_BOOKING_INVOICE_CELL)
        tableView.register(transportCellNib, forCellReuseIdentifier: Identifiers.Cells.TRANSPORT_BOOKING_CELL)
        tableView.register(ticketCellNib, forCellReuseIdentifier: Identifiers.Cells.TICKET_BOOKING_CELL)
        tableView.register(hotelCellNib, forCellReuseIdentifier: Identifiers.Cells.HOTEL_BOOKING_CELL)
        tableView.register(bookingDetailsNib, forCellReuseIdentifier: Identifiers.Cells.CUSTOM_BOOKING_DETAILS_CELL)
        tableView.register(applictionStatusCellNib, forCellReuseIdentifier: Identifiers.Cells.APPLICATION_STATUS_CELL)
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    private func selectFirstIndex(){
        let firstIndexPath = IndexPath(item: 0, section: 0)
        tabsCollectionView.selectItem(at: firstIndexPath, animated: false, scrollPosition: [])
        collectionView(tabsCollectionView, didSelectItemAt: firstIndexPath)
    }
    
    private func tableViewHeightForBookingDetails(){
        tableViewContainerTopAnchor.constant = 50
        tableView.reloadData()
    }
    
    private func tableViewHeightForAll(){
        tableViewContainerTopAnchor.constant = 20
        tableView.reloadData()
    }
    
    private func showNoDataView(){
        tableView.isHidden = true
        noDataView.isHidden = false
    }
    private func hideNoDataView(){
        tableView.isHidden = false
        noDataView.isHidden = true
    }
    
    private func directToDetailedInvoiceScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.CUSTOM_DETAILED_INVOICE_SCREEN) as! CustomDetailedInvoiceVC
        vc.didSetInvoiceDetails(invoice: invoiceInfoList.first, availedServices: availedServiceInvoices)
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

//MARK: - Collection View Delegates and Datasources
extension CustomBookingSummeryVC: UICollectionViewDelegate, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return tabsArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let tabs = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.TABS_CELL, for: indexPath) as! TabsCollectionVeiwCell
        tabs.setupUI(for: tabsArray[indexPath.row])
        return tabs
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath){
        ///Update selected index
        tabsArray[indexPath.row].isSelected = true
        switch indexPath.row {
        case 0:
            changeCell = .PAYMENT_INFO
            hideNoDataView()
            tableViewHeightForBookingDetails()
        case 1:
            changeCell = .VIEW_APPLICATION
            hideNoDataView()
            tableViewHeightForAll()
        case 2:
            changeCell = .INVOICES
            hideNoDataView()
            tableViewHeightForAll()
        case 3:
            changeCell = .APPLICATION_STATUS
            hideNoDataView()
            tableViewHeightForAll()
        case 4:
            changeCell = .DOCUMENTS
            showNoDataView()
            tableViewHeightForAll()
        case 5:
            changeCell = .QUERIES
            showNoDataView()
            tableViewHeightForAll()
        default:
            changeCell = .PAYMENT_INFO
            tableViewHeightForAll()
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, shouldSelectItemAt indexPath: IndexPath) -> Bool {
        collectionView.indexPathsForSelectedItems?.filter({$0.section == indexPath.section }).forEach({collectionView.deselectItem(at: $0, animated: false)})
        return true
    }
    
    private func tabsCollectionViewFlowLayouts(){
        let minimumInteritemSpacing: CGFloat = 10.0
        let sectionInsets = UIEdgeInsets(top: 0.0, left: 5.0, bottom: 0.0, right: 5.0)
        let itemsPerRow : CGFloat = 3.0
        let totalSpacingWidth = minimumInteritemSpacing * (itemsPerRow - 1)
        let width = (tabsCollectionView.bounds.width - sectionInsets.left - sectionInsets.right - totalSpacingWidth) / itemsPerRow
        if flowLayoutsCollectionView == nil {
            flowLayoutsCollectionView = UICollectionViewFlowLayout()
            flowLayoutsCollectionView.itemSize = CGSize(width: width, height: 40.0)
            flowLayoutsCollectionView.scrollDirection = .horizontal
            tabsCollectionView.setCollectionViewLayout(flowLayoutsCollectionView, animated: true)
        }
    }
}

//MARK: - TableView Delegates and Datasources
extension CustomBookingSummeryVC: UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        switch changeCell {
        case .PAYMENT_INFO:
            return 1
        case .VIEW_APPLICATION:
            return 4
        case .INVOICES:
            return 2
        case .APPLICATION_STATUS:
            return 1
        case .DOCUMENTS:
            return 1
        case .QUERIES:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch changeCell {
        case .PAYMENT_INFO:
            return paymentInfoList.count
        case .VIEW_APPLICATION:
            switch section {
            case 0:
                if visaDetailsList.count > 0 {
                    return 1
                } else {
                    return 0
                }
            case 1:
                if ticketDetailsList.count > 0 {
                    return 1
                } else {
                    return 0
                }
            case 2:
                if hotelDetailsList.count > 0 {
                    return 1
                } else {
                    return 0
                }
            case 3:
                if transportDetailsList.count > 0 {
                    return 1
                } else {
                    return 0
                }
            default:
                return 0
            }
        case .INVOICES:
            switch section {
            case 0:
                return invoiceInfoList.count
            case 1:
                return 1
            default:
                return 0
            }
        case .APPLICATION_STATUS:
            return applicationStatusList.count
        case .DOCUMENTS:
            return 0
        case .QUERIES:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch changeCell {
        case .PAYMENT_INFO:
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.CUSTOM_BOOKING_DETAILS_CELL, for: indexPath) as! CustomBookingDetailsCell
            cell.didSetData(for: paymentInfoList[indexPath.row])
            return cell
        case .VIEW_APPLICATION:
            switch indexPath.section {
            case 0:
                let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.VISA_BOOKING_CELL, for: indexPath) as! VisaBookingCell
                cell.didSetVisaDetails(for: visaDetailsList[indexPath.row])
                return cell
            case 1:
                let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.TICKET_BOOKING_CELL, for: indexPath) as! TicketBookingCell
                cell.didSetTicketDetails(for: ticketDetailsList[indexPath.row])
                return cell
            case 2:
                let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.HOTEL_BOOKING_CELL, for: indexPath) as! HotelBookingCell
                cell.didSetDelegates(self, with: indexPath)
                cell.didSetHotelDetails(for: hotelDetailsList)
                return cell
            case 3:
                let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.TRANSPORT_BOOKING_CELL, for: indexPath) as! TransportBookingCell
                cell.didSetDelegates(self, with: indexPath)
                cell.didSetTransportDetails(for: transportDetailsList)
                return cell
            default:
                return UITableViewCell()
            }
        case .INVOICES:
            if indexPath.section == 0 {
                let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.CUSTOM_BOOKING_INVOICE_CELL, for: indexPath) as! CustomBookingInvoiceCell
                cell.didSetData(for: invoiceInfoList[indexPath.row])
                return cell
            } else {
                return UITableViewCell()
            }
        case .APPLICATION_STATUS:
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.APPLICATION_STATUS_CELL, for: indexPath) as! ApplicationStatusCell
            cell.didSetDelegates(self, with: indexPath)
            cell.didSetData(for: applicationStatusList[indexPath.row])
            return cell
        case .DOCUMENTS:
            return UITableViewCell()
        case .QUERIES:
            return UITableViewCell()
        }
    }
    
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let footerViewWidth = tableView.frame.width - 30
        let footerView = CustomFooterView(frame: CGRect(x: 0, y: 0, width: footerViewWidth, height: 40))
        footerView.button.addTarget(self, action: #selector(viewDetailedInvoiceButtonPressed), for: .touchUpInside)
        switch changeCell {
        case .PAYMENT_INFO:
            return nil
        case .VIEW_APPLICATION:
            return nil
        case .INVOICES:
            switch section {
            case 0:
                return nil
            case 1:
                return footerView
            default:
                return nil
            }
        case .APPLICATION_STATUS:
            return nil
        case .DOCUMENTS:
            return nil
        case .QUERIES:
            return nil
        }
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        switch changeCell {
        case .PAYMENT_INFO:
            return 0
        case .VIEW_APPLICATION:
            return 0
        case .INVOICES:
            switch section {
            case 0:
                return 0
            case 1:
                return 40
            default:
                return 0
            }
        case .APPLICATION_STATUS:
            return 0
        case .DOCUMENTS:
            return 0
        case .QUERIES:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
}

//MARK: - CustomBookingSummeryVC Datasource
extension CustomBookingSummeryVC : CustomSummeryScreenDataSource {
    func didSetData(for id: Int?){
        self.id = id
    }
}

//MARK: - HotelBookingCell Delegates
extension CustomBookingSummeryVC : HotelBookingCellDelegate {
    func didUpdateHotelUI(){
        self.tableView.reloadData()
    }
}

//MARK: - TransportBookingCell Delegates
extension CustomBookingSummeryVC : TransportBookingCellDelegate {
    func didUpdateTransportUI(){
        self.tableView.reloadData()
    }
}

//MARK: - ApplicationStatusCell Delegates
extension CustomBookingSummeryVC : ApplicationStatusCellDelegate {
    func didTappedDownloadButton(at indexPath: IndexPath?){
        if let indexPath = indexPath {
            if let url = applicationStatusList[indexPath.row].payment?.url, url != "" {
                let webURL = URL(string: url)!
                UIApplication.shared.open(webURL, options: [:], completionHandler: nil)
            } else {
                self.showToast(message: ErrorStrings.DOWNLOAD_FAILED, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
}

//MARK: - API Manager
extension CustomBookingSummeryVC {
    private func networkCallCustomBookingDetails(id: Int){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.customBookingDetails(id: id){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        let uid = data.uid ?? ""
                        self.bookingIdLabel.text = "Booking ID : \(uid)"
                        if let paymentInfo = data.paymentInfo {
                            self.paymentInfoList = paymentInfo
                        }
                        if let invoiceInfo = data.invoiceInfo {
                            self.invoiceInfoList = invoiceInfo
                        }
                        if let servicesInvoices = data.availedServicesInv {
                            self.availedServiceInvoices = servicesInvoices
                        }
                        if let visaDetails = data.visaDetails {
                            self.visaDetailsList = visaDetails
                        }
                        if let ticketDetails = data.ticketDetails {
                            self.ticketDetailsList = ticketDetails
                        }
                        if let hotelDetails = data.hotelDetails {
                            self.hotelDetailsList = hotelDetails
                        }
                        if let transportDetails = data.transportDetails {
                            self.transportDetailsList = transportDetails
                        }
                        if let applicationStatus = data.applicationStatus {
                            self.updateApplicationStatus(for: applicationStatus)
                        }
                        self.tableView.reloadData()
                    }
                } else {
                    self.showNoDataView()
                    self.tabsCollectionView.isHidden = true
                    let message = response.message ?? ""
                    self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                }
            case .failure(let failure):
                self.showNoDataView()
                self.tabsCollectionView.isHidden = true
                let message = self.didGetError(with: failure)
                self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
    
    private func updateApplicationStatus(for data: CustomApplicationStatus){
        let paymentStatus = data.payment ?? ""
        let paymentURL = data.paymentDownloadLink ?? ""
        let visaStatus = data.visa ?? ""
        let visaURL = data.visaDownloadLink ?? ""
        let ticketStatus = data.ticket ?? ""
        let ticketURL = data.ticketDownloadLink ?? ""
        let hotelStatus = data.hotel ?? ""
        let hotelURL = data.hotelDownloadLink ?? ""
        let transportStatus = data.transport ?? ""
        let transportURL = data.transportDownloadLink ?? ""
        let mainPayment = Payment(statusCode: "1", status: paymentStatus, url: paymentURL)
        let visaPayment = Payment(statusCode: "2", status: visaStatus, url: visaURL)
        let ticketPayment = Payment(statusCode: "3", status: ticketStatus, url: ticketURL)
        let hotelPayment = Payment(statusCode: "4", status: hotelStatus, url: hotelURL)
        let transportPayment = Payment(statusCode: "4", status: transportStatus, url: transportURL)
        let payment = ApplicationStatus(number: 1, applicationName: StringConstants.PAYMENT, payment: mainPayment)
        let visa = ApplicationStatus(number: 2, applicationName: StringConstants.VISA, payment: visaPayment)
        let ticket = ApplicationStatus(number: 3, applicationName: StringConstants.TICKET, payment: ticketPayment)
        let hotel = ApplicationStatus(number: 4, applicationName: StringConstants.HOTEL, payment: hotelPayment)
        let transport = ApplicationStatus(number: 5, applicationName: StringConstants.TRANSPORT, payment: transportPayment)
        self.applicationStatusList.removeAll()
        self.applicationStatusList.append(payment)
        self.applicationStatusList.append(visa)
        self.applicationStatusList.append(ticket)
        self.applicationStatusList.append(hotel)
        self.applicationStatusList.append(transport)
    }
}
