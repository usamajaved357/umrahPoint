//
//  CustomFooterView.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 24/03/2024.
//

import Foundation
import UIKit

class CustomFooterView: UIView {
    
    // MARK: - Properties
    let button: UIButton = {
        let button = UIButton()
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle(StringConstants.VIEW_DETAILED_INVOICE, for: .normal)
        button.backgroundColor = ColorConstants.SEARCH_BAR_YELLOW_COLOR
        button.titleLabel?.font = Fonts.ROBOTO_MEDIUM_20
        button.setTitleColor(.black, for: .normal)
        button.layer.cornerRadius = 10
        button.layer.masksToBounds = true
        return button
    }()
    
    // MARK: - Initializer
    override init(frame: CGRect){
        super.init(frame: frame)
        setupViews()
    }
    
    required init?(coder aDecoder: NSCoder){
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Setup
    private func setupViews(){
        addSubview(button)
        ///Add constraints for the button
        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo: centerXAnchor),
            button.centerYAnchor.constraint(equalTo: centerYAnchor),
            button.widthAnchor.constraint(equalToConstant: 240),
            button.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
}
