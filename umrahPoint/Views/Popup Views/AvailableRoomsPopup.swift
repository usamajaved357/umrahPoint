//
//  AvailableRoomsPopup.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 23/05/2024.
//

import UIKit

class AvailableRoomsPopup: UIViewController {

    //MARK: - Variables
    private var rooms = [Room]()
    private var selectedIndex : IndexPath?
    private var delegate: AvailableRoomsPopupDelegates?
    
    //MARK: - IBOutlets
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var lineView: UIView!
    @IBOutlet weak var tableView: UITableView!
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewDidLayoutSubviews(){
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        initTableViewDelegatesAndNib()
    }
    
    private func initTableViewDelegatesAndNib(){
        let nib = UINib(nibName: CellNames.AVAILABLE_ROOMS_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.AVAILABLE_ROOMS_CELL)
        tableView.delegate = self
        tableView.dataSource = self
    }
}

//MARK: - TableView Delegates And Datasources
extension AvailableRoomsPopup : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return rooms.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.AVAILABLE_ROOMS_CELL, for: indexPath) as! AvailableRoomsCell
        cell.didSetDatasource(for: rooms[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        if let selectedIndex = selectedIndex {
            let room = self.rooms[indexPath.row]
            delegate?.didSelectRoom(room, selection: true, with: selectedIndex)
        } else {
            let room = self.rooms[indexPath.row]
            delegate?.didSelectRoom(room, selection: true, with: nil)
        }
        dismiss(animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

//MARK: - AvailableRoomsPopup Datasource
extension AvailableRoomsPopup : AvailableRoomsPopupDatasource {
    func didSetDatasources(for room: [Room], with indexPath: IndexPath?){
        self.rooms = room
        self.selectedIndex = indexPath
    }
    
    func didSetDelegates(for delegate: AvailableRoomsPopupDelegates){
        self.delegate = delegate
    }
}
