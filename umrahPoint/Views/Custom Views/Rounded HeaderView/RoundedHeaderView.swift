//
//  RoundedHeaderView.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 24/03/2024.
//

import Foundation
import UIKit

class RoundedHeaderView: UIView {
    
    // MARK: - Properties
    let idLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.font = Fonts.ROBOTO_BOLD_14
        label.textColor = .white
        label.text = StringConstants.ID
        return label
    }()
    
    let amountLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.font = Fonts.ROBOTO_BOLD_14
        label.textColor = .white
        label.text = StringConstants.AMOUNT
        return label
    }()
    
    let dateLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        label.font = Fonts.ROBOTO_BOLD_14
        label.textColor = .white
        label.text = StringConstants.DATE
        return label
    }()
    
    // MARK: - Initializer
    override init(frame: CGRect){
        super.init(frame: frame)
        setupViews()
    }
    
    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Setup
    private func setupViews() {
        backgroundColor = ColorConstants.BLUE_BACKGROUND
        ///Add labels to the header view
        addSubview(idLabel)
        addSubview(amountLabel)
        addSubview(dateLabel)
        ///Add constraints
        NSLayoutConstraint.activate([
            idLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 15),
            idLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            amountLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            amountLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            dateLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -15),
            dateLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
    // MARK: - Layout
    override func layoutSubviews() {
        super.layoutSubviews()
        ///Create a mask layer with rounded corners
        let maskLayer = CAShapeLayer()
        maskLayer.path = UIBezierPath(roundedRect: self.bounds, byRoundingCorners: [.topLeft, .topRight], cornerRadii: CGSize(width: 10, height: 10)).cgPath
        layer.mask = maskLayer
    }
}
