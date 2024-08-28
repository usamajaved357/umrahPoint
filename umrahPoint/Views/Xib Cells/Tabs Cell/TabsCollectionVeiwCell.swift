//
//  TabsCollectionVeiwCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 19/03/2024.
//

import UIKit

class TabsCollectionVeiwCell: UICollectionViewCell {
    
    //MARK: - IBoutlets
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.layer.borderColor = ColorConstants.TABS_SELECTION.cgColor
            containerView.layer.borderWidth = 1
            containerView.layer.cornerRadius = 10
            containerView.layer.masksToBounds = true
        }
    }
    @IBOutlet weak var titleLabel: UILabel!
    
    //MARK: - Cell life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    override var isSelected: Bool {
        didSet {
            self.containerView.backgroundColor = isSelected ? ColorConstants.TABS_SELECTION : .white
        }
    }
    
    //MARK: - Helping Functions
    func setupUI(for data : Tabs){
        titleLabel.text = data.title
    }
}
