//
//  AttachmentHandler.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/05/2024.
//

import Foundation
import UIKit
import MobileCoreServices
import Photos

class AttachmentHandler: NSObject {
    
    //MARK: - Variables
    static let shared = AttachmentHandler()
    fileprivate var currentVC: UIViewController?
    
    //MARK: - Constants
    struct Constants {
        static let camera = "Camera"
        static let photoLibrary = "Photo Library"
        static let file = "File"
        static let alertTitle = "Select Source"
        static let alertMessage = "Choose where to select the file from"
        static let fileManagerOption = "File Manager"
        static let alertForPhotoLibraryMessage = "App does not have access to your photos. To enable access, tap settings and turn on Photo Library Access."
        static let alertForCameraAccessMessage = "App does not have access to your camera. To enable access, tap settings and turn on Camera."
        static let alertLimitedAccessMessage = "Your app has limited access to the photo library. You can grant full access in Settings."
        static let alertForFileAccessMessage = "App does not have access to your files. To enable access, tap Settings and turn on File Access."
        static let settingsBtnTitle = "Settings"
        static let cancelBtnTitle = "Cancel"
        static let limitedAccessTitle = "Limited Photo Library Access"
    }
    
    enum AttachmentType {
        case camera, photoLibrary, file
    }
    
    //MARK: - Internal Properties
    var dataPickedBlock: ((String?) -> Void)?
    
    //MARK: - Gallery And File Manager
    func showAlertForFileSelection(from viewController: UIViewController){
        currentVC = viewController
        let actionSheet = UIAlertController(title: Constants.alertTitle, message: Constants.alertMessage, preferredStyle: .actionSheet)
        let galleryAction = UIAlertAction(title: Constants.photoLibrary, style: .default) { _ in
            self.openPhotoLibrary(from: viewController)
        }
        actionSheet.addAction(galleryAction)
        let fileManagerAction = UIAlertAction(title: Constants.fileManagerOption, style: .default) { _ in
            self.openFileManager(from: viewController)
        }
        actionSheet.addAction(fileManagerAction)
        let cancelAction = UIAlertAction(title: Constants.cancelBtnTitle, style: .cancel, handler: nil)
        actionSheet.addAction(cancelAction)
        if let popoverController = actionSheet.popoverPresentationController {
            popoverController.sourceView = viewController.view
            popoverController.sourceRect = CGRect(x: viewController.view.bounds.midX, y: viewController.view.bounds.midY, width: 0, height: 0)
            popoverController.permittedArrowDirections = []
        }
        viewController.present(actionSheet, animated: true, completion: nil)
    }
    
