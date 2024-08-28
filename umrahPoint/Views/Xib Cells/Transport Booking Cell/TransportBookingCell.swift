//
//  TransportBookingCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 16/04/2024.
//

import UIKit

class TransportBookingCell: UITableViewCell {

    //MARK: - Variables
    private var transportDetails = [TransportDetail]()
    private var delegate : TransportBookingCellDelegate?
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var tableViewContainerView: UIView!
    
    //MARK: - Cell life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        initTableViewDelegatesAndNib()
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        containerView.addRadiusAndShadow(10)
        topView.roundCorners(corners: [.topLeft, .topRight], radius: 10)
    }
    
    //MARK: - Helper Function
    private func initTableViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.TRANSPORT_INNER_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.TRANSPORT_INNER_CELL)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.estimatedRowHeight = 85.0
        tableView.rowHeight = UITableView.automaticDimension
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5){
            self.delegate?.didUpdateTransportUI()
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
    
    func didSetTransportDetails(for data: [TransportDetail]){
        transportDetails = data
        tableView.reloadData()
        updateTableViewHeight()
    }
}

//MARK: - TransportBookingCell Datasource
extension TransportBookingCell : BridgeCellDelegate {
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?){
        self.delegate = delegate as? TransportBookingCellDelegate
    }
    
    func didSetScreenOption(_ type: Any){
        
    }
}

//MARK: - TableView Delegates And Datasources
extension TransportBookingCell : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return transportDetails.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.TRANSPORT_INNER_CELL, for: indexPath) as! TransportInnerCell
        cell.didSetTransportDetails(for: transportDetails[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath){
        updateTableViewHeight()
    }
}
