//
//  SuccessViewController.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 09/03/2024.
//

import UIKit

class SuccessViewController: UIViewController {
    
    //MARK: - IBOutlets
    @IBOutlet weak var dashboardButtonOutlet: UIButton!{
        didSet{
            dashboardButtonOutlet.layer.cornerRadius = 10
            dashboardButtonOutlet.layer.masksToBounds = true
        }
    }
    
    //MARK: - View Life cycle
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        self.navigationController?.navigationBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        self.navigationController?.navigationBar.isHidden = false
    }

    //MARK: - IBActions
    @IBAction func dashboardButtonPressed(_ sender: Any){
        popBack()
    }
    
    private func popBack(){
        let viewControllers: [UIViewController] = self.navigationController!.viewControllers as [UIViewController];
        var viewControllerExists = false
        for desiredViewController in viewControllers {
            print(desiredViewController," Controller")
            if (desiredViewController is DashboardController) {
                viewControllerExists = true
                self.navigationController?.popToViewController(desiredViewController, animated: true)
            }
        }
        if viewControllerExists == false{
            reDirectToDashboard()
        }
    }
    
    private func reDirectToDashboard(){
        let storyboard = Storyboards.MAIN
        let dashboardVC = storyboard.instantiateViewController(withIdentifier: Identifiers.Screens.DASHBOARD_SCREEN)
        self.navigationController?.pushViewController(dashboardVC, animated: true)
    }
    
}
