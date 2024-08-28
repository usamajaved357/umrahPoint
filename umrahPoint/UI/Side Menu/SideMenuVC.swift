//
//  SideMenuVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 06/03/2024.
//

import UIKit
import SideMenu

class SideMenuVC: UIViewController {
    
    //MARK: - Variables
    private var dashboardList = [SideMenu]()
    private var accountList = [SideMenu]()
    private var othersList = [SideMenu]()
    
    //MARK: - IBOutlets
    @IBOutlet weak var userProfileImageView: UIImageView!{
        didSet{
            userProfileImageView.circleImageView()
        }
    }
    @IBOutlet weak var userNameLabel: UILabel!
    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var profileImgeIndicator: UIActivityIndicatorView!
    
    //MARK: - View Life cycles
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        initTableViewDelegates()
        initTableViewDatasources()
        updateUserProfile()
    }
    
    private func initTableViewDelegates(){
        let nib = UINib(nibName: CellNames.SIDEMENU_CELL, bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: Identifiers.Cells.SIDE_MENU_CELL)
        tableView.delegate = self
        tableView.dataSource = self
    }
    
    private func initTableViewDatasources(){
        /// Dashboard
        dashboardList.append(SideMenu(image: StringConstants.BOOK_UMRAH_IMAGE, name: StringConstants.BOOK_UMRAH))
        dashboardList.append(SideMenu(image: StringConstants.PACKAGE_BOOKING_IMAGE, name: StringConstants.PACKAGE_BOOKING))
        dashboardList.append(SideMenu(image: StringConstants.CUSTOM_BOOKING_IMAGE, name: StringConstants.CUSTOM_BOOKING))
        dashboardList.append(SideMenu(image: StringConstants.COMPLETED_BOOKING_IMAGE, name: StringConstants.COMPLETED_BOOKING))
        dashboardList.append(SideMenu(image: StringConstants.COMPLETED_CUSTOM_BOOKING_IMAGE, name: StringConstants.COMPLETED_CUSTOM_BOOKING))
        dashboardList.append(SideMenu(image: StringConstants.FINANCE_IMAGE, name: StringConstants.FINANCE))
        /// Account
        accountList.append(SideMenu(image: StringConstants.PROFILE_IMAGE, name: StringConstants.PROFILE))
        accountList.append(SideMenu(image: StringConstants.LOG_OUT_IMAGE, name: StringConstants.LOG_OUT))
        /// Others
        othersList.append(SideMenu(image: StringConstants.TERMS_CONDITIONS_IMAGE, name: StringConstants.TERMS_CONDITIONS))
        othersList.append(SideMenu(image: StringConstants.FAQs_IMAGE, name: StringConstants.FAQs))
        othersList.append(SideMenu(image: StringConstants.CONTACT_US_IMAGE, name: StringConstants.CONTACT_US))
    }
    
    private func updateUserProfile(){
        let photo = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_PROFILE) ?? ""
        let name = UserDefaults.standard.string(forKey: UserdefaultKeys.USER_NAME) ?? ""
        userNameLabel.text = name
        userProfileImageView.loadImage(imageUrl: photo, placeHolderName: StringConstants.PROFILE_IMAGE_ICON_PLACEHOLDER, activiyIndicator: profileImgeIndicator)
    }
    
    private func reDirectToDashboard(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.DASHBOARD_SCREEN)
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    private func directToPackageBookingScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.PACKAGE_BOOKING_SCREEN)
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    private func directToProfileScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.PROFILE_SCREEN)
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    private func directToCompletedPackagesBookingScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.COMPLETED_PACKAGES_BOOKING_SCREEN)
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    private func directToFinanceScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.FINANCE_SCREEN)
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    private func directToContactUsScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.CONTACT_US_SCREEN)
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    private func directTowardsLogoutScreen(){
        let vc = Storyboards.POPUP.instantiateViewController(withIdentifier: Identifiers.Popups.LOGOUT_POPUP) as! LogoutPopup
        vc.didSetDelegates(self)
        self.present(vc, animated: true)
    }
    
    private func directCompletedCustomBookingScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.COMPLETED_CUSTOM_BOOKING_SCREEN) as! CompletedCustomBookingVC
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    private func directToCustomBookingScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.CUSTOM_BOOKING_SCREEN) as! CustomBookingVC
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    private func directToTermsAndConditionsScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.TERMS_AND_CONDITIONS_SCREEN) as! TermsAndConditionsVC
        self.navigationController?.pushViewController(vc, animated: false)
    }
    
    private func directToFAQsScreen(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.FAQS_SCREEN) as! FAQsViewController
        self.navigationController?.pushViewController(vc, animated: false)
    }
}

//MARK: - TableVeiw Delegates and Datasources
extension SideMenuVC : UITableViewDelegate, UITableViewDataSource {
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return 3
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        switch section {
        case 0:
            return dashboardList.count
        case 1:
            return accountList.count
        case 2:
            return othersList.count
        default:
            return 0
        }
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        switch section {
        case 0:
            return StringConstants.DASHBOARD
        case 1:
            return StringConstants.MY_ACCOUNT
        case 2:
            return StringConstants.OTHERS
        default:
            return ""
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch indexPath.section {
        case 0:
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.SIDE_MENU_CELL, for: indexPath) as! SideMenuCell
            cell.setupViewWith(menu: dashboardList[indexPath.row])
            return cell
        case 1:
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.SIDE_MENU_CELL, for: indexPath) as! SideMenuCell
            cell.setupViewWith(menu: accountList[indexPath.row])
            return cell
        case 2:
            let cell = tableView.dequeueReusableCell(withIdentifier: Identifiers.Cells.SIDE_MENU_CELL, for: indexPath) as! SideMenuCell
            cell.setupViewWith(menu: othersList[indexPath.row])
            return cell
        default:
            return UITableViewCell()
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        switch indexPath.section {
        case 0:
            switch indexPath.row {
            case 0:
                reDirectToDashboard()
            case 1:
                directToPackageBookingScreen()
            case 2:
                directToCustomBookingScreen()
            case 3:
                directToCompletedPackagesBookingScreen()
            case 4:
                directCompletedCustomBookingScreen()
            case 5:
                directToFinanceScreen()
            default:
                print("Do Nothing")
            }
        case 1:
            switch indexPath.row {
            case 0:
                directToProfileScreen()
            case 1:
                directTowardsLogoutScreen()
            default:
                print("Do Nothing")
            }
        case 2:
            switch indexPath.row {
            case 0:
                directToTermsAndConditionsScreen()
            case 1:
                directToFAQsScreen()
            case 2:
                directToContactUsScreen()
            default:
                print("Do Nothing")
            }
        default:
            print("Do Nothing")
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
    
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
        let separatorView = UIView()
        separatorView.backgroundColor = .lightGray
        return separatorView
    }
    
    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        return 1
    }
}

//MARK: - Logout PopDelegates
extension SideMenuVC: LogoutPopupDelegate {
    func logoutButtonPressed(){
        let vc = Storyboards.MAIN.instantiateViewController(withIdentifier: Identifiers.Screens.LOGOUT_SCREEN)
        self.navigationController?.pushViewController(vc, animated: false)
    }
}
