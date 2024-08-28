//
//  PassportCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 08/04/2024.
//

import UIKit

class PassportCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var uploadLabel: UILabel!
    @IBOutlet weak var containerVIew: UIView!{
        didSet{
            containerVIew.addBorder(5, ColorConstants.TEXTFIELD_LIGHT_GRAY)
        }
    }
    @IBOutlet weak var chooseButtonOutlet: UIButton!{
        didSet{
            chooseButtonOutlet.layer.cornerRadius = 5
            chooseButtonOutlet.layer.masksToBounds = true
        }
    }
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        
    }
    
    //MARK: - IBActions
    @IBAction func chooseButtonPressed(_ sender: Any){
        
    }
    
    //MARK: - Helping Functions
    func setupCell(for data: Int){
        let data = data + 1
        uploadLabel.text = "Upload your Passport" + " " + String(describing: data)
    }
    
}
