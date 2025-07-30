//
//  ProductDetailsViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 15/07/25.
//

import UIKit

class ProductDetailsViewController: UIViewController {

    
    @IBOutlet weak var activityIndictor: UIActivityIndicatorView!
    @IBOutlet weak var contentView: UIView!
    @IBOutlet weak var lblProductDescription: UILabel!
    @IBOutlet weak var lblProductCategory: UILabel!
    @IBOutlet weak var lblProductPrice: UILabel!
    @IBOutlet weak var lblProductName: UILabel!
    @IBOutlet weak var productDetailCollectionView: UICollectionView!
    @IBOutlet weak var btnAddtoCart: UIButton!
    @IBOutlet weak var stepper: UIStepper!
    @IBOutlet weak var tblProductReview: UITableView!
    @IBOutlet weak var productSegmentControl: UISegmentedControl!
    @IBOutlet weak var lblQuantity: UILabel!
    
    var productTitle : String?
    var imgProductImage: UIImage?
    var productName: String?
    var strCategory: String?
    var intPrice: String?
    var strDescription: String?
    var productImg2: String?
    
    var arrImage: [String] = []
    var objProduct: ProductModel?
    var arrReview = ReviewModel.generateDummyReviews()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        contentView.isHidden = false
        setupSegmentFont()
        tblProductReview.isHidden = true
        
        tblProductReview.register(UINib(nibName: "ProductReviewTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductReviewTableViewCell")
        
        productDetailCollectionView.register(UINib(nibName: "ProductDetailsCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ProductDetailsCollectionViewCell")
        
        self.title = objProduct?.strName
        
        btnAddtoCart.applyBorderStyle()
        
        activityIndictor.startAnimating()
        activityIndictor.isHidden = false
        contentView.isHidden = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            self.activityIndictor.stopAnimating()
            self.activityIndictor.isHidden = true
            self.contentView.isHidden = false
        }
        self.lblProductName.text = productName
        self.lblProductCategory.text = strCategory
        self.lblProductPrice.text = intPrice
        self.lblProductDescription.text = strDescription
        self.lblQuantity.text = "Quantity: \(objProduct?.intQuantity ?? 1)"
        
        arrImage = objProduct?.arrImageNames ?? []
       
        productDetailCollectionView.reloadData()
    }
    
    @IBAction func btnAddToCartClick(_ sender: Any) {
        if let obj = objProduct {
            CheckProduct(objProductToAdd: obj)
        }
        UIAlertController.showAlert(title: "Success", message: "Product added to cart", viewController: self)
    }
    
    @IBAction func stepperValueChange(_ sender: Any) {
        objProduct?.intQuantity = Int(stepper.value)
        lblQuantity.text = "Quantity: \(objProduct?.intQuantity ?? 1)"
    }
    
    func setupSegmentFont() {
        let boldFont = UIFont.boldSystemFont(ofSize: 20)
        let normalFont = UIFont.systemFont(ofSize: 17)

        productSegmentControl.setTitleTextAttributes([.font: normalFont], for: .normal)
        productSegmentControl.setTitleTextAttributes([.font: boldFont], for: .selected)
    }
    
    @IBAction func productSegmentControlValue(_ sender: UISegmentedControl) {
        activityIndictor.isHidden = true

        switch sender.selectedSegmentIndex {
        case 0 :
            contentView.isHidden = false
            tblProductReview.isHidden = true
        case 1:
            contentView.isHidden = true
            tblProductReview.isHidden = false
        default:
            break;
        }
    }
}
