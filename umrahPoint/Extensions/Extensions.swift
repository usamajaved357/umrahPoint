//
//  Extensions.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 03/03/2024.
//

import Foundation
import UIKit
import SDWebImage


//MARK: - Variables
private let imageOptions : SDWebImageOptions = SDWebImageOptions(rawValue: SDWebImageOptions.retryFailed.rawValue | SDWebImageOptions.progressiveLoad.rawValue | SDWebImageOptions.continueInBackground.rawValue |
       SDWebImageOptions.allowInvalidSSLCertificates.rawValue)
private var appDelegate = UIApplication.shared.delegate as? AppDelegate

//MARK: - UIColor Extensions
extension UIColor {
    convenience init(red: Int, green: Int, blue: Int){
        assert(red >= 0 && red <= 255, "Invalid red component")
        assert(green >= 0 && green <= 255, "Invalid green component")
        assert(blue >= 0 && blue <= 255, "Invalid blue component")
        
        self.init(red: CGFloat(red) / 255.0, green: CGFloat(green) / 255.0, blue: CGFloat(blue) / 255.0, alpha: 1.0)
    }
    convenience init(rgb: Int){
        self.init(
            red: (rgb >> 16) & 0xFF,
            green: (rgb >> 8) & 0xFF,
            blue: rgb & 0xFF
        )
    }
}

//MARK: - UIView Extensions
extension UIView {
    func setGradientColor(topColor:CGColor, bottomColor:CGColor){
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [topColor, bottomColor]
        gradientLayer.locations = [0.0, 1.4]
        gradientLayer.frame = self.bounds
        self.layer.insertSublayer(gradientLayer, at:0)
    }
    
    func bindFrameToSuperviewBoundsWithConstraints() {
        translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            topAnchor.constraint(equalTo: superview!.topAnchor),
            bottomAnchor.constraint(equalTo: superview!.bottomAnchor),
            leadingAnchor.constraint(equalTo: superview!.leadingAnchor),
            trailingAnchor.constraint(equalTo: superview!.trailingAnchor)
        ])
    }
    
    func bindFrameToSuperviewBoundsWithAutoResizingMask() {
        translatesAutoresizingMaskIntoConstraints = true
        frame = superview!.bounds
        autoresizingMask = [.flexibleWidth, .flexibleHeight]
    }
    
    func fadeIn(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: @escaping ((Bool) -> Void) = {(finished: Bool) -> Void in }){
        self.alpha = 0.0
        UIView.animate(withDuration: duration, delay: delay, options: UIView.AnimationOptions.curveEaseIn, animations: {
            self.isHidden = false
            self.alpha = 1.0
        }, completion: completion)
    }
    
    func fadeOut(duration: TimeInterval = 0.5, delay: TimeInterval = 0.0, completion: @escaping (Bool) -> Void = {(finished: Bool) -> Void in }){
        self.alpha = 1.0
        UIView.animate(withDuration: duration, delay: delay, options: UIView.AnimationOptions.curveEaseIn, animations: {
            self.alpha = 0.0
        }){(completed) in
            self.isHidden = true
            completion(true)
        }
    }
    
    func addRadiusAndShadow(_ radius : CGFloat){
        self.backgroundColor = .white
        self.layer.shadowRadius = 2
        self.layer.shadowOffset = CGSize(width: 1, height: 1)
        self.layer.shadowOpacity = 1
        self.layer.cornerRadius = radius
        self.translatesAutoresizingMaskIntoConstraints = false
        addShadow(radius)
    }
    
    func addShadow(_ radius:CGFloat){
        let contentsLayer: UIView = {
           let view = UIView()
           view.layer.cornerRadius = radius
           view.layer.masksToBounds = true
           view.translatesAutoresizingMaskIntoConstraints = false
           return view
        }()
        self.insertSubview(contentsLayer, at: 0)
        NSLayoutConstraint.activate([
            ///Constrains your contentsLayer to the cardView
            contentsLayer.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            contentsLayer.centerXAnchor.constraint(equalTo: self.centerXAnchor),
            contentsLayer.heightAnchor.constraint(equalTo: self.heightAnchor),
            contentsLayer.widthAnchor.constraint(equalTo: self.widthAnchor)
        ])
    }
    
    func roundCorners(corners: UIRectCorner, radius: CGFloat){
        let path = UIBezierPath(roundedRect: bounds, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        let mask = CAShapeLayer()
        mask.path = path.cgPath
        layer.mask = mask
    }
    
    func addBorder(_ radius: CGFloat, _ color: UIColor){
        self.layer.cornerRadius = radius
        self.layer.borderColor = color.cgColor
        self.layer.borderWidth = 1
        self.layer.masksToBounds = true
    }
}

