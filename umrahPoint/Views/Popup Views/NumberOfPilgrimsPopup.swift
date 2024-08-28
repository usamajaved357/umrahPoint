//
//  NumberOfPilgrimsPopup.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 15/05/2024.
//

import UIKit

class NumberOfPilgrimsPopup: UIViewController {
    
    //MARK: - Variables
    private var delegate : NumberOfPilgrimPopupDelegates?

    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.layer.cornerRadius = 5
            containerView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var decreaseValueImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(decreaseValueImageTapped(_:)))
            decreaseValueImageView.addGestureRecognizer(gesture)
            decreaseValueImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var increaseValueImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(increaseValueImageTapped(_:)))
            increaseValueImageView.addGestureRecognizer(gesture)
            increaseValueImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var confirmButtonOutlet: UIButton!{
        didSet{
            confirmButtonOutlet.layer.cornerRadius = 10
            confirmButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var numberOfPersonsLabel: UILabel!
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        
    }
    
    //MARK: - IBActions
    @IBAction func confirmButtonPressed(_ sender: Any){
        let persons = numberOfPersonsLabel.text ?? "1"
        delegate?.didSetNumberOfPilgrims(with: persons)
        dismiss(animated: true)
    }
    
    //MARK: - Objective Functions
    @objc private func increaseValueImageTapped(_ sender: UITapGestureRecognizer){
        if let currentValue = Int(numberOfPersonsLabel.text ?? "1"){
            numberOfPersonsLabel.text = "\(currentValue + 1)"
        }
    }
    
    @objc private func decreaseValueImageTapped(_ sender: UITapGestureRecognizer){
        if let currentValue = Int(numberOfPersonsLabel.text ?? "1"), currentValue > 1 {
            numberOfPersonsLabel.text = "\(currentValue - 1)"
        }
    }
}

//MARK: - BridgeScreen Datasource
extension NumberOfPilgrimsPopup : BridgeScreensDelegate {
    func didSetDelegates(_ delegate: Any){
        self.delegate = delegate as? NumberOfPilgrimPopupDelegates
    }
}
