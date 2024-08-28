//
//  CustomDetailedInvoiceVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 19/04/2024.
//

import UIKit

class CustomDetailedInvoiceVC: UIViewController {
    
    //MARK: - Variables
    private var url: String?
    private var serviceDetailsList = [ServicesDetail]()
    private var invoiceInfo: InvoiceInfo?
    private var availedServices : AvailedServicesInvoice?

    //MARK: - IBOutlets
    @IBOutlet weak var fromLabel: UILabel!
    @IBOutlet weak var addressLabel: UILabel!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var invoiceNumberLabel: UILabel!
    @IBOutlet weak var bookingTypeLabel: UILabel!
    @IBOutlet weak var invoiceDateLabel: UILabel!
    @IBOutlet weak var invoiceToLabel: UILabel!
    @IBOutlet weak var userContactLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var tableViewheightAnchor: NSLayoutConstraint!
    @IBOutlet weak var tableViewContainerView: UIView!
    @IBOutlet weak var shareView: UIView!{
        didSet {
            shareView.layer.cornerRadius = 10
            shareView.layer.masksToBounds = true
            let gesture = UITapGestureRecognizer(target: self, action: #selector(shareViewTapped(_:)))
            shareView.addGestureRecognizer(gesture)
            shareView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var downloadView: UIView!{
        didSet {
            downloadView.layer.cornerRadius = 10
            downloadView.layer.masksToBounds = true
            let gesture = UITapGestureRecognizer(target: self, action: #selector(downloadViewTapped(_:)))
            downloadView.addGestureRecognizer(gesture)
            downloadView.isUserInteractionEnabled = true
        }
    }
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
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
    
    //MARK: - Objective Functions
    @objc private func downloadViewTapped(_ sender: UITapGestureRecognizer){
        self.showToast(message: ErrorStrings.DOWNLOAD_FAILED, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
    }
    
    @objc private func shareViewTapped(_ sender: UITapGestureRecognizer){
        self.showToast(message: ErrorStrings.SHARE_FAILED, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
    }
    
    //MARK: - Helping Functions
    private func initViewWillAppear(){
        updateInvoiceDetails()
    }
    
    private func updateInvoiceDetails(){
        if invoiceInfo != nil {
            let invoiceId = invoiceInfo?.id ?? ""
            let visa = availedServices?.visa?.totalAmount?.formatPriceWithoutCurrency()
            let ticket = availedServices?.ticket?.totalAmount?.formatPriceWithoutCurrency()
            let hotel = availedServices?.hotel?.totalAmount?.formatPriceWithoutCurrency()
            let transport = availedServices?.transport?.totalAmount?.formatPriceWithoutCurrency()
            let otherInfo = availedServices?.otherInfo
            let totalAmount = otherInfo?.totalAmount?.formatPrice() ?? ""
            let bookingType = otherInfo?.bookingType ?? ""
            let invoiceDate = otherInfo?.invoiceDate ?? ""
            let fromName = otherInfo?.fromName ?? ""
            let fromAddress = otherInfo?.fromAddress ?? ""
            let toName = otherInfo?.toName ?? ""
            let toPhone = otherInfo?.toPhone ?? ""
            let visaService = ServicesDetail(srNo: 1, service: StringConstants.VISA, amount: visa)
            let ticketService = ServicesDetail(srNo: 2, service: StringConstants.TICKET, amount: ticket)
            let hotelService = ServicesDetail(srNo: 3, service: StringConstants.HOTEL, amount: hotel)
            let transportService = ServicesDetail(srNo: 4, service: StringConstants.TRANSPORT, amount: transport)
            serviceDetailsList.removeAll()
            serviceDetailsList.append(visaService)
            serviceDetailsList.append(ticketService)
            serviceDetailsList.append(hotelService)
            serviceDetailsList.append(transportService)
            self.fromLabel.text = fromName
            self.addressLabel.text = fromAddress
            self.invoiceToLabel.text = toName
            self.invoiceDateLabel.text = invoiceDate
            self.bookingTypeLabel.text = bookingType
            self.invoiceNumberLabel.text = "Invoice # \(invoiceId)"
            self.userContactLabel.text = toPhone
            self.priceLabel.text = totalAmount
            initTableViewDelegatesAndNib()
        } else {
            let url = self.url ?? ""
            networkCallCustomInvoiceDetails(url: url)
        }
    }
    
    private func initTableViewDelegatesAndNib(){
        defer {
            UIView.animate(withDuration: 0, animations: {
                self.tableViewContainerView.layoutIfNeeded()
                self.tableViewContainerView.layoutIfNeeded()
                self.tableView.layoutIfNeeded()
                self.tableView.layoutSubviews()
                self.view.layoutSubviews()
                self.view.layoutIfNeeded()
            }) { (complete) in
                self.tableViewheightAnchor.constant = self.tableView.contentSize.height
            }
        }
        let nib = UINib(nibName: CellNames.CUSTOM_DETAILED_INVOICE_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.CUSTOM_DETAILED_INVOICE_CELL)
        tableView.delegate = self
        tableView.dataSource = self
        tableViewheightAnchor.constant = 100000
    }
}

//MARK: - TableView Delegates and Datasources
extension CustomDetailedInvoiceVC : UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return serviceDetailsList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.CUSTOM_DETAILED_INVOICE_CELL, for: indexPath) as! CustomDetailedInvoiceCell
        cell.didSetData(for: serviceDetailsList[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

//MARK: - CustomDetailedInvoiceVC Datasource
extension CustomDetailedInvoiceVC : CustomDetailedInvoiceScreenDataSource {
    func didSetInvoiceDetails(invoice: InvoiceInfo?, availedServices: AvailedServicesInvoice?){
        self.invoiceInfo = invoice
        self.availedServices = availedServices
    }
    
    func didSetData(with url: String?){
        self.url = url
    }
}

//MARK: - API Manager
extension CustomDetailedInvoiceVC {
    private func networkCallCustomInvoiceDetails(url: String){
        ProgressView.shared.startAnimating(in: self.view)
        InvoiceHandler.shared.fetchCustomInvoicesDetails(from: url){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let respose):
                if let success = respose.success, success {
                    if let data = respose.data {
                        let invoiceId = data.invoiceID ?? ""
                        let bookingType = data.bookingType ?? ""
                        let invoiceDate = data.invoiceDate ?? ""
                        let invoiceToName = data.invoiceToName ?? ""
                        let invoiceFromName = data.invoiceFromName ?? ""
                        let address = data.invoiceFromAddress ?? ""
                        let userContact = data.invoiceToPhone ?? ""
                        let price = data.invoiceTotal ?? ""
                        self.fromLabel.text = invoiceFromName
                        self.addressLabel.text = address
                        self.invoiceToLabel.text = invoiceToName
                        self.invoiceDateLabel.text = invoiceDate
                        self.bookingTypeLabel.text = bookingType
                        self.invoiceNumberLabel.text = "Invoice # \(invoiceId)"
                        self.userContactLabel.text = userContact
                        self.priceLabel.text = price
                        if let serviceDetails = data.servicesDetail {
                            self.serviceDetailsList = serviceDetails
                        }
                        self.initTableViewDelegatesAndNib()
                    }
                } else {
                    self.sessionOut()
                }
            case .failure(let failure):
                let error = failure.message
                print(error)
            }
        }
    }
}
