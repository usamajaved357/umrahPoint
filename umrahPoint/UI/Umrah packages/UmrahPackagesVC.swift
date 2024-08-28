//
//  UmrahPackagesVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 06/03/2024.
//

import UIKit

class UmrahPackagesVC: UIViewController {

    //MARK: - Variables
    private var refreshController : UIRefreshControl!
    private var isFilterOn : Bool = false
    private var isDateSelected: Bool = false
    private var isAirportSelected: Bool = false
    private var isTicketDateSelected : Bool = false
    private var ticketId : Int?
    private var dateRange : String?
    private var selectedDates: [IndexPath: String] = [:]
    private var selectedPrice: [IndexPath: String] = [:]
    private var selectedIndex : IndexPath?
    private var availablePackages = [AvailablePackage]()
    private var airportList = [AirportList]()
    private var dateList = [DateListData]()
    private var selectedAirportID : Int?
    private var selectedTicketID : Int?
    
    //MARK: - IBOulets
    @IBOutlet weak var searchBarView: UIView!{
        didSet{
            searchBarView.roundCorners(corners: [.bottomLeft, .bottomRight], radius: 5)
            let gesture = UITapGestureRecognizer(target: self, action: #selector(searchBarViewTapped(_:)))
            searchBarView.addGestureRecognizer(gesture)
            searchBarView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var filterImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(setupFilter(_:)))
            filterImageView.addGestureRecognizer(gesture)
            filterImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var searchView: UIView!{
        didSet{
            searchView.addRadiusAndShadow(5)
        }
    }
    @IBOutlet weak var planeView: UIView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(planeViewTapped(_:)))
            planeView.addGestureRecognizer(gesture)
            planeView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var datesView: UIView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(datesViewTapped(_:)))
            datesView.addGestureRecognizer(gesture)
            datesView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var searchViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var searchViewTopAnchor: NSLayoutConstraint!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var airportLabel: UILabel!
    @IBOutlet weak var noDataView: UIView!
    
