//
//  SignUpViewController.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 05/03/2024.
//

import UIKit

class SignUpViewController: UIViewController {
    
    //MARK: - Variables
    private var isPasswordVisible : Bool = false
    private var isCitySelected : Bool = false
    private var citiesArray = [String]()
    
    //MARK: - IBOutlets
    @IBOutlet weak var fullNameView: UIView!{
        didSet{
            fullNameView.addBorder(10, ColorConstants.TEXTFIELD_DARK_GRAY)
        }
    }
    @IBOutlet weak var emailView: UIView!{
        didSet{
            emailView.addBorder(10, ColorConstants.TEXTFIELD_DARK_GRAY)
        }
    }
    @IBOutlet weak var phoneNumberView: UIView!{
        didSet{
            phoneNumberView.addBorder(10, ColorConstants.TEXTFIELD_DARK_GRAY)
        }
    }
    @IBOutlet weak var companyNameView: UIView!{
        didSet{
            companyNameView.addBorder(10, ColorConstants.TEXTFIELD_DARK_GRAY)
        }
    }
    @IBOutlet weak var cityNameView: UIView!{
        didSet{
            cityNameView.addBorder(10, ColorConstants.TEXTFIELD_DARK_GRAY)
            let gesture = UITapGestureRecognizer(target: self, action: #selector(cityViewTapped(_:)))
            cityNameView.addGestureRecognizer(gesture)
            cityNameView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var addressView: UIView!{
        didSet{
            addressView.addBorder(10, ColorConstants.TEXTFIELD_DARK_GRAY)
        }
    }
    @IBOutlet weak var passwordView: UIView!{
        didSet{
            passwordView.addBorder(10, ColorConstants.TEXTFIELD_DARK_GRAY)
        }
    }
    @IBOutlet weak var signupButtonOutlet: UIButton!{
        didSet{
            signupButtonOutlet.layer.cornerRadius = 10
            signupButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var loginButtonOutlet: UIButton!
    @IBOutlet weak var dropdownImageView: UIImageView!
    @IBOutlet weak var editImageView: UIImageView!
    @IBOutlet weak var emailImageView: UIImageView!
    @IBOutlet weak var phoneImageView: UIImageView!
    @IBOutlet weak var companyImageView: UIImageView!
    @IBOutlet weak var cityImageView: UIImageView!
    @IBOutlet weak var addressImageView: UIImageView!
    @IBOutlet weak var lockImageView: UIImageView!
    @IBOutlet weak var fullnameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var phoneNumberTextField: UITextField!
    @IBOutlet weak var companyNameTextField: UITextField!
    @IBOutlet weak var cityNameLabel: UILabel!
    @IBOutlet weak var addressTextField: UITextField!
    @IBOutlet weak var passwordTextField: UITextField!
    
    //MARK: - View Life cycles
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
    @IBAction func signupButtonPressed(_ sender: Any) {
        signUpButtonPressed()
    }
    
    @IBAction func loginButtonPressed(_ sender: Any) {
        reDirectToLoginScreen()
    }
    
    //MARK: - Objective Functions
    @objc private func cityViewTapped(_ sender: UITapGestureRecognizer){
        Utils.setDropdownMenu(options: self.citiesArray, originView: self.view, topAnchorView: cityNameView, height: 300){ result in
            self.cityNameLabel.text = result
            self.isCitySelected = true
        }
    }
    
    //MARK: - Helper Functions
    private func initViewDidLoad(){
        hideKeyboardWhenTappedAround()
        networkCallForCities()
    }
    
    private func reDirectToLoginScreen(){
        self.navigationController?.popViewController(animated: true)
    }
    
    private func reDirectToDashboard(){
        let storyboard = Storyboards.MAIN
        let dashboardVC = storyboard.instantiateViewController(identifier: Identifiers.Screens.DASHBOARD_SCREEN)
        self.navigationController?.pushViewController(dashboardVC, animated: true)
    }
    
    private func signUpButtonPressed(){
        do {
            try validateFields()
        } catch {
            let errorMessage = error as? Errors
            self.showToast(message: errorMessage?.localizedErrors ?? "", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        }
    }
    
    private func validateFields() throws {
        guard
            let email = emailTextField.text,
//            let password = passwordTextField.text,
            let phone = phoneNumberTextField.text,
            let name = fullnameTextField.text,
            let city = cityNameLabel.text,
            let address = addressTextField.text,
            let company = companyNameTextField.text else {
            throw Errors.allFieldsAreRequired
        }
        if email == ""{
            throw Errors.allFieldsAreRequired
        }
        if !Utils.isValidEmail(email){
            throw Errors.incorrectEmailFormat
        }
        if !isCitySelected {
            throw Errors.allFieldsAreRequired
        }
        let data = SignUpData(name: name, email: email, phone: phone, city: city, company: company, address: address)
        networkCallForSignup(for: data)
    }
}

//MARK: - API Manager
extension SignUpViewController {
    private func networkCallForCities(){
        DataManager.shared.getCities {(result: Result<Cities,ApiError>) in
            switch result {
            case .success(let success):
                if let data = success.data {
                    if let cities = data.cities {
                        for city in cities {
                            let name = city.name ?? ""
                            self.citiesArray.append(name)
                        }
                    }
                }
            case .failure(let failure):
                print("Error with statusCode \(failure.statusCode) And message \(failure.message)")
            }
        }
    }
    private func networkCallForSignup(for data : SignUpData){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.signUp(data: data){(result: Result<SignUp,ApiError>) in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let success):
                if let status = success.success, status {
                    self.reDirectToDashboard()
                } else {
                    self.showToast(message: success.message ?? "", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                }
            case .failure(let failure):
                self.showToast(message: failure.localizedDescription, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
            }
        }
    }
}
