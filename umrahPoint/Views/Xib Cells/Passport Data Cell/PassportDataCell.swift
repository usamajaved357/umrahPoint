//
//  PassportDataCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 16/05/2024.
//

import UIKit

class PassportDataCell: UITableViewCell {
    
    private var delegate : PassportDataCellDelegate?
    private var vc : UIViewController?
    private var indexPath: IndexPath?
    private var person : String?

    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.addRadiusAndShadow(5)
        }
    }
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
    @IBOutlet weak var phoneView: UIView!{
        didSet{
            phoneView.addBorder(10, ColorConstants.TEXTFIELD_DARK_GRAY)
        }
    }
    @IBOutlet weak var passportView: UIView!{
        didSet{
            passportView.addBorder(10, ColorConstants.TEXTFIELD_DARK_GRAY)
        }
    }
    @IBOutlet weak var chooseFileButtonOutlet: UIButton!{
        didSet{
            chooseFileButtonOutlet.layer.cornerRadius = 5
            chooseFileButtonOutlet.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var personLabel: UILabel!
    @IBOutlet weak var fullNameTextField: UITextField!
    @IBOutlet weak var emailTextField: UITextField!
    @IBOutlet weak var phoneTextField: UITextField!
    @IBOutlet weak var checkmarkImageView: UIImageView!
    
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        checkmarkImageView.isHidden = true
    }
    
    //MARK: - IBActions
    @IBAction func chooseFileButtonPressed(_ sender: Any){
        do {
            try validateTextFields()
        } catch {
            let error = error as? Errors
            delegate?.didFindError(with: error)
        }
    }
    
    //MARK: - Helping Functions
    func didSetData(for person:Int){
        self.personLabel.text = StringConstants.PERSON_WITH_ + person.toString()
    }
    
    private func validateTextFields() throws {
        guard let username = fullNameTextField.text else {
            throw Errors.passportName
        }
        guard let email = emailTextField.text else {
            throw Errors.emptyUsernameField
        }
        guard let phoneNumber = phoneTextField.text else {
            throw Errors.passportPhone
        }
        if username == "" {
            throw Errors.passportName
        }
        if email == "" {
            throw Errors.emptyUsernameField
        }
        if phoneNumber == "" {
            throw Errors.passportPhone
        }
        if !Utils.isValidEmail(email){
            throw Errors.incorrectEmailFormat
        }
        if !Utils.isValidPhoneNumber(phoneNumber){
            throw Errors.incorrectPhoneNumberFormat
        }
        UserDefaults.standard.setValue(username, forKey: UserdefaultKeys.PASSPORT_USERNAME)
        UserDefaults.standard.setValue(phoneNumber, forKey: UserdefaultKeys.PASSPORT_PHONE)
        UserDefaults.standard.setValue(email, forKey: UserdefaultKeys.PASSPORT_EMAIL)
        UserDefaults.standard.synchronize()
        didAlertOpenGalleryAndCamera()
    }
    
    private func didAlertOpenGalleryAndCamera(){
        let alertController = UIAlertController(title: nil, message: nil, preferredStyle: .actionSheet)
        let galleryAction = UIAlertAction(title: StringConstants.CHOOSE_FROM_GALLERY, style: .default) { _ in
            self.presentImagePicker(sourceType: .photoLibrary)
        }
        let cameraAction = UIAlertAction(title: StringConstants.TAKE_PHOTO, style: .default){ _ in
            self.presentImagePicker(sourceType: .camera)
        }
        let cancelAction = UIAlertAction(title: StringConstants.CANCEL, style: .cancel, handler: nil)
        alertController.addAction(galleryAction)
        alertController.addAction(cameraAction)
        alertController.addAction(cancelAction)
        vc?.present(alertController, animated: true, completion: nil)
    }
    
    private func presentImagePicker(sourceType: UIImagePickerController.SourceType){
        let imagePicker = UIImagePickerController()
        imagePicker.delegate = self
        imagePicker.sourceType = sourceType
        vc?.present(imagePicker, animated: true, completion: nil)
    }
}

//MARK: - BridgeCellDelegates
extension PassportDataCell : PassportDataCellDataSource {
    func didSetDelegates(for delegate: Any, indexPath indexpath: IndexPath?, person: Int?){
        self.delegate = delegate as? PassportDataCellDelegate
        self.vc = delegate as? UIViewController
        self.indexPath = indexpath
        self.person = person?.toString()
    }
}

//MARK: - ImagePicker Delegates
extension PassportDataCell: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]){
        if let pickedImage = info[.originalImage] as? UIImage {
            let targetSize = CGSize(width: 800, height: 800)
            let resizedImage = pickedImage.resized(to: targetSize)
            let imageData = resizedImage?.jpegData(compressionQuality: 0.5)
            let base64String = imageData?.base64EncodedString()
            if let base64String = base64String {
                print("Base64 String Length: \(base64String.count)")
            }
            self.checkmarkImageView.isHidden = false
            let email = UserDefaults.standard.string(forKey: UserdefaultKeys.PASSPORT_EMAIL)
            let name = UserDefaults.standard.string(forKey: UserdefaultKeys.PASSPORT_USERNAME)
            let phone = UserDefaults.standard.string(forKey: UserdefaultKeys.PASSPORT_PHONE)
            let passport = Passport(name: name, image: base64String, email: email, phone: phone)
            delegate?.didTapChooseFile(for: passport, for: "Person-\(self.person ?? "1")")
        }
        picker.dismiss(animated: true, completion: nil)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true, completion: nil)
    }
}
