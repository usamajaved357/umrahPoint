//
//  TransportInnerCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 09/06/2024.
//

import UIKit

class TransportInnerCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var statusView: UIView!
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var fromLabel: UILabel!
    @IBOutlet weak var toLabel: UILabel!
    @IBOutlet weak var quantityLabel: UILabel!
    @IBOutlet weak var vehicleStatusLabel: UILabel!
    
    //MARK: - View Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        
    }
    
    //MARK: - Helper Functions
    func didSetTransportDetails(for data: TransportDetail){
        let quantity = data.quantity ?? ""
        let vehicle = data.vehicle ?? ""
        quantityLabel.text = "\(quantity) x \(vehicle)"
        statusLabel.text = data.status ?? ""
        fromLabel.text = data.from ?? ""
        toLabel.text = data.to ?? ""
        vehicleStatusLabel.text = data.status ?? ""
    }
}
