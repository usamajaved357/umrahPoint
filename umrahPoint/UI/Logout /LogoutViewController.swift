//
//  LogoutViewController.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 21/04/2024.
//

import UIKit

class LogoutViewController: UIViewController {
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        networkCallForLogout()
    }
}

//MARK: - API Manager
extension LogoutViewController {
    private func networkCallForLogout(){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.logout {(results:Result<Logout,ApiError>) in
            ProgressView.shared.stopAnimating()
            switch results {
            case .success(let response):
                if let success = response.success, let message = response.message{
                    if message == StringConstants.UNAUTHENTICATED || success {
                        self.sessionOut()
                    } else {
                        self.sessionOut()
                    }
                }
            case .failure(let failure):
                let message = failure.message
                self.showToast(message: message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
}
