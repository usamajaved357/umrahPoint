//
//  ApplicationStatusCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 25/03/2024.
//

import UIKit

class ApplicationStatusCell: UITableViewCell {
    
    //MARK: - Variables
    private var indexPath: IndexPath?
    private var delegate : ApplicationStatusCellDelegate?

    //MARK: - IBOutlets
    @IBOutlet weak var numberLabel: UILabel!
    @IBOutlet weak var applicationTypeLabel: UILabel!
    @IBOutlet weak var applicationStatus: UILabel!
    @IBOutlet weak var statusView: UIView!
    @IBOutlet weak var downloadView: UIView!{
        didSet{
            downloadView.layer.cornerRadius = 5
            downloadView.layer.masksToBounds = true
            let gesture = UITapGestureRecognizer(target: self, action: #selector(downloadViewTapped(_:)))
            downloadView.addGestureRecognizer(gesture)
            downloadView.isUserInteractionEnabled = true
        }
    }
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    //MARK: - Objective Functions
    @objc private func downloadViewTapped(_ sender: UITapGestureRecognizer){
        delegate?.didTappedDownloadButton(at: indexPath)
    }
    
    //MARK: - Helping Functions
    func didSetData( for data: ApplicationStatus){
        let status = data.payment?.status ?? ""
        numberLabel.text = data.number?.toString()
        applicationTypeLabel.text = data.applicationName ?? ""
        applicationStatus.text = status
        if status == StringConstants.PENDING {
            downloadView.backgroundColor = ColorConstants.DOWNLOAD_PENDING_COLOR
            statusView.backgroundColor = ColorConstants.PENDING_STATUS_COLOR
        } else if status == StringConstants.APPROVED {
            downloadView.backgroundColor = ColorConstants.DOWNLOAD_APPROVED_COLOR
            statusView.backgroundColor = ColorConstants.APPROVED_STATUS_COLOR
        } else {
            downloadView.backgroundColor = ColorConstants.DOWNLOAD_PENDING_COLOR
            statusView.backgroundColor = ColorConstants.PENDING_STATUS_COLOR
        }
    }
}

//MARK: - BridgeCell Delegates
extension ApplicationStatusCell : BridgeCellDelegate {
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?){
        self.indexPath = indexpath
        self.delegate = delegate as? ApplicationStatusCellDelegate
    }
    
    func didSetScreenOption(_ type: Any){
        
    }
}
