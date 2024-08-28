//
//  PickAndDropCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/04/2024.
//

import UIKit

class PickAndDropCell: UITableViewCell {

    //MARK: - IBOutlets
    @IBOutlet weak var cityname : UILabel!
    @IBOutlet weak var locationArea : UILabel!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
    }
    
    //MARK: - Helping Funcitons
    func setupCell(for data: Locations){
        self.cityname.text = data.cityName
        self.locationArea.text = data.areaLocation
    }
}
