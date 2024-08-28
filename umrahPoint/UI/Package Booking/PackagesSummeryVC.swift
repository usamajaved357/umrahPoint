//
//  PackagesSummeryVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 12/03/2024.
//

import UIKit

class PackagesSummeryVC: UIViewController {

    //MARK: - Variables
    private var bookingID: Int?
    private var uid: String?
    private var tabsArray = [Tabs]()
    private var changeCell : ChangeTableViewCell = .PAYMENT_INFO
    private var flowLayoutsCollectionView : UICollectionViewFlowLayout!
    private var applicationStatusList = [ApplicationStatus]()
    private var invoicesList = [PackageInvoice]()
    private var invoiceDetails = [InvoiceDetail]()
    private var viewApplicaitonList = [Application]()
    private var paymentInfoList = [PaymentInfo]()
    private var paymentOptionsList = [PaymentOption]()
    
    //MARK: - IBOutlets
    @IBOutlet weak var noDataView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var dateView: UIView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var bookingView: UIView!
    @IBOutlet weak var bookingIDLabel: UILabel!
    @IBOutlet weak var dotedLineBookinID: UIImageView!
    @IBOutlet weak var dateViewDotedLine: UIImageView!
    @IBOutlet weak var paymentInvoiceViewheightAnchor: NSLayoutConstraint!
    @IBOutlet weak var urduFontImageView: UIImageView!
    @IBOutlet weak var urduFontImageViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var urduFontImageViewTopAnchor: NSLayoutConstraint!
    @IBOutlet weak var dateViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var dateViewTopAnchor: NSLayoutConstraint!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tabsCollectionView: UICollectionView!
    @IBOutlet weak var paymentInvoiceView: UIView!{
        didSet{
            paymentInvoiceView.layer.cornerRadius = 10
            paymentInvoiceView.layer.masksToBounds = true
        }
    }
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = true
        let bookingId = self.bookingID ?? 0
        networkCallPackageBookingDetails(id: bookingId)
    }
    
    override func viewWillDisappear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = false
    }
    
    override func viewWillLayoutSubviews(){
        super.viewWillLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }

    //MARK: - IBActions
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    //MARK: - Helping Functions
    @objc private func viewDetailedInvoiceButtonPressed(){
        directToDetailedInvoiceScreen()
    }
    
    private func initViewDidLoad(){
        initTabsCollectionViewDelegates()
        initTableViewDelegatesAndNib()
        selectFirstIndex()
    }
    
    private func directToDetailedInvoiceScreen(){
        let invoiceDetails = invoiceDetails.first
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.DETAILED_INVOICE_SCREEN) as! DetailedInvoiceVC
        vc.didSetInvoiceDetails(for: invoiceDetails)
        self.navigationController?.pushViewController(vc, animated: true)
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
        let packageDetailsNib = UINib(nibName: CellNames.PACKAGE_DETAILS, bundle: nil)
        let paymentInformationNib = UINib(nibName: CellNames.PACKAGE_INFORMATION_CELL, bundle: nil)
        let applicationDetailsNib = UINib(nibName: CellNames.APPLICATION_DETAILS_CELL, bundle: nil)
        let invoicesCellNib = UINib(nibName: CellNames.INVOICES_CELL, bundle: nil)
        let applictionStatusCellNib = UINib(nibName: CellNames.APPLICATION_STATUS_CELL, bundle: nil)
        tableView.register(packageDetailsNib, forCellReuseIdentifier: Identifiers.Cells.PACKAGE_DETAILS_CELL)
        tableView.register(paymentInformationNib, forCellReuseIdentifier: Identifiers.Cells.PACKAGE_INFORMATION_CELL)
        tableView.register(applicationDetailsNib, forCellReuseIdentifier: Identifiers.Cells.APPLICATION_DETAILS_CELL)
        tableView.register(invoicesCellNib, forCellReuseIdentifier: Identifiers.Cells.INVOICES_CELL)
        tableView.register(applictionStatusCellNib, forCellReuseIdentifier: Identifiers.Cells.APPLICATION_STATUS_CELL)
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    private func hidePaymentView(){
        paymentInvoiceViewheightAnchor.constant = 0
        paymentInvoiceView.isHidden = true
        urduFontImageViewTopAnchor.constant = 0
        urduFontImageViewHeightAnchor.constant = 0
        urduFontImageView.isHidden = true
    }
    
    private func showPaymentView(){
        paymentInvoiceViewheightAnchor.constant = 35
        paymentInvoiceView.isHidden = false
        urduFontImageViewTopAnchor.constant = 10
        urduFontImageViewHeightAnchor.constant = 40
        urduFontImageView.isHidden = false
    }
    
    private func showDateView(){
        dateViewTopAnchor.constant = 20
        dateViewHeightAnchor.constant = 58
        dateView.isHidden = false
        dateViewDotedLine.isHidden = false
        dotedLineBookinID.isHidden = true
    }
    
    private func hideDateView(){
        dateViewTopAnchor.constant = 10
        dateViewHeightAnchor.constant = 0
        dateView.isHidden = true
        dateViewDotedLine.isHidden = true
        dotedLineBookinID.isHidden = false
    }
    
    private func showNoDataView(){
        tableView.isHidden = true
        noDataView.isHidden = false
    }
    private func hideNoDataView(){
        tableView.isHidden = false
        noDataView.isHidden = true
    }
    
    private func selectFirstIndex(){
        let firstIndexPath = IndexPath(item: 0, section: 0)
        tabsCollectionView.selectItem(at: firstIndexPath, animated: false, scrollPosition: [])
        collectionView(tabsCollectionView, didSelectItemAt: firstIndexPath)
    }
}

