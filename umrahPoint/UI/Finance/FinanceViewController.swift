//
//  FinanceViewController.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 26/03/2024.
//

import UIKit

class FinanceViewController: UIViewController {
    
    //MARK: - Variables
    private var invoicesList = [Invoice]()
    private var refreshController : UIRefreshControl!

    //MARK: - IBOutlets
    @IBOutlet weak var searchContainerView: UIView!{
        didSet{
            searchContainerView.layer.cornerRadius = 5
            searchContainerView.layer.borderWidth = 1
            searchContainerView.layer.borderColor = ColorConstants.SEARCH_VIEW_BORDER_COLOR.cgColor
            searchContainerView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var searchView: UIView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(searchViewTapped(_:)))
            searchView.addGestureRecognizer(gesture)
            searchView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var profileIconImageView: UIImageView!{
        didSet{
            profileIconImageView.circleImageView()
        }
    }
    @IBOutlet weak var profileIconIndicator: UIActivityIndicatorView!
    @IBOutlet weak var searchTextField: UITextField!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var noDataView: UIView!
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = false
    }
    
    override func viewDidLayoutSubviews(){
        super.viewDidLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - Objective Functions
    @objc private func searchViewTapped(_ sender: UITapGestureRecognizer){
        searchTextField.becomeFirstResponder()
        if let id = searchTextField.text, id != "" {
            networkCallFilterInvoices(id: id)
        } else {
            self.showToast(message: ErrorStrings.EMPTY_TEXT_FIELD, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        }
    }
    
    @objc private func refreshData(){
        networkCallInvoicesList()
        searchTextField.text = ""
    }
    
    //MARK: - Helping Functinos
    private func initViewDidLoad(){
        updateUserProfile()
        initTableViewDelegatesAndNib()
        initRefreshController()
        /// Network Call Get Invoices List
        networkCallInvoicesList()
    }
    
    private func initTableViewDelegatesAndNib(){
        let financeNib = UINib(nibName: CellNames.FINANCE_CELL, bundle: nil)
        tableView.register(financeNib, forCellReuseIdentifier: Identifiers.Cells.FINANCE_CELL)
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    private func initRefreshController(){
        refreshController = UIRefreshControl()
        refreshController.addTarget(self, action: #selector(refreshData), for: .valueChanged)
        refreshController.tintColor = .clear
        refreshController.subviews.forEach { $0.isHidden = true }
        tableView.refreshControl = refreshController
    }
    
    private func updateUserProfile(){
        let photo = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_PROFILE) ?? ""
        profileIconImageView.loadImage(imageUrl: photo, placeHolderName: StringConstants.PROFILE_IMAGE_ICON_PLACEHOLDER, activiyIndicator: profileIconIndicator)
    }
    
    private func directTowardCustomInvoiceDetailsScreen(url: String){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.CUSTOM_DETAILED_INVOICE_SCREEN) as! CustomDetailedInvoiceVC
        vc.didSetData(with: url)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directTowardPackageInvoiceDetailsScreen(url: String){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.DETAILED_INVOICE_SCREEN) as! DetailedInvoiceVC
        vc.didSetData(with: url)
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

//MARK: - TableView Delegates and Datasources
extension FinanceViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return invoicesList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.FINANCE_CELL, for: indexPath) as! FinanceCell
        cell.didSetData(for: invoicesList[indexPath.row])
        cell.didSetDelegates(self, with: indexPath)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

//MARK: - FinanceCellDelegates
extension FinanceViewController : FinanceCellDelegate {
    func didTappedDetailsButton(for indexPath: IndexPath?){
        if let indexPath = indexPath {
            let type = invoicesList[indexPath.row].type ?? ""
            let detailsLink = invoicesList[indexPath.row].detailLink ?? ""
            if type == StringConstants.CUSTOM {
                directTowardCustomInvoiceDetailsScreen(url: detailsLink)
            } else if type == StringConstants.BOOKING {
                directTowardPackageInvoiceDetailsScreen(url: detailsLink)
            } else {
                print("type is: ", type)
            }
        }
    }
}

//MARK: - API Manager
extension FinanceViewController {
    private func networkCallInvoicesList(){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getInvoicesList { result in
            ProgressView.shared.stopAnimating()
            self.refreshController.endRefreshing()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        if let invoices = data.invoices {
                            if invoices.count > 0 {
                                self.invoicesList = invoices
                                self.tableView.reloadData()
                            } else {
                                self.tableView.isHidden = true
                                self.noDataView.isHidden = false
                            }
                        }
                    }
                } else {
                    self.sessionOut()
                }
            case .failure(let failure):
                self.tableView.isHidden = true
                self.noDataView.isHidden = false
                let message = self.didGetError(with: failure)
                self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
    
    private func networkCallFilterInvoices(id: String){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.filterInvoices(id: id){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        if let invoices = data.invoices {
                            if invoices.count > 0 {
                                self.invoicesList = invoices
                                self.tableView.reloadData()
                            } else {
                                self.tableView.isHidden = true
                                self.noDataView.isHidden = false
                            }
                        }
                    }
                } else {
                    let message = response.message ?? ""
                    self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                }
            case .failure(let failure):
                self.tableView.isHidden = true
                self.noDataView.isHidden = false
                let message = self.didGetError(with: failure)
                self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
}
