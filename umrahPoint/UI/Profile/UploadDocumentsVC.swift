//
//  CameraAndGalleryVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 10/03/2024.
//

import UIKit

class UploadDocumentsVC: UIViewController {
    
    //MARK: - Variables
    private var delegate : UploadDocumentsScreenDelegates?
    
    //MARK: - IBOutlets
    @IBOutlet weak var backButtonOutlet: UIButton!
    @IBOutlet weak var profileImageIndicator : UIActivityIndicatorView!
    @IBOutlet weak var profileImageView: UIImageView!{
        didSet{
            profileImageView.circleImageView()
        }
    }
    @IBOutlet weak var cameraView: UIView!{
        didSet{
            cameraView.layer.cornerRadius = 10
            cameraView.layer.masksToBounds = true
            let gesture = UITapGestureRecognizer(target: self, action: #selector(openCamera(_:)))
            cameraView.addGestureRecognizer(gesture)
            cameraView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var galleryView: UIView!{
        didSet{
            galleryView.addRadiusAndShadow(10)
            let gesture = UITapGestureRecognizer(target: self, action: #selector(openGallery(_:)))
            galleryView.addGestureRecognizer(gesture)
            galleryView.isUserInteractionEnabled = true
        }
    }
    
    //MARK: - View Life Span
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

    
    //MARK: - IBActions
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    //MARK: - Objective Functions
    @objc private func openCamera(_ sender: UITapGestureRecognizer){
        openCameraButtonPressed()
    }
    
    @objc private func openGallery(_ sender: UITapGestureRecognizer){
        openGalleryOrFileManager()
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        updateUserProfileImage()
    }
    
    
    private func openCameraButtonPressed(){
        AttachmentHandler.shared.openCamera(from: self)
        AttachmentHandler.shared.dataPickedBlock = { base64String in
            if let base64String = base64String {
                let decodedImage = base64String.convertBase64StringToImage()
                self.profileImageView.image = decodedImage
                self.delegate?.setCameraImage(for: base64String)
            } else {
                print("Error While finding a file")
            }
        }
    }
    
    private func openGalleryOrFileManager(){
        AttachmentHandler.shared.showAlertForFileSelection(from: self)
        AttachmentHandler.shared.dataPickedBlock = { base64String in
            if let base64String = base64String {
                let decodedImage = base64String.convertBase64StringToImage()
                self.profileImageView.image = decodedImage
                self.delegate?.setCameraImage(for: base64String)
            } else {
                print("Error While finding a file")
            }
        }
    }
    
    private func updateUserProfileImage(){
        let photo = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_PROFILE) ?? ""
        profileImageView.loadImage(imageUrl: photo, placeHolderName: StringConstants.PROFILE_IMAGE_PLACEHOLDER, activiyIndicator: profileImageIndicator)
    }
}

//MARK: - ScreenBridgeDelegates
extension UploadDocumentsVC : BridgeScreensDelegate {
    func didSetDelegates(_ delegate: Any){
        self.delegate = delegate as? UploadDocumentsScreenDelegates
    }
}
