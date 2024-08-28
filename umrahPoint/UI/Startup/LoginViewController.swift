//
//  LoginViewController.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 03/03/2024.
//

import UIKit


class LoginViewController: UIViewController {

    //MARK: - Variables
    private var isPasswordVisible : Bool = false
    
    //MARK: - IBOutlets
    @IBOutlet weak var loginBackgroundView: UIView!
    @IBOutlet weak var usernameTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    @IBOutlet weak var usernameBackgroundView: UIView!{
        didSet{
            usernameBackgroundView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    @IBOutlet weak var passwordBackgroundView: UIView!{
        didSet{
            passwordBackgroundView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    @IBOutlet weak var editImgeView: UIImageView!
    @IBOutlet weak var protectionImageView: UIImageView!{
        didSet {
            let gesture = UITapGestureRecognizer(target: self, action: #selector(passwordVisibility(_:)))
            protectionImageView.addGestureRecognizer(gesture)
            protectionImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var forgotPasswordButton: UIButton!{
        didSet{
            forgotPasswordButton.underline()
        }
    }
    @IBOutlet weak var loginButtonOutlet: UIButton!{
        didSet{
            loginButtonOutlet.layer.cornerRadius = 10
            loginButtonOutlet.layer.masksToBounds = true
        }
    }
    
    @IBOutlet weak var createAccountButton: UIButton!{
        didSet{
            createAccountButton.underline()
        }
    }
    
    
    //MARK: - View Life Cycles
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
        loginBackgroundView.roundCorners(corners: [.topRight, .topLeft], radius: 30)
    }
    
    //MARK: - IBActions
    @IBAction func forgotPasswordButtonPressed(_ sender: Any){
        directToForgotPasswordScreen()
    }
    
    @IBAction func loginButtonPressed(_ sender: Any){
        loginButtonPressed()
    }
    
    @IBAction func createAccountButtonPressed(_ sender: Any){
        directToSignupScreen()
    }
    
    //MARK: - Objc Functions
    @objc func passwordVisibility(_ sender: UITapGestureRecognizer){
        if isPasswordVisible {
            self.isPasswordVisible = false
            self.protectionImageView.image = ImageConstants.PASSWORD_PROTECTED
            self.passwordTextField.isSecureTextEntry = true
        } else {
            self.isPasswordVisible = true
            self.protectionImageView.image = ImageConstants.PASSWORD_UN_PROTECTED
            self.passwordTextField.isSecureTextEntry = false
        }
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        hideKeyboardWhenTappedAround()
    }
    
    private func directToSignupScreen(){
        let storyboard = Storyboards.STARTUP
        let signupVc = storyboard.instantiateViewController(withIdentifier: Identifiers.Screens.SIGNUP_SCREEN)
        self.navigationController?.pushViewController(signupVc, animated: true)
    }
    
    private func directToForgotPasswordScreen(){
        let storyboard = Storyboards.STARTUP
        let forgotPasswordVC = storyboard.instantiateViewController(withIdentifier: Identifiers.Screens.FORGOT_PASSWORD_SCREEN)
        self.navigationController?.pushViewController(forgotPasswordVC, animated: true)
    }
    
    private func validateTextFields() throws {
        guard
            let email = usernameTextField.text,
            let password = passwordTextField.text else {
            throw Errors.allFieldsAreRequired
        }
        if email == ""{
            throw Errors.allFieldsAreRequired
        }
        if password == "" {
            throw Errors.allFieldsAreRequired
        }
        let data = LoginData(email: email, password: password)
        networkCallForLogin(with: data)
    }
    
    private func reDirectToDashboard(){
        let storyboard = Storyboards.MAIN
        let dashboardVC = storyboard.instantiateViewController(identifier: Identifiers.Screens.DASHBOARD_SCREEN)
        self.navigationController?.pushViewController(dashboardVC, animated: true)
    }
    
    private func loginButtonPressed(){
        do {
            try validateTextFields()
        } catch {
            let errorMessage = error as? Errors
            self.showToast(message: errorMessage?.localizedErrors ?? "", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        }
    }
}

//MARK: - API Manager
extension LoginViewController {
    private func networkCallForLogin(with data: LoginData){
        ProgressView.shared.startAnimating(in: self.view, topSpacing: 400)
        DataManager.shared.login(data: data){(result:Result<Login,ApiError>) in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let success):
                if let data = success.data {
                    let token = data.token ?? ""
                    let photo = data.profile?.photo ?? ""
                    let name = data.profile?.name ?? ""
                    let email = data.profile?.email ?? ""
                    let phone = data.profile?.phone ?? ""
                    let city = data.profile?.city ?? ""
                    UserDefaults.standard.setValue(email, forKey: UserdefaultKeys.USER_EMAIL)
                    UserDefaults.standard.setValue(phone, forKey: UserdefaultKeys.USER_PHONE)
                    UserDefaults.standard.setValue(city, forKey: UserdefaultKeys.USER_CITY)
                    UserDefaults.standard.setValue(token, forKey: UserdefaultKeys.ACCESS_TOKEN)
                    UserDefaults.standard.setValue(name, forKey: UserdefaultKeys.USER_NAME)
                    UserDefaults.standard.setValue(photo, forKey: UserdefaultKeys.USER_PROFILE)
                    UserDefaults.standard.synchronize()
                    if let success = success.success, success {
                        self.reDirectToDashboard()
                    }
                }
            case .failure(let failure):
                self.showToast(message: failure.localizedDescription, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
}
