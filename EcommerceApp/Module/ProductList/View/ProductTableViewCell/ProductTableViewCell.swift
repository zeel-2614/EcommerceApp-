//
//  ProductTableViewCell.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 09/07/25.
//

import UIKit

class ProductTableViewCell: UITableViewCell {

    @IBOutlet weak var imgProduct: UIImageView!
    @IBOutlet weak var btnLike: UIButton!
    @IBOutlet weak var btnDelete: UIButton!
    @IBOutlet weak var lblProductTitle: UILabel!
    @IBOutlet weak var lblCategory: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblDescription: UILabel!
    @IBOutlet weak var btnAddToCart: UIButton!
    @IBOutlet weak var stepper: UIStepper!
    @IBOutlet weak var lblQuantity: UILabel!
    
    var onShowAlert : (()->Void)?
    var onAddUpdateQty : (()->Void)?
    var onAddToCart: (()->Void)?
    var onDeleteClicked: (() -> Void)?
    var onToggleFavourite: (() -> Void)?
    
    var objproduct: ProductModel?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        btnLike.setImage(UIImage(systemName: "heart"), for: .normal)
        btnAddToCart.applyBorderStyle()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func ConfigureCell(product: ProductModel) {
        
        self.imgProduct.image = UIImage(named: product.strImage1)
        self.lblProductTitle.text = product.strName
        self.lblCategory.text = product.strCategory
        self.lblPrice.text = "\(product.doublePrice)"
        self.lblQuantity.text = "Quantity: \(product.intQuantity ?? 1)"
        self.lblDescription.text = product.strDescription
        self.stepper.value = Double(product.intQuantity ?? 1)
        stepper.maximumValue = 100000
        self.setImage()
        self.objproduct = product
    }
    
    @IBAction func btnAddtoCartClick(_ sender: Any) {
        
        onShowAlert?()
        
        if let obj = objproduct {
            CheckProduct(objProductToAdd: obj)
            
            let qty = obj.intQuantity ?? 1
            cartItemCount += qty
        }
        onAddToCart?()
    }
    
    @IBAction func btnLikeClick(_ sender: UIButton) {
        objproduct?.isAddedToFavourite = !(objproduct!.isAddedToFavourite ?? false)
        setImage()
        if let index = app.arrWishlist.firstIndex(where: {$0.productId == objproduct?.productId}) {
            app.arrWishlist.remove(at: index)
        } else {
            app.arrWishlist.append(objproduct!)
        }
        onToggleFavourite?()
    }
    
    @IBAction func stepperValueChange(_ sender: Any) {
        objproduct?.intQuantity = Int(stepper.value)
        lblQuantity.text = "Quantity: \(objproduct?.intQuantity ?? 1)"
        onAddUpdateQty?()
    }
    
    @IBAction func btnDeleteClick(_ sender: Any) {
        onDeleteClicked?()
    }
    
    func setImage() {
        let imageName = (objproduct?.isAddedToFavourite ?? false) ? "heart.fill" : "heart"
        btnLike.setImage(UIImage(systemName: imageName), for: .normal)
    }
    
    func ConfigureCellCart(product: ProductModel) {
        
        self.imgProduct.image = UIImage(named: product.strImage1)
        self.lblProductTitle.text = product.strName
        self.lblCategory.text = product.strCategory
        self.lblPrice.text = "\(product.doublePrice)"
        self.lblQuantity.text = "Quantity: \(product.intQuantity ?? 1)"
        self.setImage()
        self.stepper.value = Double(product.intQuantity ?? 1)
        lblDescription.isHidden = true
        btnAddToCart.isHidden = true
        btnLike.isHidden = true
        stepper.maximumValue = 100000
    }
}

func CheckProduct(objProductToAdd: ProductModel) {
    var isItemAlreadyAdded: Bool = false
    for item in app.arrCart {
        if item.strName == objProductToAdd.strName {
            item.intQuantity = (item.intQuantity ?? 1) + (objProductToAdd.intQuantity ?? 1)
            isItemAlreadyAdded = true
            
        }
    }
    if !isItemAlreadyAdded {
        let objproduct = ProductModel(strName: objProductToAdd.strName, doublePrice: objProductToAdd.doublePrice, strCategory: objProductToAdd.strCategory, strDescription: objProductToAdd.strDescription, strDescription2: objProductToAdd.strDescription2, strImage1: objProductToAdd.strImage1, arrImageNames: objProductToAdd.arrImageNames, objProductCategory: objProductToAdd.objProductCategory)
        objproduct.intQuantity = objProductToAdd.intQuantity
        app.arrCart.append(objproduct)
    }
}