    //MARK: - View Life cycles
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
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        bottomView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - IBActions
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    //MARK: - Obective Functions
    @objc private func planeViewTapped(_ sender: UITapGestureRecognizer){
        if airportList.count > 0 {
            let options = self.airportList
            Utils.setDropdownMenu(options: options, originView: self.view, topAnchorView: searchView, height: 100){ selectedOption in
                let id  = selectedOption.airportID ?? 0
                self.selectedAirportID = id
                self.airportLabel.text = selectedOption.displayText()
                self.isAirportSelected = true
                self.networkCallGetDateListForAirport(id: id)
            }
        } else {
            self.showToast(message: ErrorStrings.NO_DATA_FOUND, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        }
    }
    
    @objc private func datesViewTapped(_ sender: UITapGestureRecognizer){
        if !isAirportSelected {
            self.showToast(message: ErrorStrings.AIRPORT_NOT_SELECTED, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            let options = self.dateList
            Utils.setDropdownMenu(options: options, originView: self.view, topAnchorView: searchView, height: 100){ selectedOption in
                self.dateLabel.text = selectedOption.displayText()
                self.selectedTicketID = selectedOption.ticketID ?? 0
                self.isDateSelected = true
            }
        }
    }
    
    @objc private func setupFilter(_ sender: UITapGestureRecognizer){
        if isFilterOn{
            isFilterOn = false
            searchViewHeightAnchor.constant = 126
            searchViewTopAnchor.constant = 30
            searchView.isHidden = false
        } else {
            isFilterOn = true
            searchViewHeightAnchor.constant = 0
            searchViewTopAnchor.constant = 0
            searchView.isHidden = true
        }
    }
    
    @objc private func searchBarViewTapped(_ sender: UITapGestureRecognizer){
        if !isDateSelected || !isAirportSelected {
            self.showToast(message: ErrorStrings.TOAST_EMPTY_FIELD, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            let ticketId = self.selectedTicketID ?? 0
            let airportId = self.selectedAirportID ?? 0
            networkCallFilterPackages(ticketId: ticketId, airportId: airportId)
        }
    }
    
    @objc private func refreshData(){
        networkCallForPackgesList()
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        initTableViewDelegates()
        initRefreshController()
        searchViewHeightAnchor.constant = 0
        searchViewTopAnchor.constant = 0
        searchView.isHidden = true
        isFilterOn = true
        networkCallForPackgesList()
    }
    
    private func initRefreshController(){
        refreshController = UIRefreshControl()
        refreshController.addTarget(self, action: #selector(refreshData), for: .valueChanged)
        refreshController.tintColor = .clear
        refreshController.subviews.forEach { $0.isHidden = true }
        tableView.refreshControl = refreshController
    }
    
    private func initTableViewDelegates(){
        let nib = UINib(nibName: CellNames.UMRAH_PACKAGES_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.UMRAH_PACKAGES_CELL)
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    private func directToPackagesDetailsOverviewScreen(data: AvailablePackage){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.PACKAGES_DETAILS_OVERVIEW_SCREEN) as! PackagesDetailsOverviewVC
        vc.setData(for: data)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directToHotelDetailsScreen(id: Int){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.HOTEL_DETAILS_SCREEN) as! HotelDetailsVC
        vc.setHotelDetails(for: id)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directToPackagesDetailsScreen(indexPath : IndexPath){
        let package = self.availablePackages[indexPath.row]
        let packageId = package.id
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.UMRAH_PACKAGES_DETAILS_SCREEN) as! UmrahPackagesDetailsVC
        vc.didSetPackageInfo(ticketID: self.ticketId, packageID: packageId, dateRange: self.dateRange)
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

//MARK: - TableView Delegates & Datasources
extension UmrahPackagesVC: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return availablePackages.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.UMRAH_PACKAGES_CELL, for: indexPath) as! UmrahPackagesCell
        cell.didSetDelegates(self, with: indexPath)
        cell.setCellDatasources(for: self.availablePackages[indexPath.row])
        if let selectedDate = selectedDates[indexPath], let selectedPrice = selectedPrice[indexPath]{
            cell.ticketSelectedDateLabel.text = selectedDate
            cell.packagePriceLabel.text = selectedPrice
        } else {
            cell.ticketSelectedDateLabel.text = StringConstants.SELECT_TICKET_DATES
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 420
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        tableView.deselectRow(at: indexPath, animated: false)
    }
}

//MARK: - UmrahPackagesCell Delegates
extension UmrahPackagesVC: UmrahPackgesCellDelegates {
    func didTapPackagesDetailsButton(for indexpath: IndexPath){
        let data = self.availablePackages[indexpath.row]
        directToPackagesDetailsOverviewScreen(data: data)
    }
    
    func didTapHotelDetailsButton(for type: HotelCityType, with indexpath: IndexPath){
        let makkahHotelId = self.availablePackages[indexpath.row].makkahHotelID
        let madinaHotelId = self.availablePackages[indexpath.row].madinahHotelID
        switch type {
        case .Makkah:
            directToHotelDetailsScreen(id: makkahHotelId ?? 0)
        case .Madina:
            directToHotelDetailsScreen(id: madinaHotelId ?? 0)
        }
    }
    
    func didTapBookNowButton(for indexpath: IndexPath){
        if !isTicketDateSelected{
            self.showToast(message: ErrorStrings.TICKET_DATE_NOT_SELECTED, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        } else {
            if indexpath == selectedIndex {
                directToPackagesDetailsScreen(indexPath: indexpath)
            } else {
                print("Indexpath is not equal")
            }
        }
    }
    
    func didTapSelectedDatesButton(with indexpath: IndexPath){
        if let availableDates = self.availablePackages[indexpath.row].availableDates {
            let vc = Storyboards.POPUP.instantiateViewController(withIdentifier: Identifiers.Popups.AVAILABLE_DATES_POPUP) as! AvailableDatesPopup
            vc.didSetDatasource(for: .TICKET, for: indexpath, with: availableDates)
            vc.didSetDelegate(for: self)
            self.present(vc, animated: true)
        }
    }
}

//MARK: - AvailableDates Delegates
extension UmrahPackagesVC : AvailableDatePopupDelegates {
    func didSelectDate(_ date: AvailableDate, with selection: Bool, for indexPath: IndexPath?){
        if let indexPath = indexPath {
            if let previousIndex = selectedIndex, previousIndex != indexPath {
                selectedDates[previousIndex] = nil
                selectedPrice[previousIndex] = nil
                if let previousCell = tableView.cellForRow(at: indexPath) as? UmrahPackagesCell {
                    previousCell.ticketSelectedDateLabel.text = StringConstants.SELECT_TICKET_DATES
                }
            }
            selectedIndex = indexPath
            isTicketDateSelected = selection
            selectedDates[indexPath] = date.dateRange ?? ""
            selectedPrice[indexPath] = date.packagePriceWithTicket?.toString().formatPrice()
            ticketId = date.ticketID ?? 0
            dateRange = date.value ?? ""
            if let cell = tableView.cellForRow(at: indexPath) as? UmrahPackagesCell {
                cell.ticketSelectedDateLabel.text = date.dateRange ?? ""
                cell.packagePriceLabel.text = date.packagePriceWithTicket?.toString().formatPrice()
            }
            tableView.reloadData()
        }
    }
}

//MARK: - API Manager
extension UmrahPackagesVC {
    private func networkCallForPackgesList(){
        ProgressView.shared.startAnimating(in: self.view, topSpacing: 200)
        DataManager.shared.getPackagesList {(result: Result<PackagesList, ApiError>) in
            ProgressView.shared.stopAnimating()
            self.refreshController.endRefreshing()
            switch result {
            case .success(let response):
                if let packages = response.data?.packages {
                    for package in packages {
                        if let availablePackages = package.availablePackages {
                            self.availablePackages = availablePackages
                            self.tableView.reloadData()
                        }
                    }
                }
                if let airports = response.data?.airportList {
                    self.airportList = airports
                }
            case .failure(let failure):
                let error = self.didGetError(with: failure)
                print(error)
            }
        }
    }
    private func networkCallGetDateListForAirport(id: Int){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getDateListForAirport(airportID: id){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        self.dateList = data
                    }
                } else {
                    let message = response.message ?? ""
                    print("Error with Message: ", message)
                }
            case .failure(let failure):
                let message = self.didGetError(with: failure)
                print(message)
            }
        }
    }
    
    private func networkCallFilterPackages(ticketId: Int, airportId: Int){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getFilterPackages(ticketId: ticketId, airportId: airportId){ result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let packages = response.data?.packages {
                    for package in packages {
                        if let availablePackages = package.availablePackages {
                            if availablePackages.count > 0 {
                                self.availablePackages = availablePackages
                                self.tableView.reloadData()
                            } else {
                                self.tableView.isHidden = true
                                self.noDataView.isHidden = false
                            }
                        }
                    }
                } else {
                    self.tableView.isHidden = true
                    self.noDataView.isHidden = false
                }
            case .failure(let failure):
                let message = self.didGetError(with: failure)
                print(message)
            }
        }
    }
}
