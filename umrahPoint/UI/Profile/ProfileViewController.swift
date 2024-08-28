//
//  ProfileViewController.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 10/03/2024.
//

import UIKit

class ProfileViewController: UIViewController {
    
    private var id : Int?
    
    //MARK: - IBOutlets
    @IBOutlet weak var profileImageIcon: UIImageView!{
        didSet{
            profileImageIcon.circleImageView()
        }
    }
    @IBOutlet weak var nameView: UIView!{
        didSet{
            nameView.layer.cornerRadius = 5
            nameView.layer.borderColor = ColorConstants.TEXTFIELD_LIGHT_GRAY.cgColor
            nameView.layer.borderWidth = 1
            nameView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var emailView: UIView!{
        didSet{
            emailView.layer.cornerRadius = 5
            emailView.layer.borderColor = ColorConstants.TEXTFIELD_LIGHT_GRAY.cgColor
            emailView.layer.borderWidth = 1
            emailView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var phoneView: UIView!{
        didSet{
            phoneView.layer.cornerRadius = 5
            phoneView.layer.borderColor = ColorConstants.TEXTFIELD_LIGHT_GRAY.cgColor
            phoneView.layer.borderWidth = 1
            phoneView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var cnicView: UIView!{
        didSet{
            cnicView.layer.cornerRadius = 5
            cnicView.layer.borderColor = ColorConstants.TEXTFIELD_LIGHT_GRAY.cgColor
            cnicView.layer.borderWidth = 1
            cnicView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var cityView: UIView!{
        didSet{
            cityView.layer.cornerRadius = 5
            cityView.layer.borderColor = ColorConstants.TEXTFIELD_LIGHT_GRAY.cgColor
            cityView.layer.borderWidth = 1
            cityView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var editImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(editProfile(_:)))
            editImageView.addGestureRecognizer(gesture)
            editImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var userProfileImageView: UIImageView!{
        didSet{
            userProfileImageView.circleImageView()
        }
    }
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var profileImageIndicator: UIActivityIndicatorView!
    @IBOutlet weak var userNameLabel: UITextField!
    @IBOutlet weak var userEmailTextField: UITextField!
    @IBOutlet weak var userPhoneTextField: UITextField!
    @IBOutlet weak var userCnicTextField: UITextField!
    @IBOutlet weak var cityTextField: UITextField!
    
    //MARK: - View Life span
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = true
        initViewWillAppear()
    }

    override func viewWillDisappear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = false
    }
    
    override func viewWillLayoutSubviews(){
        super.viewWillLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
       
    }
    
    private func initViewWillAppear(){
        networkCallForProfile()
    }
    
    @objc private func editProfile(_ sender: UITapGestureRecognizer){
        directToEditProfileScreen()
    }
    
    private func directToEditProfileScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.EDIT_PROFILE_SCREEN) as! EditProfileVC
        self.navigationController?.pushViewController(vc, animated: true)
    }
}

//MARK: - API Manager
extension ProfileViewController {
    private func networkCallForProfile(){
        DataManager.shared.showProfile {(results: Result<Profile,ApiError>) in
            switch results {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        if let profile = data.profile {
                            let name = profile.name ?? ""
                            let email = profile.email ?? ""
                            let cnic = profile.cnic ?? "CNIC"
                            let phone = profile.phone ?? ""
                            let city = profile.city ?? ""
                            let photo = profile.photo  ?? ""
                            let id = profile.id ?? 0
                            self.id = id
                            self.userProfileImageView.loadImage(imageUrl: photo, placeHolderName: StringConstants.PROFILE_IMAGE_PLACEHOLDER, activiyIndicator: self.profileImageIndicator)
                            self.profileImageIcon.loadImage(imageUrl: photo, placeHolderName: StringConstants.PROFILE_IMAGE_ICON_PLACEHOLDER, activiyIndicator: self.profileImageIndicator)
                            self.userNameLabel.text = name
                            self.userEmailTextField.text = email
                            self.userCnicTextField.text = cnic
                            self.userPhoneTextField.text = phone
                            self.cityTextField.text = city
                            UserDefaults.standard.setValue(name, forKey: UserdefaultKeys.USER_NAME)
                            UserDefaults.standard.setValue(photo, forKey: UserdefaultKeys.USER_PROFILE)
                            UserDefaults.standard.setValue(email, forKey: UserdefaultKeys.USER_EMAIL)
                            UserDefaults.standard.setValue(phone, forKey: UserdefaultKeys.USER_PHONE)
                            UserDefaults.standard.setValue(city, forKey: UserdefaultKeys.USER_CITY)
                            UserDefaults.standard.synchronize()
                        }
                    }
                } else {
                    self.sessionOut()
                }
            case .failure(let failure):
                print("Error! with status code \(failure.statusCode) & message \(failure.message)")
            }
        }
    }
}
