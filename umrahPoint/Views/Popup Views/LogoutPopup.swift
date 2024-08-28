//
//  LogoutPopup.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 08/04/2024.
//

import UIKit

protocol LogoutPopupDelegate {
    func logoutButtonPressed()
}

class LogoutPopup: UIViewController {
    
    private var delegate: LogoutPopupDelegate?
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var topLineView: UIView!{
        didSet{
            topLineView.layer.cornerRadius = 2
            topLineView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var cancelButtonOutlet: UIButton!{
        didSet{
            cancelButtonOutlet.layer.cornerRadius = 10
            cancelButtonOutlet.layer.borderWidth = 1
            cancelButtonOutlet.layer.borderColor = UIColor.black.cgColor
            cancelButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var logoutButtonOutlet: UIButton!{
        didSet{
            logoutButtonOutlet.layer.cornerRadius = 10
            logoutButtonOutlet.layer.masksToBounds = true
        }
    }
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
    }
    
    override func viewDidLayoutSubviews(){
        super.viewDidLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - IBActions
    @IBAction func cancelButtonPressed(_ sender: Any){
        self.dismiss(animated: true, completion: nil)
    }
    
    @IBAction func logoutButtonPressed(_ sender: Any){
        delegate?.logoutButtonPressed()
        dismiss(animated: true, completion: nil)
    }
}

//MARK: - Bridge Screen Delegate
extension LogoutPopup: BridgeScreensDelegate {
    func didSetDelegates(_ delegate: Any){
        self.delegate = delegate as? LogoutPopupDelegate
    }
}
