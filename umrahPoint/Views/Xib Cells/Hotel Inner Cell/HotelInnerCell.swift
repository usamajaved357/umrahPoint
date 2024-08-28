//
//  HotelInnerCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 10/06/2024.
//

import UIKit

class HotelInnerCell: UITableViewCell {
    
    //MARK: - IBOutlets
    @IBOutlet weak var fromLabel: UILabel!
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var statusView: UIView!
    @IBOutlet weak var toLabel: UILabel!
    @IBOutlet weak var amountLabel: UILabel!
    @IBOutlet weak var numberLabel: UILabel!
    @IBOutlet weak var hotelNameLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    //MARK: - Helper Functions
    func didSetHotelDetails(for data: HotelDetail){
        statusLabel.text = data.status ?? ""
        fromLabel.text = data.from ?? ""
        toLabel.text = data.to ?? ""
        amountLabel.text = data.amount?.formatPrice() ?? ""
        hotelNameLabel.text = data.hotelName ?? ""
    }
}
