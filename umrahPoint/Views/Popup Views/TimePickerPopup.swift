//
//  TimePickerPopup.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/04/2024.
//

import UIKit

class TimePickerPopup: UIViewController {
    
    //MARK: - Variables
    private var delegate: TimePickerDelegates?

    //MARK: - IBOutlet
    @IBOutlet weak var timePicker: UIDatePicker!
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.layer.cornerRadius = 5
            containerView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var confirmButtonOutlet: UIButton!{
        didSet{
            confirmButtonOutlet.layer.cornerRadius = 10
            confirmButtonOutlet.layer.masksToBounds = true
        }
    }
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        initDatePicker()
    }
    
    //MARK: - IBAction
    @IBAction func confirmButtonPressed(_ sender: Any){
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "hh:mm a"
        let selectedTime = dateFormatter.string(from: timePicker.date)
        self.delegate?.setSelectedTime(time: selectedTime)
        self.dismiss(animated: true, completion: nil)
        
    }
    
    //MARK: - Helping Funcitons
    private func initDatePicker(){
        timePicker.datePickerMode = .time
        timePicker.locale = Locale(identifier: "en_US")
    }
}

//MARK: - Bridge Screen Delegates
extension TimePickerPopup : BridgeScreensDelegate {
    func didSetDelegates(_ delegate: Any) {
        self.delegate = delegate as? TimePickerDelegates
    }
}