//MARK: - UITextField Extensions
extension UITextField {
    func setPadding(left: CGFloat? = nil, right: CGFloat? = nil){
        if let left = left {
            let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: left, height: self.frame.size.height))
            self.leftView = paddingView
            self.leftViewMode = .always
        }
        if let right = right {
            let paddingView = UIView(frame: CGRect(x: 0, y: 0, width: right, height: self.frame.size.height))
            self.rightView = paddingView
            self.rightViewMode = .always
        }
    }
}

//MARK: - UIButton Extensions
extension UIButton {
    func underline(){
        guard let text = self.titleLabel?.text else { return }
        let attributedString = NSMutableAttributedString(string: text)
        //NSAttributedStringKey.foregroundColor : UIColor.blue
        attributedString.addAttribute(NSAttributedString.Key.underlineColor, value: self.titleColor(for: .normal)!, range: NSRange(location: 0, length: text.count))
        attributedString.addAttribute(NSAttributedString.Key.foregroundColor, value: self.titleColor(for: .normal)!, range: NSRange(location: 0, length: text.count))
        attributedString.addAttribute(NSAttributedString.Key.underlineStyle, value: NSUnderlineStyle.single.rawValue, range: NSRange(location: 0, length: text.count))
        self.setAttributedTitle(attributedString, for: .normal)
    }
}


