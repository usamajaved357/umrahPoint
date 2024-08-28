//
//  LiveChatVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 06/06/2024.
//

import UIKit
import WebKit

class LiveChatVC: UIViewController {

    //MARK: - Variables
    private var url: String?
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var webView: WKWebView!
    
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
    
    //MARK: - IBActions
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    //MARK: - Helper Functions
    private func initViewDidLoad(){
        initWebView()
    }
    
    private func initWebView(){
        webView.navigationDelegate = self
        ProgressView.shared.startAnimating(in: self.view, topSpacing: 200)
        if let url = URL(string: url ?? ""){
            let request = URLRequest(url: url)
            webView.load(request)
        }
    }
}

//MARK: - WebView Delegates
extension LiveChatVC : WKNavigationDelegate {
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

//MARK: - LiveChatVC Datasources
extension LiveChatVC : LiveChatScreenDataSource {
    func didSetChat(for url: String?){
        self.url = url
    }
}
