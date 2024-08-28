//
//  ProgressView.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 28/04/2024.
//

import Foundation
import UIKit

class ProgressView {
    
    static let shared = ProgressView()
    private let activityIndicator: UIActivityIndicatorView
    
    private init(){
        activityIndicator = UIActivityIndicatorView(style: .large)
        activityIndicator.color = ColorConstants.BLUE_BACKGROUND
        activityIndicator.layer.cornerRadius = 8
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
    }
    
    func startAnimating(in view: UIView, topSpacing: CGFloat = 150){
        DispatchQueue.main.async {
            view.addSubview(self.activityIndicator)
            NSLayoutConstraint.activate([
                self.activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                self.activityIndicator.topAnchor.constraint(equalTo: view.topAnchor, constant: topSpacing)
            ])
            self.activityIndicator.startAnimating()
            self.activityIndicator.isHidden = false
        }
    }
    
    func stopAnimating(){
        DispatchQueue.main.async {
            // Stop animating and hide the activity indicator
            self.activityIndicator.stopAnimating()
            self.activityIndicator.isHidden = true
        }
    }
}
