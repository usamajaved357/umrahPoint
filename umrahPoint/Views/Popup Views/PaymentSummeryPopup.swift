//
//  PaymentSummeryVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 31/03/2024.
//

import UIKit

class PaymentSummeryPopup: UIViewController {
    
    //MARK: - Variables
    private var prices = [CustomPrices]()

    //MARK: - IBOutlets
    @IBOutlet weak var tableViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var scrollViewContainerView: UIView!
    @IBOutlet weak var tableViewContainer: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var totalChargesView: UIView!
    @IBOutlet weak var totalPriceLabel: UILabel!
    @IBOutlet weak var closeButtonOutlet: UIButton!{
        didSet{
            closeButtonOutlet.layer.cornerRadius = 10
            closeButtonOutlet.layer.masksToBounds = true
        }
    }
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 25)
    }
    
    //MARK: - IBActions
    @IBAction func closeButtonPressed(_ sender: Any){
        self.dismiss(animated: true, completion: nil)
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        initTableViewDelegatesAndNib()
        didCalculateExpenses()
    }
    
    private func initTableViewDelegatesAndNib(){
        defer {
            UIView.animate(withDuration: 0, animations: {
                self.tableViewContainer.layoutIfNeeded()
                self.tableViewContainer.layoutIfNeeded()
                self.tableView.layoutIfNeeded()
                self.tableView.layoutSubviews()
                self.view.layoutSubviews()
                self.view.layoutIfNeeded()
            }) { (complete) in
                self.tableViewHeightAnchor.constant = self.tableView.contentSize.height
            }
        }
        let nib = UINib(nibName: CellNames.PAYMENT_SUMMERY_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.PAYMENT_SUMMERY_CELL)
        tableView.delegate = self
        tableView.dataSource = self
        tableViewHeightAnchor.constant = 10000
    }
    
    private func didCalculateExpenses(){
        var totalExpenses = [Int]()
        for price in prices {
            if let expense = price.totalCharges {
                totalExpenses.append(expense)
            }
        }
        let totalCharges = totalExpenses.reduce(0, +)
        self.totalPriceLabel.text = totalCharges.toString().formatPrice()
    }
}

//MARK: - TableView Delegates and Datasources
extension PaymentSummeryPopup: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return prices.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell  = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.PAYMENT_SUMMERY_CELL, for: indexPath) as! PaymentSummeryCell
        cell.didSetServicePayment(for: prices[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
}

//MARK: - PaymentSummeryPopup Datasource
extension PaymentSummeryPopup : PaymentSummeryPopupDatasource {
    func didSetServicePrice(for prices: [CustomPrices]){
        self.prices = prices
    }
}
