//
//  SplashScreenVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 02/03/2024.
//

import UIKit

class SplashScreenVC: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var progressView: UIProgressView!
    @IBOutlet weak var qiblaImageView: UIImageView!
    
    //MARK: - View Life Cycles
    override func viewDidLoad(){
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = true
        animateAndRedirect()
    }
    
    override func viewWillDisappear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = false
        progressView.layer.sublayers?.forEach {$0.removeAllAnimations()}
    }
    
    //MARK: - Helper Functions
    private func animateAndRedirect(){
        self.progressView.layer.sublayers?.forEach {$0.removeAllAnimations()}
        progressView.setProgress(3.0, animated: true)
        DispatchQueue.main.asyncAfter(deadline: .now() + 3){
            self.progressView.setProgress(0.0, animated: false)
            self.progressView.layer.sublayers?.forEach {$0.removeAllAnimations()}
            self.handleUserSession()
        }
    }
    
    private func directToWelcomeScreen(){
        let vc = Storyboards.STARTUP.instantiateViewController(withIdentifier: Identifiers.Screens.WELCOME_SCREEN)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directToLoginScreen(){
        let vc = Storyboards.STARTUP.instantiateViewController(withIdentifier: Identifiers.Screens.LOGIN_SCREEN)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func reDirectToDashboard(){
        let vc = Storyboards.MAIN.instantiateViewController(identifier: Identifiers.Screens.DASHBOARD_SCREEN)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func handleUserSession(){
        let accessToken = UserDefaults.standard.string(forKey: UserdefaultKeys.ACCESS_TOKEN)
        if accessToken != nil {
            reDirectToDashboard()
        } else {
            directToLoginScreen()
        }
    }
}
