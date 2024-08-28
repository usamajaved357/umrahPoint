//
//  SideMenuCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 06/03/2024.
//

import UIKit

class SideMenuCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var iconImageView: UIImageView!
    @IBOutlet weak var iconNameLabel: UILabel!
    
    //MARK: - Cell Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    
    //MARK: - Helping Functions
    func setupViewWith(menu:SideMenu){
        iconImageView.image = UIImage(named: menu.image)
        iconNameLabel.text = menu.name
    }
}
