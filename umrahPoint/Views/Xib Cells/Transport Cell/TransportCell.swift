//
//  TransportCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/04/2024.
//

import UIKit

class TransportCell: UITableViewCell {
    
    //MARK: - Variables
    private var delegate : TransportCellDelegates?
    private var indexPath : IndexPath?
    
    //MARK: - IBOutlets
    @IBOutlet weak var vehicleImgeIndicator: UIActivityIndicatorView!
    @IBOutlet weak var vehicleNameLabel: UILabel!
    @IBOutlet weak var titleView: UIView!
    @IBOutlet weak var numberofPersonLabel: UILabel!
    @IBOutlet weak var luggageCapacityLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var numberOfVehicleLabel: UILabel!
    @IBOutlet weak var vehicleImageView: UIImageView!
    @IBOutlet weak var selectButtonOutlet: UIButton!{
        didSet{
            selectButtonOutlet.layer.cornerRadius = 5
            selectButtonOutlet.layer.masksToBounds = true
        }
    }
    
    @IBOutlet weak var incrementView: UIView!{
        didSet{
            incrementView.layer.cornerRadius = 5
            incrementView.layer.masksToBounds = true
        }
    }

    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        incrementView.isHidden = true
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        titleView.roundCorners(corners: [.topLeft], radius: 10)
    }
    
    //MARK: - IBActions
    @IBAction func selectButtonPressed(_ sender: Any){
        incrementView.isHidden = false
        selectButtonOutlet.isHidden = true
        delegate?.didSelectVehicle(at: indexPath)
    }
    
    @IBAction func increaseValueButtonPressed(_ sender: Any){
        if let currentValue = Int(numberOfVehicleLabel.text ?? "1"){
            numberOfVehicleLabel.text = "\(currentValue + 1)"
            delegate?.didIncreaseVehicleCount(at: indexPath, with: currentValue)
        }
    }
    
    @IBAction func decreaseValueButtonPressed(_ sender: Any){
        if let currentValue = Int(numberOfVehicleLabel.text ?? "1"){
            numberOfVehicleLabel.text = "\(currentValue - 1)"
            delegate?.didDecreaseVehicleCount(at: indexPath, with: currentValue - 1)
        }
    }
    
    //MARK: - Helping Functions
    func didSetData(for transport: TransportData){
        let capacity = transport.seatingCapacity ?? 0
        let vehicleImage = transport.vehicleImage ?? ""
        vehicleNameLabel.text = transport.name ?? ""
        numberofPersonLabel.text = "\(capacity) Persons"
        luggageCapacityLabel.text = transport.luggageCapacity ?? ""
        priceLabel.text = transport.price?.toString().formatPrice()
        vehicleImageView.loadImage(imageUrl: vehicleImage, placeHolderName: "car_image", activiyIndicator: vehicleImgeIndicator)
    }
    
    func resetView(){
        incrementView.isHidden = true
        selectButtonOutlet.isHidden = false
        numberOfVehicleLabel.text = "1"
    }
}

//MARK: - BridgeCell Delegates
extension TransportCell : BridgeCellDelegate {
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?){
        self.delegate = delegate as? TransportCellDelegates
        self.indexPath = indexpath
    }
    
    func didSetScreenOption(_ type: Any){
        
    }
}