    //MARK: - Camera Function
    func openCamera(from viewController: UIViewController){
        currentVC = viewController
        guard UIImagePickerController.isSourceTypeAvailable(.camera) else {
            return
        }
        let status = AVCaptureDevice.authorizationStatus(for: .video)
        switch status {
        case .authorized:
            presentCameraPicker()
        case .denied, .restricted:
            showSettingsAlert(for: .camera)
        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                if granted {
                    self.presentCameraPicker()
                } else {
                    self.showSettingsAlert(for: .camera)
                }
            }
        @unknown default:
            break
        }
    }
    
    private func presentCameraPicker(){
        DispatchQueue.main.async {
            let imagePickerController = UIImagePickerController()
            imagePickerController.delegate = self
            imagePickerController.sourceType = .camera
            self.currentVC?.present(imagePickerController, animated: true, completion: nil)
        }
    }
    
    //MARK: - Photo Library Function
    private func openPhotoLibrary(from viewController: UIViewController){
        currentVC = viewController
        guard UIImagePickerController.isSourceTypeAvailable(.photoLibrary) else {
            return
        }
        let status = PHPhotoLibrary.authorizationStatus()
        switch status {
        case .authorized:
            presentPhotoLibraryPicker()
        case .denied, .restricted:
            showSettingsAlert(for: .photoLibrary)
        case .notDetermined:
            PHPhotoLibrary.requestAuthorization { status in
                if status == .authorized {
                    self.presentPhotoLibraryPicker()
                } else {
                    self.showSettingsAlert(for: .photoLibrary)
                }
            }
        case .limited:
            showLimitedAccessAlert()
        @unknown default:
            break
        }
    }
    
    private func presentPhotoLibraryPicker(){
        DispatchQueue.main.async {
            let imagePickerController = UIImagePickerController()
            imagePickerController.delegate = self
            imagePickerController.sourceType = .photoLibrary
            self.currentVC?.present(imagePickerController, animated: true, completion: nil)
        }
    }
    
    //MARK: - File Manager Function
    private func openFileManager(from viewController: UIViewController){
        currentVC = viewController
        let documentPicker = UIDocumentPickerViewController(forOpeningContentTypes: [UTType.item])
        documentPicker.delegate = self
        documentPicker.modalPresentationStyle = .formSheet
        currentVC?.present(documentPicker, animated: true, completion: nil)
    }
    
    //MARK: - Authorization Status
    private func showSettingsAlert(for type: AttachmentType){
        let alertTitle: String
        switch type {
        case .camera:
            alertTitle = Constants.alertForCameraAccessMessage
        case .photoLibrary:
            alertTitle = Constants.alertForPhotoLibraryMessage
        case .file:
            alertTitle = Constants.alertForFileAccessMessage
        }
        DispatchQueue.main.async {
            let alertController = UIAlertController(title: alertTitle, message: nil, preferredStyle: .alert)
            let settingsAction = UIAlertAction(title: Constants.settingsBtnTitle, style: .default) { _ in
                if let settingsUrl = URL(string: UIApplication.openSettingsURLString){
                    UIApplication.shared.open(settingsUrl)
                }
            }
            let cancelAction = UIAlertAction(title: Constants.cancelBtnTitle, style: .cancel, handler: nil)
            alertController.addAction(cancelAction)
            alertController.addAction(settingsAction)
            self.currentVC?.present(alertController, animated: true, completion: nil)
        }
    }
    
    private func showLimitedAccessAlert(){
        let alertController = UIAlertController(title: Constants.limitedAccessTitle, message: Constants.alertLimitedAccessMessage, preferredStyle: .alert)
        let settingsAction = UIAlertAction(title: Constants.settingsBtnTitle, style: .default){ _ in
            if let settingsURL = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(settingsURL, options: [:], completionHandler: nil)
            }
        }
        let cancelAction = UIAlertAction(title: Constants.cancelBtnTitle, style: .cancel, handler: nil)
        alertController.addAction(settingsAction)
        alertController.addAction(cancelAction)
        currentVC?.present(alertController, animated: true, completion: nil)
    }
}

//MARK: - UIImagePickerControllerDelegate
extension AttachmentHandler: UIImagePickerControllerDelegate & UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]){
        picker.dismiss(animated: true, completion: nil)
        if let image = info[.originalImage] as? UIImage {
            if let imageData = image.jpegData(compressionQuality: 0.5){
                let base64String = imageData.base64EncodedString()
                dataPickedBlock?(base64String)
            }
        }
    }
}

//MARK: - UIDocumentPickerDelegate
extension AttachmentHandler: UIDocumentPickerDelegate {
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]){
        guard let fileURL = urls.first else { return }
        convertFileURLToBase64String(fileURL)
    }
    
    private func convertFileURLToBase64String(_ fileURL: URL){
        if fileURL.startAccessingSecurityScopedResource(){
            do {
                let fileData = try Data(contentsOf: fileURL)
                let base64String = fileData.base64EncodedString()
                dataPickedBlock?(base64String)
            } catch {
                print("Error converting file to base64: \(error)")
            }
            fileURL.stopAccessingSecurityScopedResource()
        } else {
            print("Error! No Permission guranted")
        }
    }
}
