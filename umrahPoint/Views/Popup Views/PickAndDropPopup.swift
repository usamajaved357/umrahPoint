//
//  PickAndDropPopup.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/04/2024.
//

import UIKit

class PickAndDropPopup: UIViewController {
    
    //MARK: - Variables
    var selectionType: PickAndDrop = .PICK
    private var delegate : PickAndDropPopupDelegates?
    private var pickupLocationsArray = [Locations]()
    private var dropoffLocationsArray = [Locations]()
    private var airportLocationsArray = [Locations]()

    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var searchView: UIView!
    @IBOutlet weak var searchTextField: UITextField!
    @IBOutlet weak var locationsLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidload()
    }
    
    override func viewDidLayoutSubviews(){
        super.viewDidLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - Helping Functions
    private func initViewDidload(){
        
        switch selectionType {
        case .PICK:
            self.locationsLabel.text = "All Locations"
        case .DROP:
            self.locationsLabel.text = "All Locations"
        case .AIRPORT:
            self.locationsLabel.text = "All Airports"
        }
        initTableViewDelegatesAndNib()
    }
    
    private func initTableViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.PICK_AND_DROP_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.PICK_AND_DROP_CELL)
        tableView.delegate = self
        tableView.dataSource = self
        pickupLocationsArray.append(Locations(cityName: "Masjid Nabvi", areaLocation: "Saudi Arabia"))
        pickupLocationsArray.append(Locations(cityName: "Islamabad, Pakistan", areaLocation: "ISL- Islamabad Airport"))
        pickupLocationsArray.append(Locations(cityName: "Karachi, Pakistan", areaLocation: "KHR- Karachi Airport"))
        dropoffLocationsArray.append(Locations(cityName: "Sialkot, Pakistan", areaLocation: "SLK- Sialkot Airport"))
        dropoffLocationsArray.append(Locations(cityName: "Peshawar, Pakistan", areaLocation: "PHW- Peshawar Airport"))
        dropoffLocationsArray.append(Locations(cityName: "Quetta, Pakistan", areaLocation: "QET- Quetta Airport"))
        airportLocationsArray.append(Locations(cityName: "Lahore, Pakistan", areaLocation: "LHE- Lahore Airport"))
        airportLocationsArray.append(Locations(cityName: "Islamabad, Pakistan", areaLocation: "ISL- Islamabad Airport"))
        airportLocationsArray.append(Locations(cityName: "Karachi, Pakistan", areaLocation: "KHR- Karachi Airport"))
        airportLocationsArray.append(Locations(cityName: "Sialkot, Pakistan", areaLocation: "SLK- Sialkot Airport"))
    }
}

//MARK: - TableView Delegates And Datasources
extension PickAndDropPopup: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch selectionType {
        case.PICK:
            return pickupLocationsArray.count
        case .DROP:
            return dropoffLocationsArray.count
        case .AIRPORT:
            return airportLocationsArray.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.PICK_AND_DROP_CELL, for: indexPath) as! PickAndDropCell
        switch selectionType {
        case .PICK:
            cell.setupCell(for: pickupLocationsArray[indexPath.row])
            return cell
        case .DROP:
            cell.setupCell(for: dropoffLocationsArray[indexPath.row])
            return cell
        case .AIRPORT:
            cell.setupCell(for: airportLocationsArray[indexPath.row])
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        switch selectionType {
        case .PICK:
            let location = pickupLocationsArray[indexPath.row].areaLocation
            self.delegate?.setLocation(location: location, with: selectionType)
            self.dismiss(animated: true, completion: nil)
        case .DROP:
            let location = dropoffLocationsArray[indexPath.row].areaLocation
            self.delegate?.setLocation(location: location, with: selectionType)
            self.dismiss(animated: true, completion: nil)
            
        case .AIRPORT:
            let location = airportLocationsArray[indexPath.row].areaLocation
            self.delegate?.setLocation(location: location, with: selectionType)
            self.dismiss(animated: true, completion: nil)
        }
        tableView.deselectRow(at: indexPath, animated: true)
    }
}

//MARK: - Bridge Screen Delegates
extension PickAndDropPopup: BridgeScreensDelegate {
    func didSetDelegates(_ delegate: Any){
        self.delegate = delegate as? PickAndDropPopupDelegates
    }
}
