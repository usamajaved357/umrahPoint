//
//  HotelBookingCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 16/04/2024.
//

import UIKit

class HotelBookingCell: UITableViewCell {

    //MARK: - Variables
    private var hotelDetails = [HotelDetail]()
    private var delegate: HotelBookingCellDelegate?
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var tableViewContainerView: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewHeightAnchor: NSLayoutConstraint!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        initTableViewDelegatesAndNib()
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        containerView.addRadiusAndShadow(10)
        topView.roundCorners(corners: [.topLeft, .topRight], radius: 10)
    }
    
    //MARK: - Helping Functions
    func didSetHotelDetails(for data: [HotelDetail]){
        hotelDetails = data
        tableView.reloadData()
        updateTableViewHeight()
    }
    
    private func initTableViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.HOTEL_INNER_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.HOTEL_INNER_CELL)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.estimatedRowHeight = 90.0
        tableView.rowHeight = UITableView.automaticDimension
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5){
            self.delegate?.didUpdateHotelUI()
        }
    }
    
    private func updateTableViewHeight(){
        DispatchQueue.main.async {
            self.tableView.layoutSubviews()
            self.tableView.layoutIfNeeded()
            self.tableViewContainerView.layoutSubviews()
            self.tableViewContainerView.layoutIfNeeded()
            self.tableViewHeightAnchor.constant = self.tableView.contentSize.height
            self.layoutIfNeeded()
            self.layoutSubviews()
        }
    }
}

//MARK: - HotelBookingCell Delegates
extension HotelBookingCell : BridgeCellDelegate {
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?){
        self.delegate = delegate as? HotelBookingCellDelegate
    }
    
    func didSetScreenOption(_ type: Any){
        /// DO nothing
    }
}

//MARK: - TableView Delegates And Datasources
extension HotelBookingCell : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return hotelDetails.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.HOTEL_INNER_CELL, for: indexPath) as! HotelInnerCell
        cell.didSetHotelDetails(for: hotelDetails[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath){
        updateTableViewHeight()
    }
}
