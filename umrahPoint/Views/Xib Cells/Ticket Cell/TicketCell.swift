//
//  TicketCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 01/04/2024.
//

import UIKit

class TicketCell: UITableViewCell {
    
    private var delegate: TicketCellDelegates?
    private var indexPath: IndexPath?

    //MARK: - IBOutlets
    @IBOutlet weak var airlineImageIndicator: UIActivityIndicatorView!
    @IBOutlet weak var airlineImageView: UIImageView!
    @IBOutlet weak var flightNoLabel: UILabel!
    @IBOutlet weak var flightTakeOffTimeFromLabel: UILabel!
    @IBOutlet weak var flightLandingTimeToSaudiaLabel: UILabel!
    @IBOutlet weak var flightTakingOffFromCity: UILabel!
    @IBOutlet weak var flightTakingOffForSaudiaDateLabel: UILabel!
    @IBOutlet weak var flightTakeOffToSudiaCityLabel: UILabel!
    @IBOutlet weak var ticketPriceLabel: UILabel!
    @IBOutlet weak var flightReturningTimeToPakistanLabel: UILabel!
    @IBOutlet weak var flightTakeOffTimeSaudiaLabel: UILabel!
    @IBOutlet weak var flightReturningToPakistanCityLabel: UILabel!
    @IBOutlet weak var flightLandingDateToPakistanLabel: UILabel!
    @IBOutlet weak var flightReturingFromSaudiaCityLabel: UILabel!
    @IBOutlet weak var selectButtonOutlet: UIButton!{
        didSet{
            selectButtonOutlet.layer.cornerRadius = 5
            selectButtonOutlet.layer.masksToBounds = true
        }
    }
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        
    }
    
    //MARK: - IBActions
    @IBAction func selectButtonPressed(_ sender: Any){
        delegate?.didSelectTicket(at: indexPath)
    }
    
    //MARK: - Helping Functions
    func didSetData(data: TicketList){
        let imageURL = data.airLineImage ?? ""
        let flightNo = data.flightNo ?? ""
        let fromTime = data.fromTime ?? ""
        let fromDate = data.fromDate ?? ""
        let fromCityCode = data.fromCityCode ?? ""
        let toTime = data.toTime ?? ""
        let arrivalTime = data.arrivalTime ?? ""
        let arrivalCityCode = data.arrivalCityCode ?? ""
        let toDate = data.toDate ?? ""
        let returningArrivalTime = data.returningArrivalTime ?? ""
        let returningToCityCode = data.returningToCityCode ?? ""
        let returningFromCityCod = data.returningFromCityCod ?? ""
        let price = data.ticketPrice ?? 0
        airlineImageView.loadImage(imageUrl:imageURL, placeHolderName: "airline_ticket_image", activiyIndicator: airlineImageIndicator)
        flightNoLabel.text = "Flight No: \(flightNo)"
        flightTakeOffTimeFromLabel.text = fromTime
        flightTakingOffFromCity.text = fromCityCode
        flightLandingTimeToSaudiaLabel.text = toTime
        flightTakingOffForSaudiaDateLabel.text = fromDate
        flightReturningTimeToPakistanLabel.text = arrivalTime
        flightReturningToPakistanCityLabel.text = returningToCityCode
        flightLandingDateToPakistanLabel.text = toDate
        flightTakeOffTimeSaudiaLabel.text = returningArrivalTime
        flightReturingFromSaudiaCityLabel.text = returningFromCityCod
        ticketPriceLabel.text = price.toString().formatPrice()
    }
}

//MARK: - BridgeCell Delegates
extension TicketCell : BridgeCellDelegate {
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?){
        self.delegate = delegate as? TicketCellDelegates
        self.indexPath = indexpath
    }
    
    func didSetScreenOption(_ type: Any) {
        
    }
}