//MARK: - Collection View Delegates and Datasources
extension PackagesSummeryVC: UICollectionViewDelegate, UICollectionViewDataSource {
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
            showPaymentView()
            showDateView()
            hideNoDataView()
            tableView.reloadData()
        case 1:
            changeCell = .VIEW_APPLICATION
            hidePaymentView()
            hideNoDataView()
            showDateView()
            tableView.reloadData()
        case 2:
            changeCell = .INVOICES
            hidePaymentView()
            showDateView()
            if invoicesList.count > 0 {
                hideNoDataView()
                tableView.reloadData()
            } else {
                showNoDataView()
            }
        case 3:
            changeCell = .APPLICATION_STATUS
            hidePaymentView()
            hideNoDataView()
            hideDateView()
            tableView.reloadData()
        case 4:
            changeCell = .DOCUMENTS
            hidePaymentView()
            showNoDataView()
            hideDateView()
        case 5:
            changeCell = .QUERIES
            hidePaymentView()
            showNoDataView()
            hideDateView()
        default:
            changeCell = .PAYMENT_INFO
            tableView.reloadData()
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
            tabsCollectionView.setCollectionViewLayout(flowLayoutsCollectionView, animated: true)
        }
    }
}

//MARK: - TableView Delegates and Datasources
extension PackagesSummeryVC: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        switch changeCell {
        case .PAYMENT_INFO:
            return 2
        case .VIEW_APPLICATION:
            return 1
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
            switch section {
            case 0:
                return paymentInfoList.count
            case 1:
                return 1
            default:
                return 0
            }
        case .VIEW_APPLICATION:
            return viewApplicaitonList.count
        case .INVOICES:
            switch section {
            case 0:
                return invoicesList.count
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
            if indexPath.section == 0 {
                let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.PACKAGE_DETAILS_CELL, for: indexPath) as! PackageDetailsCell
                cell.didSetPackageDetails(for: paymentInfoList[indexPath.row])
                return cell
            } else {
                let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.PACKAGE_INFORMATION_CELL, for: indexPath) as! PaymentInformationCell
                cell.didSetDelegates(self, with: indexPath)
                cell.didSetPaymentInformation(for: paymentOptionsList)
                return cell
            }
        case .VIEW_APPLICATION:
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.APPLICATION_DETAILS_CELL, for: indexPath) as! ApplicationDetailsCell
            cell.didSetApplication(for: viewApplicaitonList[indexPath.row])
            return cell
        case .INVOICES:
            if indexPath.section == 0 {
                let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.INVOICES_CELL, for: indexPath) as! InvoicesCell
                cell.didSetData(for: invoicesList[indexPath.row])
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
            return 10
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

