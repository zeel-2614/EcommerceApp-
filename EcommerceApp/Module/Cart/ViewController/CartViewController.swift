//
//  CartViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 17/07/25.
//

import UIKit

var taxpersentage: Double = 0.075
var totalprice: Double = 0.0
var isValidCoupon: Bool = false
var selectedCoupon: Coupon?

var arrcoupan = Coupon.generateCoupons().map{$0.code}

class CartViewController: UIViewController {

    @IBOutlet weak var lblEmptyCart: UILabel!
    @IBOutlet weak var tblCart: UITableView!
    @IBOutlet weak var lblTotal: UILabel!
    @IBOutlet weak var btnApply: UIButton!
    @IBOutlet weak var txtCoupon: UITextField!
    @IBOutlet weak var btnPlaceOrder: UIButton!
    @IBOutlet weak var mainStackView: UIStackView!
    @IBOutlet weak var stackActualPrice: UIStackView!
    @IBOutlet weak var lblActualPrice: UILabel!
    @IBOutlet weak var stackDiscountPrice: UIStackView!
    @IBOutlet weak var lblDiscountPrice: UILabel!
    @IBOutlet weak var lblSgst: UILabel!
    @IBOutlet weak var lblCgst: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setborder(textfield: btnPlaceOrder)
        setborder(textfield: txtCoupon)
        setPadding(textField: txtCoupon)
        
        setborder(textfield: btnApply)

        mainStackView.isLayoutMarginsRelativeArrangement = true
        mainStackView.layoutMargins = UIEdgeInsets(
            top: 10,
            left: 10,
            bottom: 10,
            right: 10
        )
        
        mainStackView.layer.borderWidth = 0.3
        mainStackView.layer.cornerRadius = 10
        mainStackView.clipsToBounds = true
        
        mainStackView.layer.shadowColor = UIColor.black.cgColor
        mainStackView.layer.shadowOpacity = 0.9
        mainStackView.layer.shadowOffset = CGSize(width: 0, height: 2)
        mainStackView.layer.shadowRadius = 4

        self.title = "Cart"
        // Do any additional setup after loading the view.
        tblCart.register(UINib(nibName: "ProductTableViewCell", bundle: nil), forCellReuseIdentifier: "ProductTableViewCell")
        if app.arrCart.count > 0{
            updateEmtyCart()
        } else {
            updateEmtyCart()
        }
        calculateTotal()
    }
    
    func setPadding(textField: UITextField) {
        let paddingView = UIView(
            frame: CGRect(x: 0, y: 0, width: 10, height: textField.frame.height)
        )
        textField.leftView = paddingView
        textField.leftViewMode = .always
    }
    
    func setborder(textfield: UIView) {
        textfield.layer.borderWidth = 1
        textfield.layer.borderColor = UIColor.lightGray.cgColor
        textfield.layer.cornerRadius = 10
        textfield.clipsToBounds = false
    }
    
    func updateEmtyCart() {
        if app.arrCart.isEmpty {
            lblEmptyCart.isHidden = false
            mainStackView.isHidden = true
        } else {
            lblEmptyCart.isHidden = true
            mainStackView.isHidden = false
        }
    }
    
    func calculateTotal() {
        totalprice = 0.0
        
        for item in app.arrCart {
            totalprice += Double(item.intQuantity ?? 1) * item.doublePrice
        }
        
        lblActualPrice.text = "₹\(String(format: "%.2f", totalprice))"
        
        var discountedPrice = totalprice
        
        if isValidCoupon, let code = txtCoupon.text?.uppercased() {
            stackDiscountPrice.isHidden = false
            
            switch code {
            case "WELCOME10":
                discountedPrice = totalprice * 0.90
            case "DISCOUNT20":
                discountedPrice = totalprice * 0.80
            case "FESTIVE50":
                discountedPrice = totalprice * 0.50
            case "OFF40":
                discountedPrice = totalprice * 0.60
            case "SAVE20":
                discountedPrice = totalprice * 0.80
            case "NEWUSER25":
                discountedPrice = totalprice * 0.75
            case "SUMMER15":
                discountedPrice = totalprice * 0.85
            case "TRY5":
                discountedPrice = totalprice * 0.95
            case "SHOP75":
                discountedPrice = totalprice * 0.25
            case "BIGSALE30":
                discountedPrice = totalprice * 0.70
            case "EXTRA15":
                discountedPrice = totalprice * 0.85
            default:
                discountedPrice = totalprice
            }
            
            lblDiscountPrice.text = "₹\(String(format: "%.2f", discountedPrice))"
        } else {
            lblDiscountPrice.text = "₹0.00"
            stackDiscountPrice.isHidden = true
        }
        let taxAmount = discountedPrice * taxpersentage
        lblSgst.text = "₹\(String(format: "%.2f", taxAmount))"
        lblCgst.text = "₹\(String(format: "%.2f", taxAmount))"
        
        let finalTotal = discountedPrice + (taxAmount * 2)
        lblTotal.text = "Total: ₹\(String(format: "%.2f", finalTotal))"
    }
    @IBAction func btnPlaceOrderClick(_ sender: Any) {
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
        if let secondVC = storyboard.instantiateViewController(withIdentifier: "AddressListViewController") as? AddressListViewController{
            self.navigationController?.pushViewController(secondVC, animated: true)
        }
    }
    @IBAction func btnApplyClick(_ sender: Any) {
        guard let enteredCode = txtCoupon.text?.uppercased(), !enteredCode.isEmpty else {
            UIAlertController.showAlert(title: "Error", message: "Please enter a coupon code.", viewController: self)
            return
        }
        let validCouponCodes = arrcoupan.map { $0.uppercased() }
            
        if isValidCoupon {
            isValidCoupon = false
            txtCoupon.text = ""
            txtCoupon.isUserInteractionEnabled = true
            btnApply.setTitle("Apply", for: .normal)
        } else {
            if validCouponCodes.contains(enteredCode) {
                isValidCoupon = true
                txtCoupon.text = enteredCode
                txtCoupon.isUserInteractionEnabled = false
                btnApply.setTitle("Remove", for: .normal)
            } else {
                UIAlertController.showAlert(title: "Error", message: "Invalid Coupon", viewController: self)
            }
        }
        calculateTotal()
    }
}
