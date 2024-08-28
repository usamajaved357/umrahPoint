//
//  PaymentInformationCell.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 22/03/2024.
//

import UIKit

class PaymentInformationCell: UITableViewCell {
    
    //MARK: - Variables
    private var delegate : PaymentInformationCellDelegate?
    private var selection = false
    private var paymentOptions = [PaymentOption]()
    private var previousTableViewHeight: CGFloat = 0
    
    //MARK: - IBOutlets
    @IBOutlet weak var moreOptionButtonOutlet: UIButton!{
        didSet{
            moreOptionButtonOutlet.underline()
        }
    }
    @IBOutlet weak var containerView: UIView!{
        didSet{
            containerView.addRadiusAndShadow(10)
        }
    }
    @IBOutlet weak var bankNameLabel: UILabel!
    @IBOutlet weak var accountTitleLabel: UILabel!
    @IBOutlet weak var accountNumberLabel: UILabel!
    @IBOutlet weak var ibanLabel: UILabel!
    @IBOutlet weak var moreView: UIView!
    @IBOutlet weak var moreViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var moreViewTopAnchor: NSLayoutConstraint!
    @IBOutlet weak var tableViewContainerView: UIView!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var tableViewHeightAnchor: NSLayoutConstraint!
    @IBOutlet weak var tableViewContainerTopAnchor: NSLayoutConstraint!
    
    //MARK: - Cell Life Span
    override func awakeFromNib(){
        super.awakeFromNib()
        initTableViewDelegatesAndNib()
    }
    
    //MARK: - IBActions
    @IBAction func moreOptionButtonPressed(_ sender: Any){
        updateTableViewVisibility()
    }
    
    //MARK: - Helping Functions
    func didSetPaymentInformation(for data: [PaymentOption]){
        let payment = data.first
        bankNameLabel.text = payment?.name ?? ""
        accountTitleLabel.text = payment?.title ?? ""
        accountNumberLabel.text = payment?.accountNo ?? ""
        ibanLabel.text = payment?.iban ?? ""
        self.paymentOptions = data
        updateTableViewHeight()
    }
    
    private func initTableViewDelegatesAndNib(){
        hideTableView()
        let nib = UINib(nibName: CellNames.PAYMENT_INFO_INNER_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.PAYMENT_INFO_INNER_CELL)
        tableView.delegate = self
        tableView.dataSource = self
        tableView.estimatedRowHeight = 230
        tableView.rowHeight = UITableView.automaticDimension
    }
    
    private func updateTableViewVisibility(){
        if selection {
            print("Nothing")
        } else {
            showTableView()
        }
    }

    private func hideTableView(){
        previousTableViewHeight = tableViewHeightAnchor.constant
        tableViewContainerTopAnchor.constant = 0
        tableViewContainerView.isHidden = true
        tableViewHeightAnchor.constant = 0
    }

    private func showTableView(){
        selection = true
        tableViewContainerTopAnchor.constant = 10
        tableViewContainerView.isHidden = false
        tableViewHeightAnchor.constant = previousTableViewHeight
        tableView.reloadData()
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0){
            self.delegate?.didTappedMoreOptions()
        }
    }
    
    private func updateTableViewHeight(){
        DispatchQueue.main.async {
            self.tableView.layoutIfNeeded()
            self.tableView.layoutSubviews()
            self.tableViewContainerView.layoutIfNeeded()
            self.tableViewContainerView.layoutSubviews()
            self.tableViewHeightAnchor.constant = self.tableView.contentSize.height
            self.layoutIfNeeded()
            self.layoutSubviews()
        }
    }
}

//MARK: - TableView Delegates and Datasources
extension PaymentInformationCell : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return paymentOptions.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.PAYMENT_INFO_INNER_CELL, for: indexPath) as! PaymentInfoInnerCell
        cell.didSetPaymentInformation(for: paymentOptions[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, didEndDisplaying cell: UITableViewCell, forRowAt indexPath: IndexPath){
        updateTableViewHeight()
    }
}

//MARK: - PaymentInformationCell Datasource
extension PaymentInformationCell : BridgeCellDelegate {
    func didSetDelegates(_ delegate: Any, with indexpath: IndexPath?){
        self.delegate = delegate as? PaymentInformationCellDelegate
    }
    
    func didSetScreenOption(_ type: Any){
        
    }
}