//MARK: - UIViewController Extensions
extension UIViewController {
    func hideKeyboardWhenTappedAround(){
        let tap = UITapGestureRecognizer(target: self, action: #selector(UIViewController.dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    
    func presentAlertView(title: String, message: String){
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alertController.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        self.present(alertController, animated: true, completion: nil)
    }
    
    func showToast(message: String, font: UIFont){
        let toastLabel = UILabel()
        toastLabel.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        toastLabel.textColor = UIColor.white
        toastLabel.font = font
        toastLabel.textAlignment = .center
        toastLabel.text = message
        toastLabel.alpha = 1.0
        toastLabel.numberOfLines = 0
        toastLabel.layer.cornerRadius = 10
        toastLabel.clipsToBounds = true
        let maxSize = CGSize(width: self.view.frame.width * 0.8 - 20, height: CGFloat.greatestFiniteMagnitude) // Subtract padding
        let expectedSize = (message as NSString).boundingRect(with: maxSize, options: .usesLineFragmentOrigin, attributes: [NSAttributedString.Key.font: font], context: nil)
        let toastWidth = expectedSize.width + 20
        let toastHeight = max(expectedSize.height + 20, 35)
        let toastX = (self.view.frame.size.width - toastWidth) / 2
        let toastY = self.view.frame.size.height - toastHeight - 70
        toastLabel.frame = CGRect(x: toastX, y: toastY, width: toastWidth, height: toastHeight)
        self.view.addSubview(toastLabel)
        UIView.animate(withDuration: 4.0, delay: 0.5, options: .curveEaseOut, animations: {
            toastLabel.alpha = 0.0
        }, completion: { (isCompleted) in
            toastLabel.removeFromSuperview()
        })
    }
    
    private func popBackToRootViewController(){
        appDelegate?.navigation.popToRootViewController(animated: true)
    }
    
    func sessionOut(){
        UserDefaults.standard.removeObject(forKey: UserdefaultKeys.ACCESS_TOKEN)
        UserDefaults.standard.removeObject(forKey: UserdefaultKeys.USER_NAME)
        UserDefaults.standard.removeObject(forKey: UserdefaultKeys.USER_PROFILE)
        UserDefaults.standard.synchronize()
        popBackToRootViewController()
    }
    
    func didGetError(with error: ApiError) -> String {
        let statusCode = error.statusCode
        let message = error.message
        let output = "Error while Hitting API with status code \(statusCode) and error message \(message)"
        return output
    }
}

//MARK: - SearchBar Extension
extension UISearchBar {
    func setCenteredPlaceHolder(){
        let textFieldInsideSearchBar = self.value(forKey: "searchField") as? UITextField
        let searchBarWidth = self.frame.width
        let placeholderIconWidth = textFieldInsideSearchBar?.leftView?.frame.width
        let placeHolderWidth = textFieldInsideSearchBar?.attributedPlaceholder?.size().width
        let offsetIconToPlaceholder: CGFloat = 8
        let placeHolderWithIcon = placeholderIconWidth! + offsetIconToPlaceholder
        let offset = UIOffset(horizontal: ((searchBarWidth / 2) - (placeHolderWidth! / 2) - placeHolderWithIcon), vertical: 0)
        self.setPositionAdjustment(offset, for: .search)
    }
}

//MARK: - Notification Observer Extension
extension Notification.Name {
    static let logoutNotification = Notification.Name("logoutNotification")
}

//MARK: - String Extensions
extension String : Displayable {
    func formatPrice(currencySymbol: String = "Rs.") -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = currencySymbol
        guard let price = Double(self) else {
            return "Invalid price"
        }
        let priceNumber = NSNumber(value: price)
        return formatter.string(from: priceNumber) ?? "Invalid price"
    }
    
    func formatPriceWithoutCurrency() -> String {
        let formatter = NumberFormatter()
        formatter.numberStyle = .currency
        formatter.currencySymbol = ""
        guard let price = Double(self) else {
            return "Invalid price"
        }
        let priceNumber = NSNumber(value: price)
        return formatter.string(from: priceNumber) ?? "Invalid price"
    }
    
    func convertBase64StringToImage() -> UIImage? {
        guard let imageData = Data(base64Encoded: self) else {
            print("Invalid base64 string")
            return nil
        }
        guard let image = UIImage(data: imageData) else {
            print("Failed to convert data to image")
            return nil
        }
        return image
    }
    
    func toInt() -> Int? {
        return Int(self)
    }
    
    func displayText() -> String {
        return self
    }
    
    func width(withConstrainedHeight height: CGFloat, font: UIFont) -> CGFloat {
        let constraintRect = CGSize(width: .greatestFiniteMagnitude, height: height)
        let boundingBox = self.boundingRect(with: constraintRect, options: .usesLineFragmentOrigin, attributes: [.font: font], context: nil)
        return ceil(boundingBox.width)
    }
}

//MARK: - Int Extensions
extension Int : Displayable {
    func displayText() -> String {
        return "\(self)"
    }
    
    func toString() -> String {
        return String(self)
    }
}

//MARK: - UIImageView Extensions
extension UIImageView {
    func circleImageView(){
        self.contentMode = .scaleAspectFill
        self.layer.cornerRadius = min(self.frame.width, self.frame.height) / 2
        self.layer.masksToBounds = true
    }
    func loadImage(imageUrl:String,placeHolderName: String,activiyIndicator: UIActivityIndicatorView){
        activiyIndicator.isHidden = false
        activiyIndicator.startAnimating()
        self.sd_setImage(with: URL(string : imageUrl), placeholderImage: UIImage(named: placeHolderName), options: imageOptions){(image, error, type, url) in
            if error != nil {
                self.image = UIImage(named: placeHolderName)
                activiyIndicator.isHidden = true
                activiyIndicator.stopAnimating()
                print(error?.localizedDescription ?? "")
                return
            }
            activiyIndicator.isHidden = true
            activiyIndicator.stopAnimating()
        }
    }
}

//MARK: - UIImage Extensions
extension UIImage {
    func resized(to targetSize: CGSize) -> UIImage? {
        let size = self.size
        let widthRatio  = targetSize.width  / size.width
        let heightRatio = targetSize.height / size.height
        var newSize: CGSize
        if(widthRatio > heightRatio) {
            newSize = CGSize(width: size.width * heightRatio, height: size.height * heightRatio)
        } else {
            newSize = CGSize(width: size.width * widthRatio, height: size.height * widthRatio)
        }
        let rect = CGRect(origin: .zero, size: newSize)
        UIGraphicsBeginImageContextWithOptions(newSize, false, 1.0)
        self.draw(in: rect)
        let newImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return newImage
    }
}
