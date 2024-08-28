//
//  DatePickerPopup.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 22/05/2024.
//

import UIKit

class DatePickerPopup: UIViewController {
    
    //MARK: - Variables
    private var selectedDate: String?
    private var delegate : DatePickerPopupDelegate?
    private var type: DatePicker?

    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!{
        didSet {
            containerView.layer.cornerRadius = 5
            containerView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var currentYearLabel: UILabel!
    @IBOutlet weak var currentDateLabel: UILabel!
    @IBOutlet weak var datePicker: UIDatePicker!
    @IBOutlet weak var okButtonOutlet: UIButton!
    @IBOutlet weak var cancelButtonOutlet: UIButton!
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    //MARK: - IBActions
    @IBAction func okButtonPressed(_ sender: Any){
        delegate?.didSetSelectedDate(with: self.selectedDate, for: self.type)
        dismiss(animated: true)
    }
    
    @IBAction func cancelButtonPressed(_ sender: Any){
        dismiss(animated: true)
    }
    
    @IBAction func datePickerPressed(_ sender: UIDatePicker){
        updateDateLabel(with: sender.date)
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        fetchCurrentDate()
        initDatePicker()
    }
    
    private func fetchCurrentDate(){
        let date = Date()
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "E, dd MMM"
        let currentDate = dateFormatter.string(from: date)
        let yearFormatter = DateFormatter()
        yearFormatter.dateFormat = "yyyy"
        let year = yearFormatter.string(from: date)
        currentYearLabel.text = year
        currentDateLabel.text = currentDate
    }
    
    private func initDatePicker(){
        datePicker.datePickerMode = .date
        datePicker.preferredDatePickerStyle = .inline
        datePicker.minimumDate = Date()
        datePicker.reloadInputViews()
        updateDateLabel(with: datePicker.date)
    }
    
    private func updateDateLabel(with date: Date){
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        let formattedDate = dateFormatter.string(from: date)
        self.selectedDate = formattedDate
    }
}

//MARK: - Bridge Delegates
extension DatePickerPopup : DatePickerPopupDatasource {
    func didSetDelegates(with delegate: DatePickerPopupDelegate?, type: DatePicker?){
        self.delegate = delegate
        self.type = type
    }
}
