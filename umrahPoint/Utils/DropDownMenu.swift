//
//  DropDownMenu.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 30/03/2024.
//

import Foundation
import UIKit

class DropdownMenu<T: Displayable>: UIView, UITableViewDataSource, UITableViewDelegate {
    
    //MARK: - Variables 
    var options: [T] = [] {
        didSet {
            tableView.reloadData()
            updateDropdownHeight()
        }
    }
    let tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .white
        tableView.separatorStyle = .none
        tableView.isPagingEnabled = true
        tableView.bouncesZoom = false
        tableView.bounces = false
        return tableView
    }()
    var didSelectOption: ((T) -> Void)?
    
    //MARK: - Life Span
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupViews()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
    }
    
    //MARK: - Helping Functions
    private func setupViews(){
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        addSubview(tableView)
        let padding: CGFloat = 15.0
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: topAnchor, constant: padding),
            tableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -padding)
        ])
    }
    
    private func updateDropdownHeight(){
        let maxHeight = UIScreen.main.bounds.height / 2
        let totalOptionsHeight = tableView.contentSize.height
        let dropdownHeight = min(maxHeight, totalOptionsHeight)
        tableView.heightAnchor.constraint(equalToConstant: dropdownHeight).isActive = true
    }
    
    func setupTableView(){
        tableView.separatorInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        tableView.layoutMargins = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
    }
    
    //MARK: - TableView Delegates and Datasources
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return options.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        let option = options[indexPath.row]
        cell.textLabel?.text = option.displayText()
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        let selectedOption = options[indexPath.row]
        didSelectOption?(selectedOption)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 35
    }
}

//MARK: - Rooms Dropdown Menu
class RoomsDropdownMenu<T: Displayable>: UIView, UITableViewDataSource, UITableViewDelegate {
    
    //MARK: - Variables
    var options: [T] = [] {
        didSet {
            tableView.reloadData()
            updateDropdownHeight()
        }
    }
    let tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .white
        tableView.separatorStyle = .none
        tableView.isPagingEnabled = true
        tableView.bouncesZoom = false
        tableView.bounces = false
        return tableView
    }()
    var didSelectOption: ((T) -> Void)?
    
    //MARK: - Life Span
    override init(frame: CGRect){
        super.init(frame: frame)
        setupViews()
        setupTableView()
    }
    
    required init?(coder: NSCoder){
        super.init(coder: coder)
        setupViews()
        setupTableView()
    }
    
    //MARK: - Helping Functions
    private func setupViews(){
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: topAnchor),
            tableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }
    
    private func updateDropdownHeight(){
        let maxHeight = UIScreen.main.bounds.height / 2
        let totalOptionsHeight = tableView.contentSize.height
        let dropdownHeight = min(maxHeight, totalOptionsHeight)
        tableView.heightAnchor.constraint(equalToConstant: dropdownHeight).isActive = true
    }
    
    func setupTableView(){
        tableView.separatorInset = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        tableView.layoutMargins = UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 0)
        tableView.contentInset = UIEdgeInsets(top: 5, left: 0, bottom: 5, right: 0)
    }
    
    //MARK: - TableView Delegates and Datasources
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return options.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        let option = options[indexPath.row]
        cell.textLabel?.text = option.displayText()
        cell.textLabel?.backgroundColor = UIColor(rgb: 0xF8FDFF)
        cell.textLabel?.font = Fonts.ROBOTO_REGULAR_12
        cell.textLabel?.layoutMargins = UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        let selectedOption = options[indexPath.row]
        didSelectOption?(selectedOption)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 30
    }
}
