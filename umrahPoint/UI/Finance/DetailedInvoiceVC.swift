//
//  DetailedInvoiceVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 27/03/2024.
//

import UIKit

class DetailedInvoiceVC: UIViewController {
    
    //MARK: - Variables
    private var invoicesList = [PackageInvoicesData]()
    private var url: String?
    private var invoiceDetails: InvoiceDetail?

    //MARK: - IBOutlets
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var backButtonOutlet: UIButton!
    @IBOutlet weak var invoiceNumberLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var fromLabel: UILabel!
    @IBOutlet weak var toLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var addressLabel: UILabel!
    @IBOutlet weak var phoneNumberLabel: UILabel!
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
        roundCorners(corners: [.topLeft, .topRight], radius: 30, containerView: containerView)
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
    private func initViewDidLoad(){
        scrollView.delegate = self
    }
    
    private func initViewWillAppear(){
        updateInvoiceDetails()
    }
    
    private func updateInvoiceDetails(){
        if invoiceDetails != nil {
            let invoiceID = invoiceDetails?.uid ?? ""
            let invoiceDate = invoiceDetails?.date ?? ""
            let invoiceFromName = invoiceDetails?.invoiceFrom ?? ""
            let invoiceToName = invoiceDetails?.invoiceToName ?? ""
            let amount = invoiceDetails?.amount ?? ""
            let address = invoiceDetails?.invoiceFromAddress ?? ""
            let phoneNumber = invoiceDetails?.invoiceToPhone ?? ""
            let type = invoiceDetails?.packageType ?? ""
            let persons = invoiceDetails?.persons ?? 0
            let invoiceData = PackageInvoicesData(invoiceID: invoiceID, invoiceDate: invoiceDate, invoiceFromName: invoiceFromName, invoiceFromAddress: address, invoiceToName: invoiceToName, invoiceToPhone: phoneNumber, invoiceTotal: amount, invoiceBookingID: nil, packageType: type, persons: persons, amount: amount)
            self.invoicesList.removeAll()
            self.invoicesList.append(invoiceData)
            self.invoiceNumberLabel.text = "Invoice # \(invoiceID)"
            self.dateLabel.text = invoiceDate
            self.fromLabel.text = invoiceFromName
            self.toLabel.text = invoiceToName
            self.priceLabel.text = amount
            self.addressLabel.text = address
            self.phoneNumberLabel.text = phoneNumber
            initTableViewDelegatesAndNib()
        } else {
            let url = self.url ?? ""
            networkCallDetailedInvoice(url: url)
        }
    }
    
    private func initTableViewDelegatesAndNib(){
        defer {
            UIView.animate(withDuration: 0, animations: {
                self.tableViewContainerView.layoutIfNeeded()
                self.tableViewContainerView.layoutIfNeeded()
                self.tableView.layoutIfNeeded()
                self.tableView.layoutSubviews()
                self.containerView.layoutSubviews()
                self.containerView.layoutIfNeeded()
                self.view.layoutSubviews()
                self.view.layoutIfNeeded()
                self.tableView.reloadData()
            }) { (complete) in
                self.tableViewheightAnchor.constant = self.tableView.contentSize.height
            }
        }
        let nib = UINib(nibName: CellNames.DETAILED_INVOICE_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.DETAILED_INVOICE_CELL)
        tableView.delegate = self
        tableView.dataSource = self
        tableViewheightAnchor.constant = 1000
    }
}

//MARK: - TableView Delegates and Datasources
extension DetailedInvoiceVC : UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return invoicesList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.DETAILED_INVOICE_CELL, for: indexPath) as! DetailedInvoiceCell
        cell.didSetData(for: invoicesList[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

//MARK: - ScrollView Delegates
extension DetailedInvoiceVC : UIScrollViewDelegate {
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
extension DetailedInvoiceVC {
    private func networkCallDetailedInvoice(url : String){
        ProgressView.shared.startAnimating(in: self.view)
        InvoiceHandler.shared.fetchBookingInvoicesDetails(from: url){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        let invoiceID = data.invoiceID ?? ""
                        let invoiceDate = data.invoiceDate ?? ""
                        let invoiceFromName  = data.invoiceFromName ?? ""
                        let invoiceToName = data.invoiceToName ?? ""
                        let amount = data.invoiceTotal ?? ""
                        let address = data.invoiceFromAddress ?? ""
                        let phoneNumber = data.invoiceToPhone ?? ""
                        self.invoicesList.removeAll()
                        self.invoicesList.append(data)
                        self.invoiceNumberLabel.text = "Invoice # \(invoiceID)"
                        self.dateLabel.text = invoiceDate
                        self.fromLabel.text = invoiceFromName
                        self.toLabel.text = invoiceToName
                        self.priceLabel.text = amount
                        self.addressLabel.text = address
                        self.phoneNumberLabel.text = phoneNumber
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

//MARK: - DetailedInvoiceVC Datasources
extension DetailedInvoiceVC : DetailedInvoiceScreenDataSource {
    func didSetData(with url: String?){
        self.url = url
    }
    
    func didSetInvoiceDetails(for invoice: InvoiceDetail?){
        self.invoiceDetails = invoice
    }
}
