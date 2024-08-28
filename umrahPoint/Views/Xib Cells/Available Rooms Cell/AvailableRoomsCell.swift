//
//  AvailableRoomsCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 26/05/2024.
//

import UIKit

class AvailableRoomsCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var roomTypeLabel: UILabel!
    @IBOutlet weak var capacityLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    //MARK: - Helping Functions
    func didSetDatasource(for room : Room){
        let capacity = room.capacity ?? 0
        roomTypeLabel.text = room.suiteName ?? ""
        capacityLabel.text = "\(capacity) Persons"
        priceLabel.text = room.suitePrice?.toString().formatPrice()
    }
}
