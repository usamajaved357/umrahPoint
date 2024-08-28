//
//  ChangePasswordVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 16/03/2024.
//

import UIKit

class ChangePasswordVC: UIViewController {
    
    //MARK: - Variables
    private var isCurrentPasswordVisible = false
    private var isNewPasswordVisible = true
    private var isConfirmPasswordVisible = true

    //MARK: - IBOutlets
    @IBOutlet weak var currentPasswordView: UIView!{
        didSet{
            currentPasswordView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    @IBOutlet weak var newPasswordView: UIView!{
        didSet{
            newPasswordView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    @IBOutlet weak var confirmPasswordView: UIView!{
        didSet{
            confirmPasswordView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    @IBOutlet weak var updatePasswordButtonOutlet: UIButton!{
        didSet{
            updatePasswordButtonOutlet.layer.cornerRadius = 10
            updatePasswordButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var forgotPasswordButtonOutlet: UIButton!{
        didSet{
            forgotPasswordButtonOutlet.underline()
        }
    }
    @IBOutlet weak var secureCurrentPasswordImage: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(currentPasswordVisibility(_:)))
            secureCurrentPasswordImage.addGestureRecognizer(gesture)
            secureCurrentPasswordImage.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var secureNewPasswordImage: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(newPasswordVisibility(_:)))
            secureNewPasswordImage.addGestureRecognizer(gesture)
            secureNewPasswordImage.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var secureConfirmPasswordImage: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(confirmPasswordVisibility(_:)))
            secureConfirmPasswordImage.addGestureRecognizer(gesture)
            secureConfirmPasswordImage.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var profileImageView: UIImageView!{
        didSet{
            profileImageView.circleImageView()
        }
    }
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var currentPasswordTextField: UITextField!
    @IBOutlet weak var newPasswordTextField: UITextField!
    @IBOutlet weak var confirmPasswordTextField: UITextField!
    @IBOutlet weak var profileImageIndicator: UIActivityIndicatorView!
    
    //MARK: - View life Span
    override func viewDidLoad(){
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
    
    @IBAction func updatePasswordButtonPressed(_ sender: Any){
        updatePasswordButtonPressed()
    }
    
    @IBAction func forgotPasswordButtonPressed(_ sender: Any){
        directToForgotPasswordScreen()
    }
    
    //MARK: - Objective Functions
    @objc private func currentPasswordVisibility(_ sender: UITapGestureRecognizer){
        if isCurrentPasswordVisible {
            self.isCurrentPasswordVisible = false
            self.secureCurrentPasswordImage.image = ImageConstants.PASSWORD_PROTECTED
            self.currentPasswordTextField.isSecureTextEntry = true
        } else {
            self.isCurrentPasswordVisible = true
            self.secureCurrentPasswordImage.image = ImageConstants.PASSWORD_UN_PROTECTED
            self.currentPasswordTextField.isSecureTextEntry = false
        }
    }
    
    @objc private func newPasswordVisibility(_ sender: UITapGestureRecognizer){
        if isNewPasswordVisible {
            self.isNewPasswordVisible = false
            self.secureNewPasswordImage.image = ImageConstants.PASSWORD_PROTECTED
            self.newPasswordTextField.isSecureTextEntry = true
        } else {
            self.isNewPasswordVisible = true
            self.secureNewPasswordImage.image = ImageConstants.PASSWORD_UN_PROTECTED
            self.newPasswordTextField.isSecureTextEntry = false
        }
    }
    
    @objc private func confirmPasswordVisibility(_ sender: UITapGestureRecognizer){
        if isConfirmPasswordVisible {
            self.isConfirmPasswordVisible = false
            self.secureConfirmPasswordImage.image = ImageConstants.PASSWORD_PROTECTED
            self.confirmPasswordTextField.isSecureTextEntry = true
        } else {
            self.isConfirmPasswordVisible = true
            self.secureConfirmPasswordImage.image = ImageConstants.PASSWORD_UN_PROTECTED
            self.confirmPasswordTextField.isSecureTextEntry = false
        }
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        updateUserProfileImage()
    }
    
    private func directToForgotPasswordScreen(){
        let vc = Storyboards.STARTUP.instantiateViewController(withIdentifier: Identifiers.Screens.FORGOT_PASSWORD_SCREEN)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    private func updatePasswordButtonPressed(){
        do {
            try validateTextFields()
        } catch {
            let errorMessage = error as? Errors
            self.showToast(message: errorMessage?.localizedErrors ?? "", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        }
    }
    
    private func validateTextFields() throws {
        guard
            let oldPassword = currentPasswordTextField.text,
            let newPassword = newPasswordTextField.text,
            let confirmPassword = confirmPasswordTextField.text
        else {
            throw Errors.allFieldsAreRequired
        }
        if oldPassword == "" || newPassword == "" || confirmPassword == ""{
            throw Errors.allFieldsAreRequired
        }
        
        if newPassword != confirmPassword {
            throw Errors.bothPasswordNotMatched
        }
        
        if oldPassword == confirmPassword {
            throw Errors.oldAndNewPasswordsAreSame
        }
        let data = EditProfile(type: Constants.Parameters.password, name: nil, email: nil, phone: nil, city: nil, photo: nil, oldPassword: oldPassword, password: confirmPassword, cnic: nil)
        networkCallForChangePassword(for: data)
    }
    
    private func updateUserProfileImage(){
        let photo = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_PROFILE) ?? ""
        profileImageView.loadImage(imageUrl: photo, placeHolderName: StringConstants.PROFILE_IMAGE_ICON_PLACEHOLDER, activiyIndicator: profileImageIndicator)
    }
}

//MARK: - API Manager
extension ChangePasswordVC {
    private func networkCallForChangePassword(for data : EditProfile){
        ProgressView.shared.startAnimating(in: self.view, topSpacing: 200)
        DataManager.shared.updateProfile(data: data){(results: Result<UpdateProfile, ApiError>) in
            ProgressView.shared.stopAnimating()
            switch results {
            case .success(let response):
                if let success = response.success, success {
                    self.showToast(message: StringConstants.PASSWORD_CHANGED_SUCCESSFULLY, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                    self.navigationController?.popViewController(animated: true)
                } else {
                    self.showToast(message: response.message ?? "", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                    self.sessionOut()
                }
            case .failure(let failure):
                print("Error! with status code \(failure.statusCode) & message \(failure.message)")
                self.showToast(message: failure.message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
}
