//
//  TermsAndConditionsVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 05/06/2024.
//

import UIKit
import WebKit

class TermsAndConditionsVC: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var profileIconImgeView: UIImageView!{
        didSet{
            profileIconImgeView.circleImageView()
        }
    }
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var webView: WKWebView!
    @IBOutlet weak var profileIconIndicator: UIActivityIndicatorView!
    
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
    
    override func viewWillLayoutSubviews(){
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - Helper Functions
    private func initViewDidLoad(){
        initWebView()
        updateProfile()
    }
    
    private func initWebView(){
        webView.navigationDelegate = self
        ProgressView.shared.startAnimating(in: self.view, topSpacing: 200)
        if let url = URL(string: Constants.TERMS_AND_CONDITIONS){
            let request = URLRequest(url: url)
            webView.load(request)
        }
    }
    
    private func updateProfile(){
        let photo = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_PROFILE) ?? ""
        profileIconImgeView.loadImage(imageUrl: photo, placeHolderName: StringConstants.PROFILE_IMAGE_ICON_PLACEHOLDER, activiyIndicator: profileIconIndicator)
    }
}

//MARK: - WebView Delegates
extension TermsAndConditionsVC : WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!){
        ProgressView.shared.stopAnimating()
    }
    
    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error){
        ProgressView.shared.stopAnimating()
    }
    
    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error){
        ProgressView.shared.stopAnimating()
    }
}
