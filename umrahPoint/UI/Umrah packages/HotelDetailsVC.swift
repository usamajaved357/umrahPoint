//
//  HotelDetailsVC.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 17/03/2024.
//

import UIKit

class HotelDetailsVC: UIViewController {

    //MARK: - Variables
    private var hotelImagesCollectionViewFlowlayout : UICollectionViewFlowLayout!
    private var suitsCollectionViewFlowlayout : UICollectionViewFlowLayout!
    private var hotelImagesArray = [String]()
    private var hotelId:Int?
    private var suitsArray : [Suite]?
    
    //MARK: - IBOutlets
    @IBOutlet weak var hotelName: UILabel!
    @IBOutlet weak var hotelDetailsLabel: UILabel!
    @IBOutlet weak var hotelImagesCollectionView: UICollectionView!
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var suitsCollectionView: UICollectionView!
    
    //MARK: - View Life Span
    override func viewDidLoad(){
        super.viewDidLoad()
        initViewDidLoad()
    }
    
    override func viewWillAppear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool){
        self.navigationController?.navigationBar.isHidden = false
    }
    
    override func viewWillLayoutSubviews(){
        super.viewWillLayoutSubviews()
        containerView.roundCorners(corners: [.topLeft, .topRight], radius: 30)
    }
    
    //MARK: - IBActions
    @IBAction func backButtonPressed(_ sender: Any){
        self.navigationController?.popViewController(animated: true)
    }
    
    //MARK: - Helping Functions
    private func initViewDidLoad(){
        initCollectionViewDelegates()
        flowLayoutsHotelImagesCollectionView()
        flowLayoutsSuitsCollectionView()
        networkCallForHotelDetails()
    }
    
    private func initCollectionViewDelegates(){
        let hotelPicutesNib = UINib(nibName: CellNames.HOTEL_PICTURES_CELL, bundle: nil)
        hotelImagesCollectionView.register(hotelPicutesNib, forCellWithReuseIdentifier: Identifiers.Cells.HOTEL_PICTURES_CELL)
        hotelImagesCollectionView.delegate = self
        hotelImagesCollectionView.dataSource = self
        let suitsCellNib = UINib(nibName: CellNames.AVAILABLE_SUITS_CELL, bundle: nil)
        suitsCollectionView.register(suitsCellNib, forCellWithReuseIdentifier: Identifiers.Cells.AVAILABLE_SUITS_CELL)
        suitsCollectionView.delegate = self
        suitsCollectionView.dataSource = self
    }
}

//MARK: - CollectionView Delegates & Datasources
extension HotelDetailsVC : UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == suitsCollectionView {
            return suitsArray?.count ?? 0
        } else {
            return hotelImagesArray.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == suitsCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.AVAILABLE_SUITS_CELL, for: indexPath) as! AvailableSuitsCell
            if let suit = suitsArray?[indexPath.row]{
                cell.setData(for: suit)
            }
            return cell
        } else {
            let hotelPicturesCell = collectionView.dequeueReusableCell(withReuseIdentifier: Identifiers.Cells.HOTEL_PICTURES_CELL, for: indexPath) as! HotelPicturesCell
            hotelPicturesCell.setHotelImages(for: hotelImagesArray[indexPath.row])
            return hotelPicturesCell
        }
    }
    
    private func flowLayoutsSuitsCollectionView(){
        let lineSpacing : CGFloat = 0
        let interItemSpacing : CGFloat = 0
        let sectionEdges = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0, right: 0.0)
        if suitsCollectionViewFlowlayout == nil {
            let width = self.suitsCollectionView.frame.size.width
            let height = self.suitsCollectionView.frame.size.height
            suitsCollectionViewFlowlayout = UICollectionViewFlowLayout()
            suitsCollectionViewFlowlayout.itemSize = CGSize(width: width, height: height)
            suitsCollectionViewFlowlayout.sectionInset = sectionEdges
            suitsCollectionViewFlowlayout.scrollDirection = .horizontal
            suitsCollectionViewFlowlayout.minimumLineSpacing = lineSpacing
            suitsCollectionViewFlowlayout.minimumInteritemSpacing = interItemSpacing
            suitsCollectionView.setCollectionViewLayout(suitsCollectionViewFlowlayout, animated: true)
        }
    }
    
    private func flowLayoutsHotelImagesCollectionView(){
        let lineSpacing : CGFloat = 0
        let interItemSpacing : CGFloat = 0
        let sectionEdges = UIEdgeInsets(top: 0.0, left: 0.0, bottom: 0, right: 0.0)
        if hotelImagesCollectionViewFlowlayout == nil {
            let width = self.hotelImagesCollectionView.frame.size.width
            let height = self.hotelImagesCollectionView.frame.size.height
            hotelImagesCollectionViewFlowlayout = UICollectionViewFlowLayout()
            hotelImagesCollectionViewFlowlayout.itemSize = CGSize(width: width, height: height)
            hotelImagesCollectionViewFlowlayout.sectionInset = sectionEdges
            hotelImagesCollectionViewFlowlayout.scrollDirection = .horizontal
            hotelImagesCollectionViewFlowlayout.minimumLineSpacing = lineSpacing
            hotelImagesCollectionViewFlowlayout.minimumInteritemSpacing = interItemSpacing
            hotelImagesCollectionView.setCollectionViewLayout(hotelImagesCollectionViewFlowlayout, animated: true)
        }
    }
}

//MARK: - API Manager
extension HotelDetailsVC {
    private func networkCallForHotelDetails(){
        let id = self.hotelId ?? 0
        ProgressView.shared.startAnimating(in: self.view)
        DataManager.shared.getHotelDetails(id: id){(result: Result<HotelDetails, ApiError>) in
            ProgressView.shared.stopAnimating()
            switch result {
            case .success(let response):
                if let success = response.success, success{
                    if let data = response.data {
                        self.hotelName.text = data.name ?? ""
                        self.hotelDetailsLabel.text = data.description ?? ""
                        self.hotelImagesArray = data.images ?? [String]()
                        self.hotelImagesCollectionView.reloadData()
                        if let suits = data.suites {
                            self.suitsArray = suits
                            self.suitsCollectionView.reloadData()
                        }
                    }
                } else {
                    self.sessionOut()
                }
            case .failure(let failure):
                print(failure.localizedDescription)
            }
        }
    }
}

//MARK: - HotelDetailsVC  Datasources
extension HotelDetailsVC : HotelDetailsScreenDatasource {
    func setHotelDetails(for id: Int){
        self.hotelId = id
    }
}
