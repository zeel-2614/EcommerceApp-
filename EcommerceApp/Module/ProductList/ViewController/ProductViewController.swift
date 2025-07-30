//
//  ProductViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 09/07/25.
//

import UIKit

var cartItemCount: Int = 0

class ProductViewController: UIViewController {

    @IBOutlet weak var heightForCollectionView: NSLayoutConstraint!
    @IBOutlet weak var lblEmptyWishlist: UILabel!
    @IBOutlet weak var productCateogryCollectionView: UICollectionView!
    @IBOutlet weak var tblProduct: UITableView!
    @IBOutlet weak var txtSearch: UITextField!
    @IBOutlet weak var heightForSearch: NSLayoutConstraint!
    
    var indexSelectedCategory: Int = 0
    var objRedirect: PageType = .ProductList
    var arrProduct : [ProductModel] = []
    var arrMainArray : [ProductModel] = []
    var arrForCategory: [CategoryModel] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        
        let btnSetting = UIButton(frame: CGRect(x: 0, y: 0, width: 30, height: 30))
        btnSetting.setBackgroundImage(UIImage(systemName: "gear"), for: .normal)
        btnSetting.tintColor = .colorButtonBackground
        btnSetting.addTarget(self, action: #selector(btnSettingAction), for: .touchUpInside)
        
        let btnCart = UIButton(frame: CGRect(x: 0, y: 0, width: 30, height: 30))
        btnCart.setBackgroundImage(UIImage(systemName: "cart"), for: .normal)
        btnCart.tintColor = .colorButtonBackground
        btnCart.addTarget(self, action: #selector(btnCartAction), for: .touchUpInside)
        
        let badgeLabel = UILabel()
        badgeLabel.tag = 101 // for later access
        badgeLabel.text = "0"
        badgeLabel.textColor = .white
        badgeLabel.backgroundColor = .systemRed
        badgeLabel.font = .systemFont(ofSize: 12)
        badgeLabel.textAlignment = .center
        badgeLabel.layer.cornerRadius = 10
        badgeLabel.clipsToBounds = true
        badgeLabel.frame = CGRect(x: 18, y: -5, width: 20, height: 20)
        //added in subview for showing
        btnCart.addSubview(badgeLabel)
        
        if objRedirect == .Wishlist {
            self.title = "Wishlist"
            heightForCollectionView.constant = 0
            updateWishlistData()
        } else {
            let productapi = "https://mocki.io/v1/b0dcf4d4-1a92-4596-a7cb-1280e722e799"
            let categoryapi = "https://mocki.io/v1/1f366929-f37d-4a81-9ba6-9d911e1cbe26"
            
            APICalls.getData(from: productapi) { (products: [ProductModel]) in
                DispatchQueue.main.async {
                    self.arrProduct = products
                    self.arrMainArray = products
                    self.updateWishlistData()
                    self.tblProduct.reloadData()
                    
                }
            }
            
            APICalls.getData(from: categoryapi) { (categories: [CategoryModel]) in
                DispatchQueue.main.async {
                    self.arrForCategory = categories
                    self.productCateogryCollectionView.reloadData()
                }
            }
            arrMainArray = arrProduct
            self.title = "Products List"
            self.navigationItem.hidesBackButton = true
            self.navigationController?.navigationBar.isHidden = false
            self.navigationItem.rightBarButtonItems =  [UIBarButtonItem(customView: btnSetting), UIBarButtonItem(customView: btnCart)]
        }
        
        txtSearch.applyBorderStyle()
        txtSearch.setPadding(left: 10, right: 10)
        
        arrMainArray = arrProduct
        
        productCateogryCollectionView.layer.cornerRadius = 8
        // Do any additional setup after loading the view.
        tblProduct.reloadData()
        
        tblProduct.register(UINib(nibName: "ProductTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductTableViewCell")
        productCateogryCollectionView.register(UINib(nibName: "CategoryCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "CategoryCollectionViewCell")
    }
    
    func updateWishlistData() {
        for item in arrProduct {
            if let index = app.arrWishlist.firstIndex(where: { $0.productId == item.productId }) {
                arrProduct[index].isAddedToFavourite = true
            } else {
                item.isAddedToFavourite = false
            }
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        
        if objRedirect == .Wishlist {
            updateEmptyWishlistUI()
        } else {
            updateWishlistData()
            lblEmptyWishlist.isHidden = true
        }
        tblProduct.reloadData()
        updateCartBadge()
    }

    @objc func btnSettingAction() {
        let storyboard = UIStoryboard(name: "SettingStoryboard", bundle: nil)
        if let pVC = storyboard.instantiateViewController(withIdentifier: "SettingViewController") as? SettingViewController {
            pVC.arrProductList = self.arrProduct
            self.navigationController?.pushViewController(pVC, animated: true)
        }
    }
    
    @objc func btnCartAction() {
        let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
        if let cvc = storyboard.instantiateViewController(withIdentifier: "CartViewController") as? CartViewController {
            self.navigationController?.pushViewController(cvc, animated: true)
        }
    }
    
    func updateEmptyWishlistUI() {
        let isEmpty = arrMainArray.isEmpty

        txtSearch.isHidden = isEmpty
        tblProduct.isHidden = isEmpty
        lblEmptyWishlist.isHidden = !isEmpty
        productCateogryCollectionView.isHidden = isEmpty && objRedirect != .Wishlist
    }

    func updateCartBadge() {
        var totalQuantity = 0
        var totalAmount: Double = 0

        for item in app.arrCart {
            totalQuantity += item.intQuantity ?? 1
            totalAmount += Double(item.intQuantity ?? 1) * Double(item.doublePrice)
        }
        if let btnCart = self.navigationItem.rightBarButtonItems?.last?.customView as? UIButton,
        let lblQuantity = btnCart.viewWithTag(101) as? UILabel {
            lblQuantity.text = "\(totalQuantity)"
            lblQuantity.isHidden = totalQuantity == 0
        }

    }

}
