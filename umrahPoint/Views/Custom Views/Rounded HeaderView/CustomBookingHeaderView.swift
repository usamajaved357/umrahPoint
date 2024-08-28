//
//  CustomBookingHeaderView.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 16/04/2024.
//

import Foundation
import UIKit

import UIKit

import UIKit

class CustomBookingHeaderView: UIView {
    
    var isStatusEnabled : Bool
    let numberLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .white
        label.font = Fonts.ROBOTO_BOLD_18
        return label
    }()
    
    let serviceNameLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .white
        label.font = Fonts.ROBOTO_BOLD_18
        return label
    }()
    
    let statusView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        view.backgroundColor = .white
        return view
    }()
    
    let statusLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = ColorConstants.BLUE_BACKGROUND
        label.font = Fonts.ROBOTO_BOLD_14
        return label
    }()
    
    init(width: CGFloat, height: CGFloat, numberLabelText: String, serviceNameLabelText: String, statusLabelText: String, isStatusEnabled: Bool){
        self.isStatusEnabled = isStatusEnabled
        super.init(frame: CGRect(x: 0, y: 0, width: width, height: height))
        addSubview(numberLabel)
        addSubview(serviceNameLabel)
        addSubview(statusView)
        statusView.addSubview(statusLabel)
        numberLabel.text = numberLabelText
        serviceNameLabel.text = serviceNameLabelText
        statusLabel.text = statusLabelText
        NSLayoutConstraint.activate([
            numberLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            numberLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            serviceNameLabel.leadingAnchor.constraint(equalTo: numberLabel.trailingAnchor, constant: 10),
            serviceNameLabel.centerYAnchor.constraint(equalTo: numberLabel.centerYAnchor),
            statusView.topAnchor.constraint(equalTo: topAnchor, constant: 5),
            statusView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -5),
            statusView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            statusLabel.centerXAnchor.constraint(equalTo: statusView.centerXAnchor),
            statusLabel.centerYAnchor.constraint(equalTo: statusView.centerYAnchor),
            statusView.widthAnchor.constraint(equalToConstant: 100),
//            statusView.heightAnchor.constraint(equalToConstant: 20) // Adjust the height as needed
        ])
        statusView.isHidden = true
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        statusView.roundCorners(corners: [.topRight], radius: 10)
        self.backgroundColor = ColorConstants.BLUE_BACKGROUND
        self.roundCorners(corners: [.topLeft, .topRight], radius: 10)
        self.statusView.isHidden = isStatusEnabled ? false : true
    }
    
    required init?(coder aDecoder: NSCoder){
        fatalError("init(coder:) has not been implemented")
    }
}

