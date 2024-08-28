//
//  AddHotelPopup.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 06/04/2024.
//

import UIKit

class AddHotelPopup: UIViewController {
    
    private var selectedServices = [Services]()
    private var delegate: AddHotelPopupDelegates?
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var topLineView: UIView!{
        didSet{
            topLineView.layer.cornerRadius = 2
            topLineView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var skipButtonOutlet: UIButton!{
        didSet{
            skipButtonOutlet.layer.cornerRadius = 10
            skipButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var addButtonOutlet: UIButton!{
        didSet{
            addButtonOutlet.layer.cornerRadius = 10
            addButtonOutlet.layer.masksToBounds = true
        }
    }
    
    //MARK: - View life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }

    //MARK: - IBActions
    @IBAction func skipButtonPressed(_ sender: Any){
        //TODO: Next Screen
        delegate?.skipButtonPressed()
        self.dismiss(animated: true)
    }
    
    @IBAction func addButtonPressed(_ sender: Any){
        delegate?.addButtonPressed()
        self.dismiss(animated: true)
    }
}

//MARK: - Bridge Screen Delegates
extension AddHotelPopup: BridgeScreensDelegate {
    func didSetDelegates(_ delegate: Any){
        self.delegate = delegate as? AddHotelPopupDelegates
    }
}
