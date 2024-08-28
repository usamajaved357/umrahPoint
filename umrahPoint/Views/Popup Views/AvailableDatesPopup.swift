//
//  AvailableDatesPopup.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 23/04/2024.
//

import UIKit

class AvailableDatesPopup: UIViewController {
    
    private var type : AvailableDates = .DATES
    private var datasource = [AvailableDate]()
    private var delegate : AvailableDatePopupDelegates?
    private var selectedIndex : IndexPath?
    
    //MARK: - IBOutlets
    @IBOutlet weak var lineView: UIView!{
        didSet{
            lineView.layer.cornerRadius = 2
            lineView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var datesLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var containerView: UIView!
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewDidLayoutSubviews(){
        super.viewDidLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        initTableViewDelegatesAndNib()
    }
    
    private func initTableViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.AVAILABLE_DATES_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.AVAILABLE_DATES_CELL)
        tableView.delegate = self
        tableView.dataSource = self
    }
}

//MARK: - TableView Delegates and Datasources
extension AvailableDatesPopup: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return datasource.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.AVAILABLE_DATES_CELL, for: indexPath) as! AvailableDatesCell
        cell.didSetDelegates(self, with: indexPath)
        cell.setCellDatasource(for: type, with: datasource[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        tableView.deselectRow(at: indexPath, animated: true)
        if let selectedIndex = selectedIndex{
            let date = self.datasource[indexPath.row]
            delegate?.didSelectDate(date, with: true, for: selectedIndex)
        } else {
            let date = self.datasource[indexPath.row]
            delegate?.didSelectDate(date, with: true, for: nil)
        }
        dismiss(animated: true)
    }
}

//MARK: - AvailableDatesPopup Datasource
extension AvailableDatesPopup: AvailableDatesDatasource {
    func didSetDatasource(for type: AvailableDates, for indexPath: IndexPath?, with data: [AvailableDate]){
        self.type = type
        self.datasource = data
        self.selectedIndex = indexPath
    }
    
    func didSetDelegate(for delegate: Any){
        self.delegate = delegate as? AvailableDatePopupDelegates
    }
}
