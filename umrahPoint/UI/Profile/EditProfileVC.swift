//
//  EditProfileVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 10/03/2024.
//

import UIKit

class EditProfileVC: UIViewController {
    
    //MARK: - Variables
    private var imageBase64 : String?
    
    //MARK: - IBOutlets
    @IBOutlet weak var nameView: UIView!{
        didSet{
            nameView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    @IBOutlet weak var emailView: UIView!{
        didSet{
            emailView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    @IBOutlet weak var phoneView: UIView!{
        didSet{
            phoneView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    @IBOutlet weak var cnicView: UIView!{
        didSet{
            cnicView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    @IBOutlet weak var cityView: UIView!{
        didSet{
            cityView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    @IBOutlet weak var changePasswordView: UIView!{
        didSet{
            changePasswordView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    
    @IBOutlet weak var changePasswordButtonOutlet: UIButton!{
        didSet{
            changePasswordButtonOutlet.underline()
        }
    }
    @IBOutlet weak var cameraImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(openCameraScreen(_:)))
            cameraImageView.addGestureRecognizer(gesture)
            cameraImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var saveChangingsButtonOutlet: UIButton!{
        didSet{
            saveChangingsButtonOutlet.layer.cornerRadius = 10
            saveChangingsButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var userIconImageView: UIImageView!{
        didSet{
            userIconImageView.circleImageView()
        }
    }
    @IBOutlet weak var userProfileImageView: UIImageView!{
        didSet{
            userProfileImageView.circleImageView()
        }
    }
    @IBOutlet weak var nameTextField: UITextField!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var mailImageView: UIImageView!
    @IBOutlet weak var phoneTextField: UITextField!
    @IBOutlet weak var phoneIconImageView: UIImageView!
    @IBOutlet weak var cnicTextField: UITextField!
    @IBOutlet weak var cardIconImageView: UIImageView!
    @IBOutlet weak var cityTextField: UITextField!
    @IBOutlet weak var cityIconImageView: UIImageView!
    @IBOutlet weak var profileImageIndicator: UIActivityIndicatorView!
    
    //MARK: - View Life span
    override func viewDidLoad() {
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.navigationBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.navigationController?.navigationBar.isHidden = false 
    }
    
    override func viewWillLayoutSubviews() {
        super.viewWillLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }

    //MARK: - IBActions
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func saveChangesButtonPressed(_ sender: Any){
        saveChangesButtonPressed()
    }
    
    @IBAction func changePasswordButtonPressed(_ sender: Any){
        directToChangePasswordScreen()
    }
    
    
    //MARK: - Helping Functions
    @objc private func openCameraScreen(_ sender: UITapGestureRecognizer){
        directToUploadDocumentsScreen()
    }
    
    private func initViewDidLoad(){
        updateUserProfileImage()
    }
    
    private func directToChangePasswordScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.CHANGE_PASSWORD_SCREEN)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func directToUploadDocumentsScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.CAMERA_AND_GALLERY_SCREEN) as! UploadDocumentsVC
        vc.didSetDelegates(self)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func saveChangesButtonPressed(){
        let name = nameTextField.text
        let email = emailTextField.text
        let phone = phoneTextField.text
        let cnic = cnicTextField.text
        let city = cityTextField.text
        let photo = self.imageBase64
        let data = EditProfile(type: Constants.Parameters.profile, name: name, email: email, phone: phone, city: city, photo: photo, oldPassword: nil, password: nil, cnic: cnic)
        networkCallForUpdateProfile(with: data)
    }
    
    private func updateUserProfileImage(){
        let photo = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_PROFILE) ?? ""
        userIconImageView.loadImage(imageUrl: photo, placeHolderName: StringConstants.PROFILE_IMAGE_ICON_PLACEHOLDER, activiyIndicator: profileImageIndicator)
        userProfileImageView.loadImage(imageUrl: photo, placeHolderName: StringConstants.PROFILE_IMAGE_PLACEHOLDER, activiyIndicator: profileImageIndicator)
    }
}

//MARK: - API Manager
extension EditProfileVC {
    private func networkCallForUpdateProfile(with data: EditProfile){
        DataManager.shared.updateProfile(data: data){(results: Result<UpdateProfile, ApiError>) in
            switch results {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        let photo = data.profile?.photo ?? ""
                        let name = data.profile?.name ?? ""
                        let email = data.profile?.email ?? ""
                        let phone = data.profile?.phone ?? ""
                        let city = data.profile?.city ?? ""
                        UserDefaults.standard.setValue(photo, forKey: UserdefaultKeys.USER_PROFILE)
                        UserDefaults.standard.setValue(name, forKey: UserdefaultKeys.USER_NAME)
                        UserDefaults.standard.setValue(email, forKey: UserdefaultKeys.USER_EMAIL)
                        UserDefaults.standard.setValue(phone, forKey: UserdefaultKeys.USER_PHONE)
                        UserDefaults.standard.setValue(city, forKey: UserdefaultKeys.USER_CITY)
                        UserDefaults.standard.synchronize()
                        self.navigationController?.popViewController(animated: true)
                    }
                } else {
                    self.showToast(message: response.message ?? "Something went Wrong!", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                    self.sessionOut()
                }
            case .failure(let failure):
                print("Error! with status code \(failure.statusCode) & message \(failure.message)")
            }
        }
    }
}

//MARK: - UploadDocumentsScreen Delegates
extension EditProfileVC : UploadDocumentsScreenDelegates {
    func setCameraImage(for imageBase64: String){
        self.imageBase64 = imageBase64
    }
    
    func setGalleryImage(for imageBase64: String){
        
    }
    
    func setDocumentFromFiles(for file: String){
        
    }
}
