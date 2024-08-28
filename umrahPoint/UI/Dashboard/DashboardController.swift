//
//  ViewController.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 02/03/2024.
//

import UIKit
import SideMenu

class DashboardController: UIViewController {

    //MARK: - Variables
    
    //MARK: - IBOutlets
    @IBOutlet weak var umrahPackagesButtonOutlet: UIButton!{
        didSet{
            umrahPackagesButtonOutlet.layer.cornerRadius = 10
            umrahPackagesButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var customizeUmrahButtonOutlet: UIButton!{
        didSet{
            customizeUmrahButtonOutlet.layer.cornerRadius = 10
            customizeUmrahButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var profileImageView: UIImageView!{
        didSet{
            profileImageView.circleImageView()
        }
    }
    
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var menuButtonOutlet: UIButton!
    @IBOutlet weak var profileImageIndicator: UIActivityIndicatorView!
    
    
    //MARK: - View Life Cycles
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = false
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        bottomView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - IBActions
    @IBAction func umrahPackagesButtonPressed(_ sender: Any){
        directTowardsUmrahPackagesScreen()
    }
    
    @IBAction func customizeUmrahButtonPressed(_ sender: Any){
        directTowardsCustomUmrahPackagesScreen()
    }
    
    //MARK: - Helper Functions
    private func initViewDidLoad(){
        updateUserProfileImage()
    }
    
    private func directTowardsUmrahPackagesScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.UMRAH_PACKAGES_SCREEN)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directTowardsCustomUmrahPackagesScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.CUSTOM_UMRAH_PACKAGES_SCREEN)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func updateUserProfileImage(){
        let photo = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_PROFILE) ?? ""
        profileImageView.loadImage(imageUrl: photo, placeHolderName: StringConstants.PROFILE_IMAGE_ICON_PLACEHOLDER, activiyIndicator: profileImageIndicator)
    }
}
