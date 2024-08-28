//
//  CompleteBookingPopup.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 04/06/2024.
//

import UIKit

class CompleteBookingPopup: UIViewController {
    
    //MARK: - Variables
    private var delegate : CompletebookingPopupDelegates?
    private var bookingID : Int?
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.layer.cornerRadius = 10
            containerView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var noButtonOutlet: UIButton!{
        didSet{
            noButtonOutlet.layer.cornerRadius = 20
            noButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var yesButtonOutlet: UIButton!{
        didSet{
            yesButtonOutlet.layer.cornerRadius = 20
            yesButtonOutlet.layer.masksToBounds = true
        }
    }

    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        
    }
    
    //MARK: - IBActions
    @IBAction func noButtonPressed(_ sender: Any){
        dismiss(animated: true)
    }
    
    @IBAction func yesButtonPressed(_ sender: Any){
        delegate?.didCompleteBooking(for: bookingID)
        dismiss(animated: true)
    }
}

//MARK: - BridgeScreen Delegates
extension CompleteBookingPopup : CompleteBookingPopupDatasource {
    func didSetDelegates(_ delegate: CompletebookingPopupDelegates, bookingID: Int?){
        self.delegate = delegate
        self.bookingID = bookingID
    }
}
