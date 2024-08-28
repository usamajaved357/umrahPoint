//
//  WelcomeVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 03/03/2024.
//

import UIKit

class WelcomeVC: UIViewController {

    //MARK: - Variables
    
    //MARK: - IBOutlets
    @IBOutlet weak var selectPackageButton: UIButton!{
        didSet {
            selectPackageButton.layer.cornerRadius = 10
            selectPackageButton.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var customPackageButton: UIButton! {
        didSet {
            customPackageButton.layer.cornerRadius = 10
            customPackageButton.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var loginButtonOutlet: UIButton!{
        didSet{
            loginButtonOutlet.underline()
        }
    }
    @IBOutlet weak var bottomView: UIView!
    
    
    //MARK: - View Life cycles
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.navigationBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.navigationController?.navigationBar.isHidden = false
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        bottomView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - IBActions
    @IBAction func selectPackageButtonPressed(_ sender: Any){
        directToUmrahPackagesScreen()
    }
    
    @IBAction func customPackageButtonPressed(_ sender: Any){
        directTowardsCustomUmrahPackagesScreen()
    }
    
    @IBAction func loginButtonPressed(_ sender: Any){
        directToLoginScreen()
    }
    
    
    //MARK: - Helping Functions
    private func directToLoginScreen(){
        let storyboard = Storyboards.STARTUP
        let loginVC = storyboard.instantiateViewController(withIdentifier: Identifiers.Screens.LOGIN_SCREEN)
        self.navigationController?.pushViewController(loginVC, animated: true)
    }
    
    private func directToUmrahPackagesScreen(){
        let storyboard = Storyboards.MAIN
        let umrahPackageVC = storyboard.instantiateViewController(withIdentifier: Identifiers.Screens.UMRAH_PACKAGES_SCREEN)
        self.navigationController?.pushViewController(umrahPackageVC, animated: true)
    }
    
    private func directTowardsCustomUmrahPackagesScreen(){
        let storyboard = Storyboards.MAIN
        let vc = storyboard.instantiateViewController(withIdentifier: Identifiers.Screens.CUSTOM_UMRAH_PACKAGES_SCREEN)
        self.navigationController?.pushViewController(vc, animated: true)
    }
}
