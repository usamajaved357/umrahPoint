//
//  FinanceCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 27/03/2024.
//

import UIKit

class FinanceCell: UITableViewCell {
    
    //MARK: - Variables
    private var delegate : FinanceCellDelegate?
    private var indexPath : IndexPath?

    //MARK: - IBOutlets
    @IBOutlet weak var invoiceIdLabel: UILabel!
    @IBOutlet weak var bookingIdLabel: UILabel!
    @IBOutlet weak var amountLabel: UILabel!
    @IBOutlet weak var statusLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var detailsButtonOutlet: UIButton!{
        didSet{
            detailsButtonOutlet.layer.cornerRadius = 5
            detailsButtonOutlet.layer.masksToBounds = true
        }
    }
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    //MARK: - IBActions
    @IBAction func detailsButtonPressed(_ sender: Any){
        delegate?.didTappedDetailsButton(for: indexPath)
    }
    
    //MARK: - Helping Functions
    func didSetData(for data : Invoice){
        let invoiceID = data.invoiceID ?? ""
        invoiceIdLabel.text = "Invoice ID: \(invoiceID)"
        bookingIdLabel.text = data.bookingID ?? ""
        statusLabel.text = data.status
        dateLabel.text = data.date
        amountLabel.text = data.amount ?? ""
    }
}

//MARK: - BridgeCell Delegates
extension FinanceCell : BridgeCellDelegate {
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?){
        self.delegate = delegate as? FinanceCellDelegate
        self.indexPath = indexpath
    }
    func didSetScreenOption(_ type: Any){
        
    }
}
