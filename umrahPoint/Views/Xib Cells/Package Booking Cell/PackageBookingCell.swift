//
//  PackageBookingCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 09/03/2024.
//
import UIKit

class PackageBookingCell: UITableViewCell {
    
    //MARK: - Variables
    private var delegate : PackageBookingDelegates?
    private var indexPath : IndexPath?
    private var bookingType : BookingTypes?
    
    //MARK: - IBOutlets
    @IBOutlet weak var checkBoxImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(checkMarked(_:)))
            checkBoxImageView.addGestureRecognizer(gesture)
            checkBoxImageView.isUserInteractionEnabled = true
        }
    }
    
    @IBOutlet weak var viewDetailsButtonOutlet: UIButton!{
        didSet{
            viewDetailsButtonOutlet.layer.cornerRadius = 10
            viewDetailsButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var checkMarkImageView: UIImageView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var bookingIdLabel: UILabel!
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var packageTitleLabel: UILabel!
    @IBOutlet weak var priceLabel: UILabel!
    @IBOutlet weak var dateLabel: UILabel!
    @IBOutlet weak var nameView: UIView!
    @IBOutlet weak var bookingIdView: UIView!
    
    //MARK: - View life span
    override func awakeFromNib(){
        super.awakeFromNib()
        handleUI()
    }
    
    override func layoutSubviews(){
        super.layoutSubviews()
        nameView.roundCorners(corners: [.topRight], radius: 10)
        bookingIdView.roundCorners(corners: [.topLeft], radius: 10)
        containerView.addRadiusAndShadow(10)
    }
    
    //MARK: - IBActions
    @IBAction func viewDetailsButtonPressed(_ sender: Any){
        delegate?.viewPackageDetails(for: indexPath)
    }
    
    //MARK: - Helping Functions
    @objc private func checkMarked(_ sender: UITapGestureRecognizer){
        delegate?.didCompleteBooking(for: indexPath)
    }
    
    private func handleUI(){
        let type = bookingType
        switch type {
        case .PACKAGE_BOOKING:
            self.checkBoxImageView.isHidden = false
            self.checkMarkImageView.isHidden = false
        case .COMPLETED_PACKAGES_BOOKING:
            self.checkBoxImageView.isHidden = true
            self.checkMarkImageView.isHidden = true
        case .none:
            print("Do nothing")
        }
    }
    
    func didSetData(for data : Booking){
        bookingIdLabel.text = data.uid ?? ""
        userNameLabel.text = data.customerName ?? ""
        packageTitleLabel.text = data.packageName ?? ""
        priceLabel.text = data.amount?.toString().formatPrice()
        dateLabel.text = "\(data.fromDate ?? "") To \(data.toDate ?? "")"
    }
}

//MARK: - Bridge Cell Delegates
extension PackageBookingCell : BridgeCellDelegate {
    
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?){
        self.delegate = delegate as? PackageBookingDelegates
        self.indexPath = indexpath
    }
    
    func didSetScreenOption(_ type: Any){
        self.bookingType = type as? BookingTypes
        handleUI()
    }
}

