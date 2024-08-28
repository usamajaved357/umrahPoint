//
//  CompletedPackgesBookingVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 26/03/2024.
//

import UIKit

class CompletedPackgesBookingVC: UIViewController {

    //MARK: - Variables
    private var isFilterClicked : Bool = false
    private var bookingsList = [Booking]()
    private var refreshController : UIRefreshControl!
    
    //MARK: - IBOutlets
    @IBOutlet weak var filterImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(filterTriggered(_:)))
            filterImageView.addGestureRecognizer(gesture)
            filterImageView.isUserInteractionEnabled = true
        }
    }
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
    @IBOutlet weak var noDataView: UIView!
    @IBOutlet weak var searchTextField: UITextField!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var searchViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var searchViewTopAnchor: NSLayoutConstraint!
    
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
    
    //MARK: - Obective Functions
    @objc private func filterTriggered(_ sender: UITapGestureRecognizer){
        if isFilterClicked {
            showFilterView()
        } else {
            hideFilterView()
        }
    }
    
    @objc private func searchViewTapped(_ sender: UITapGestureRecognizer){
        searchTextField.becomeFirstResponder()
        if let uid = searchTextField.text, uid != "" {
            networkCallFilterCompletedPackageBookings(uid: uid)
        } else {
            self.showToast(message: ErrorStrings.EMPTY_TEXT_FIELD, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        }
    }
    
    @objc private func refreshData(){
        networkCallCompletedPackageBookings()
        hideFilterView()
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        searchContainerView.isHidden = true
        isFilterClicked = true
        searchViewHeightAnchor.constant  = 0
        searchViewTopAnchor.constant = 0
        initTableViewDelegatesAndNib()
        initRefreshController()
        /// Network Call Get Completed Package Bookings
        networkCallCompletedPackageBookings()
    }
    
    private func initTableViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.PACKAGE_BOOKING_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.PACKAGE_BOOKING_CELL)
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
    
    private func showFilterView(){
        isFilterClicked = false
        searchContainerView.isHidden = false
        searchViewHeightAnchor.constant = 45
        searchViewTopAnchor.constant = 20
    }
    
    private func hideFilterView(){
        searchTextField.text = ""
        isFilterClicked = true
        searchContainerView.isHidden = true
        searchViewHeightAnchor.constant = 0
        searchViewTopAnchor.constant = 0
    }
    
    private func directToPackagesSummeryScreen(id: Int?, uid: String?){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.PACKAGES_SUMMERY_SCREEN) as! PackagesSummeryVC
        vc.didSetData(for: id, uid: uid)
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

//MARK: - TableView Delegates and Datasource
extension CompletedPackgesBookingVC : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return bookingsList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.PACKAGE_BOOKING_CELL, for: indexPath) as! PackageBookingCell
        cell.didSetDelegates(self, with: indexPath)
        cell.didSetScreenOption(BookingTypes.COMPLETED_PACKAGES_BOOKING)
        cell.didSetData(for: bookingsList[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
}

//MARK: - PackageBookingCell Delegets
extension CompletedPackgesBookingVC : PackageBookingDelegates {
    func viewPackageDetails(for indexpath: IndexPath?){
        if let indexpath = indexpath {
            let id = bookingsList[indexpath.row].id
            let uid = bookingsList[indexpath.row].uid
            directToPackagesSummeryScreen(id: id, uid: uid)
        }
    }
    
    func didCompleteBooking(for indexpath: IndexPath?){
        //Do nothing
    }
}

//MARK: - API Manager
extension CompletedPackgesBookingVC {
    private func networkCallCompletedPackageBookings(){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.completedPackageBookings { result in
            ProgressView.shared.stopAnimating()
            self.refreshController.endRefreshing()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        if let bookings = data.bookings {
                            if bookings.count > 0 {
                                self.bookingsList = bookings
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
    
    private func networkCallFilterCompletedPackageBookings(uid: String){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.filterCompletedPackageBookings(uid: uid){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        if let bookings = data.bookings {
                            if bookings.count > 0 {
                                self.bookingsList = bookings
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
                let message = failure.message
                self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
}
