//
//  AvailableDatesCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 24/04/2024.
//

import UIKit

class AvailableDatesCell: UITableViewCell {
    
    //MARK: - Variables
    private var delegate : AvailableDatesCellDelegate?

    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var daysLabel: UILabel!
    @IBOutlet weak var priceView: UIView!
    @IBOutlet weak var priceLabel: UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        priceView.isHidden = true
    }
    
    //MARK: - Helping Functions
    func setCellDatasource(for type: AvailableDates, with data : AvailableDate){
        dateLabel.text = data.dateRange ?? ""
        daysLabel.text = data.days ?? ""
        switch type {
        case .TICKET:
            priceView.isHidden = false
            priceLabel.text = data.ticketPrice?.toString().formatPrice()
        case .DATES:
            priceView.isHidden = true
        }
    }
}

//MARK: - Bridge Cell Delegates
extension AvailableDatesCell: BridgeCellDelegate {
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?){
        self.delegate = delegate as? AvailableDatesCellDelegate
    }
    
    func didSetScreenOption(_ type: Any){
        
    }
}
