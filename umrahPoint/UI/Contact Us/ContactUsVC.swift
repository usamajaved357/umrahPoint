//
//  ContactUsVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 27/03/2024.
//

import UIKit

class ContactUsVC: UIViewController {
    
    //MARK: - Variables
    private var contactDetails : ContactsData?

    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var whatsappView: UIView!{
        didSet{
            whatsappView.layer.cornerRadius = 5
            whatsappView.layer.masksToBounds = true
            let gesture = UITapGestureRecognizer(target: self, action: #selector(whatsappViewTapped(_:)))
            whatsappView.addGestureRecognizer(gesture)
            whatsappView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var liveChatView: UIView!{
        didSet{
            liveChatView.layer.cornerRadius = 5
            liveChatView.layer.masksToBounds = true
            let gesture = UITapGestureRecognizer(target: self, action: #selector(liveChatViewTapped(_:)))
            liveChatView.addGestureRecognizer(gesture)
            liveChatView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var callUsView: UIView!{
        didSet{
            callUsView.layer.cornerRadius = 5
            callUsView.layer.masksToBounds = true
            let gesture = UITapGestureRecognizer(target: self, action: #selector(callUsViewTapped(_:)))
            callUsView.addGestureRecognizer(gesture)
            callUsView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var youtubeImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(youtubeImageViewTapped(_:)))
            youtubeImageView.addGestureRecognizer(gesture)
            youtubeImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var facebookImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(facebookImageViewTapped(_:)))
            facebookImageView.addGestureRecognizer(gesture)
            facebookImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var tiktokImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(tiktokImageViewTapped(_:)))
            tiktokImageView.addGestureRecognizer(gesture)
            tiktokImageView.isUserInteractionEnabled = true
        }
    }
    @IBOutlet weak var instagramImageView: UIImageView!{
        didSet{
            let gesture = UITapGestureRecognizer(target: self, action: #selector(instagramImageViewTapped(_:)))
            instagramImageView.addGestureRecognizer(gesture)
            instagramImageView.isUserInteractionEnabled = true
        }
    }
    
    //MARK: - View Life Span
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
    
    override func viewDidLayoutSubviews(){
        super.viewDidLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - Objective Functions
    @objc private func youtubeImageViewTapped(_ sender: UITapGestureRecognizer){
        let url = contactDetails?.youtubeURL ?? ""
        let youtubeURL = URL(string: url)!
        let youtubeWebURL = URL(string: url)!
        if UIApplication.shared.canOpenURL(youtubeURL){
            ///Open in YouTube app
            UIApplication.shared.open(youtubeURL, options: [:], completionHandler: nil)
        } else {
            ///Open in Safari
            UIApplication.shared.open(youtubeWebURL, options: [:], completionHandler: nil)
        }
    }
    
    @objc private func whatsappViewTapped(_ sender: UITapGestureRecognizer){
        let baseURL = Constants.whatsapp
        let companyNumber = contactDetails?.companyNumberD ?? ""
        let urlWhatsapp = baseURL + companyNumber
        if let urlString = urlWhatsapp.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed), let whatsappURL = URL(string: urlString){
            if UIApplication.shared.canOpenURL(whatsappURL){
                ///Open in WhatsApp
                UIApplication.shared.open(whatsappURL, options: [:], completionHandler: nil)
            } else {
                ///WhatsApp is not installed, show an alert
                let alert = UIAlertController(title: ErrorStrings.ERROR, message: ErrorStrings.WHATSAPP_NOT_INSTALLED, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: ErrorStrings.OK, style: .default, handler: nil))
                self.present(alert, animated: true, completion: nil)
            }
        }
    }
    
    @objc private func callUsViewTapped(_ sender: UITapGestureRecognizer){
        let companyNumber = contactDetails?.companyNumberD ?? ""
        let baseURL = Constants.call + companyNumber
        if let phoneURL = URL(string: baseURL){
            if UIApplication.shared.canOpenURL(phoneURL){
                ///Open the phone dialer with the number pre-filled
                UIApplication.shared.open(phoneURL, options: [:], completionHandler: nil)
            } else {
                ///Show an alert if the phone dialer cannot be opened
                let alert = UIAlertController(title: ErrorStrings.ERROR, message: ErrorStrings.PHONE_CALL_NOT_INITIATED, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: ErrorStrings.OK, style: .default, handler: nil))
                self.present(alert, animated: true, completion: nil)
            }
        }
    }
    
    @objc private func facebookImageViewTapped(_ sender: UITapGestureRecognizer){
        guard let webURLString = contactDetails?.facebookURL,
              let webURL = URL(string: webURLString) else {
            return
        }
        ///Open the URL in Safari
        UIApplication.shared.open(webURL, options: [:], completionHandler: nil)
    }
    
    @objc private func instagramImageViewTapped(_ sender: UITapGestureRecognizer){
        let appURLString = Constants.instagram + Constants.username
        let webURLString = contactDetails?.instagramURL ?? ""
        if let appURL = URL(string: appURLString){
            if UIApplication.shared.canOpenURL(appURL){
                ///Open in Instagram app
                UIApplication.shared.open(appURL, options: [:], completionHandler: nil)
            } else if let webURL = URL(string: webURLString){
                ///Fallback to opening in Safari
                UIApplication.shared.open(webURL, options: [:], completionHandler: nil)
            }
        }
    }
    
    @objc private func tiktokImageViewTapped(_ sender: UITapGestureRecognizer){
        let tiktokURLString = contactDetails?.ticktokURL ?? ""
        let appURLString = Constants.tiktok + Constants.username
        if let appURL = URL(string: appURLString), UIApplication.shared.canOpenURL(appURL){
            /// Open in TikTok app
            UIApplication.shared.open(appURL, options: [:], completionHandler: nil)
        } else if let webURL = URL(string: tiktokURLString){
            /// Fallback to opening in Safari
            UIApplication.shared.open(webURL, options: [:], completionHandler: nil)
        }
    }
    
    @objc private func liveChatViewTapped(_ sender: UITapGestureRecognizer){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.LIVE_CHAT_SCREEN) as! LiveChatVC
        vc.didSetChat(for: contactDetails?.liveChatLink)
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        networkCallGetContactDetails()
    }
}

//MARK: - API Manager
extension ContactUsVC {
    private func networkCallGetContactDetails(){
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getContactDetails { result in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success {
                    if let data = response.data {
                        self.contactDetails = data
                    }
                } else {
                    let message = response.message ?? ""
                    print(message)
                }
            case .failure(let failure):
                let message = self.didGetError(with: failure)
                print(message)
            }
        }
    }
}