//MARK: - PacakgeSummeryVC Datasource
extension PackagesSummeryVC : PackageSummeryScreenDataSource {
    func didSetData(for bookingID: Int?, uid:String?){
        self.bookingID = bookingID
        self.uid = uid
    }
}

//MARK: - ApplicationStatusCell Delegates
extension PackagesSummeryVC : ApplicationStatusCellDelegate {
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

//MARK: - PaymentInformationCell Delegates
extension PackagesSummeryVC : PaymentInformationCellDelegate {
    func didTappedMoreOptions(){
        tableView.reloadData()
    }
}

//MARK: - API Manger
extension PackagesSummeryVC {
    private func networkCallPackageBookingDetails(id: Int){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.packageBookingDetails(id: id){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        self.updateViewApplicationAndPaymentInfo(with: data)
                        if let log = data.logs {
                            self.updateApplicationStatusList(with: log)
                        }
                        if let invoices = data.invoices {
                            self.invoicesList = invoices
                        }
                        if let invoiceDetails = data.invoiceDetail {
                            self.invoiceDetails = invoiceDetails
                        }
                        if let paymentOptions = data.paymentOptions {
                            self.paymentOptionsList = paymentOptions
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
    
    private func updateApplicationStatusList(with log: Logs){
        let payment = ApplicationStatus(number: 1, applicationName: StringConstants.PAYMENT, payment: log.payment)
        let visa = ApplicationStatus(number: 2, applicationName: StringConstants.VISA, payment: log.visa)
        let ticket = ApplicationStatus(number: 3, applicationName: StringConstants.TICKET, payment: log.ticket)
        let hotel = ApplicationStatus(number: 4, applicationName: StringConstants.HOTEL, payment: log.hotel)
        let transport = ApplicationStatus(number: 5, applicationName: StringConstants.TRANSPORT, payment: log.transport)
        self.applicationStatusList.removeAll()
        self.applicationStatusList.append(payment)
        self.applicationStatusList.append(visa)
        self.applicationStatusList.append(ticket)
        self.applicationStatusList.append(hotel)
        self.applicationStatusList.append(transport)
    }
    
    private func updateViewApplicationAndPaymentInfo(with data: BookingDetailsData){
        let name = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_NAME) ?? ""
        let email = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_EMAIL) ?? ""
        let phone = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_PHONE) ?? ""
        let packageType = data.packageType ?? ""
        let status = data.status ?? ""
        let flyFromCity = data.fromCity ?? ""
        let persons = data.persons?.toString() ?? ""
        let roomPreference = data.roomPreference ?? ""
        let packageDuration = data.packageDuration ?? ""
        let transport = data.transport ?? ""
        let bookingDate = data.bookingDate ?? ""
        let price = data.amount?.toString() ?? ""
        let packageName = data.packageName ?? ""
        let uid = self.uid ?? ""
        /// View Application
        let application = Application(applicationStatus: status, name: name, phoneNumber: phone, email: email, packageType: packageType, flyFromCity: flyFromCity, numberOfPilgrims: persons)
        viewApplicaitonList.removeAll()
        viewApplicaitonList.append(application)
        /// Payment Info
        let paymentInfo = PaymentInfo(packageType: packageType, roomPreference: roomPreference, packageDuration: packageDuration, transportType: transport, bookingDate: bookingDate, price: price, status: status)
        paymentInfoList.removeAll()
        paymentInfoList.append(paymentInfo)
        /// PackageName
        titleLabel.text = packageName
        dateLabel.text = packageDuration
        bookingIDLabel.text = "Booking ID : \(uid)"
        tableView.reloadData()
    }
}
