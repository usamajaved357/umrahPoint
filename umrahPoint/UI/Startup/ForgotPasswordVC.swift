//
//  ForgotPasswordVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 05/03/2024.
//

import UIKit

class ForgotPasswordVC: UIViewController {

    //MARK: - Variables
    
    //MARK: - IBOutlets
    @IBOutlet weak var submitButtonOutlet: UIButton!{
        didSet{
            submitButtonOutlet.layer.cornerRadius = 10
            submitButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var closeButtonOutlet: UIButton!{
        didSet{
            closeButtonOutlet.layer.cornerRadius = 10
            closeButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var emailSentView: UIView!{
        didSet{
            emailSentView.layer.cornerRadius = 70
            emailSentView.layer.masksToBounds = true
        }
    }
    
    @IBOutlet weak var emailView: UIView!{
        didSet{
            emailView.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    
    @IBOutlet weak var emailLabel: UILabel!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var bubblesImageView: UIImageView!
    @IBOutlet weak var logoImageView: UIImageView!
    @IBOutlet weak var forgotPasswordLabel: UILabel!
    @IBOutlet weak var emailImageView: UIImageView!
    @IBOutlet weak var dontWorryLabel: UILabel!
    @IBOutlet weak var backButtonOutlet: UIButton!
    
    //MARK: - View Life cycles
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = false
    }

    //MARK: - IBActions
    @IBAction func submitButtonPressed(_ sender: Any){
        submitButtonPressed()
    }
    
    @IBAction func closeButtonPressed(_ sender: Any){
        closeButtonPressed()
    }
    
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    
    //MARK: - Helper Functions
    private func submitButtonPressed(){
        do {
            try validateTextFields()
        } catch {
            let errorMessage = error as? Errors
            self.showToast(message: errorMessage?.localizedErrors ?? "", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
        }
    }
    
    private func validateTextFields() throws {
        guard let email = emailTextField.text else {
            throw Errors.allFieldsAreRequired
        }
        if email == ""{
            throw Errors.emptyUsernameField
        }
        ProgressView.shared.startAnimating(in: self.view)
        hideAllWidgets()
        let data = ResetPasswordData(email: email, userType: StringConstants.USER)
        networkCallForgetPassword(with: data)
    }
    
    private func closeButtonPressed(){
        ///Hide emailSentView
        emailSentView.fadeOut()
        self.navigationController?.popViewController(animated: true)
    }
    
    private func hideAllWidgets(){
        bubblesImageView.isHidden = true
        logoImageView.isHidden = true
        backButtonOutlet.isHidden = true
        forgotPasswordLabel.isHidden = true
        dontWorryLabel.isHidden = true
        emailLabel.isHidden = true
        emailView.isHidden = true
        submitButtonOutlet.isHidden = true
    }
    
    private func showEmailSentView(){
        self.bubblesImageView.isHidden = false
        self.logoImageView.isHidden = false
        self.backButtonOutlet.isHidden = false
        self.forgotPasswordLabel.isHidden = false
        self.emailSentView.isHidden = false
    }
}

//MARK: - API Manager
extension ForgotPasswordVC {
    private func networkCallForgetPassword(with data : ResetPasswordData){
        DataManager.shared.resetPassword(data: data){(results: Result<ResetPassword, ApiError>) in
            ProgressView.shared.stopAnimating()
            switch results {
            case .success(let response):
                if let success = response.success, success{
                    ///show emailSentView
                    self.showEmailSentView()
                } else {
                    self.showToast(message: response.message ?? "", font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                    self.showEmailSentView()
                }
            case .failure(let failure):
                self.showToast(message: failure.message, font: Fonts.ROBOTO_REGULAR_12 ?? .systemFont(ofSize: 12))
                self.showEmailSentView()
            }
        }
    }
}
