//
//  CustomTextField.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 04/03/2024.
//

import Foundation
import UIKit

class PaddedLabel: UILabel {
    override var intrinsicContentSize: CGSize {
        CGSize(width: super.intrinsicContentSize.width + 20, height: super.intrinsicContentSize.height)
    }
}

class CustomTextField: UIView {
    convenience init(labelName: String, textField: UITextField) {
        self.init()
        
        let contentView = UIView()
        contentView.backgroundColor = .white
        contentView.layer.borderWidth = 1
        contentView.layer.borderColor = ColorConstants.TEXTFIELD_BORDER_COLOR.cgColor
        contentView.layer.cornerRadius = 10;
        contentView.layer.masksToBounds = true;
        
        contentView.addSubview(textField)
        textField.bindFrameToSuperviewBoundsWithConstraints()
        
        addSubview(contentView)
        contentView.translatesAutoresizingMaskIntoConstraints = false
        contentView.topAnchor.constraint(equalTo: topAnchor).isActive = true
        contentView.rightAnchor.constraint(equalTo: rightAnchor).isActive = true
        contentView.bottomAnchor.constraint(equalTo: bottomAnchor).isActive = true
        contentView.leftAnchor.constraint(equalTo: leftAnchor).isActive = true
        
        let label = PaddedLabel()
        label.text = labelName
        label.backgroundColor = .white
        label.textColor = UIColor.black
        label.font = Fonts.OUTFIT_MEDIUM
        label.textAlignment = .center
        addSubview(label)
        label.translatesAutoresizingMaskIntoConstraints = false
        label.topAnchor.constraint(equalTo: topAnchor, constant: -10).isActive = true
        label.leftAnchor.constraint(equalTo: leftAnchor, constant: 15).isActive = true
    }
}
