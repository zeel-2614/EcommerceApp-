//
//  AddAddressViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 22/07/25.
//

import UIKit

class AddAddressViewController: UIViewController {
    
    var objAddress: AddressModel?
    
    @IBOutlet weak var txtFirstName: UITextField!
    @IBOutlet weak var txtLastName: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtPincode: UITextField!
    @IBOutlet weak var txtMobileNo: UITextField!
    @IBOutlet weak var txtAge: UITextField!
    @IBOutlet weak var txtState: UITextField!
    @IBOutlet weak var txtCity: UITextField!
    @IBOutlet weak var txtAddress1: UITextField!
    @IBOutlet weak var txtAddress2: UITextField!
    @IBOutlet weak var btnSubmitAddress: UIButton!
    
    var selectedState: String?
    var selectedCity: String?
    var isSelectingState = true
    let stateList = AddressModel.stateList
    var cityList: [String] = []
    let pickerView = UIPickerView()

    override func viewDidLoad() {
        super.viewDidLoad()
        
        pickerView.delegate = self
        pickerView.dataSource = self
        txtState.delegate = self
        txtCity.delegate = self
        
        txtState.inputView = pickerView
        txtCity.inputView = pickerView


        // Do any additional setup after loading the view.
        txtFirstName.applyBorderStyle()
        txtFirstName.setPadding(left: 10, right: 10)
        
        txtLastName.applyBorderStyle()
        txtLastName.setPadding(left: 10, right: 10)
        
        txtEmail.applyBorderStyle()
        txtEmail.setPadding(left: 10, right: 10)
        
        txtPincode.applyBorderStyle()
        txtPincode.setPadding(left: 10, right: 10)
        
        txtMobileNo.applyBorderStyle()
        txtMobileNo.setPadding(left: 10, right: 10)
        
        txtAge.applyBorderStyle()
        txtAge.setPadding(left: 10, right: 10)
        
        txtState.applyBorderStyle()
        txtState.setPadding(left: 10, right: 10)
        
        txtCity.applyBorderStyle()
        txtCity.setPadding(left: 10, right: 10)
        
        txtAddress1.applyBorderStyle()
        txtAddress1.setPadding(left: 10, right: 10)
        
        txtAddress2.applyBorderStyle()
        txtAddress2.setPadding(left: 10, right: 10)
        
        btnSubmitAddress.applyBorderStyle()
        
        self.title = "Add Address"
        
        if let obj = objAddress {
            self.title = "Edit Address"
            btnSubmitAddress.setTitle("Update", for: .normal)
            txtFirstName.text = obj.strFirstName
            txtLastName.text = obj.strLastName
            txtEmail.text = obj.strEmail
            txtAge.text = "\(obj.intAge)"
            txtState.text = obj.strState
            txtCity.text = obj.strCity
            txtAddress1.text = obj.strAddress1
            txtAddress2.text = obj.strAddress2
            txtPincode.text = "\(obj.intPincode)"
            txtMobileNo.text = "\(obj.intMobile)"
        }

    }
    
    @IBAction func btnSubmitClick(_ sender: Any) {
        let firstName = txtFirstName.text ?? ""
        let lastName = txtLastName.text ?? ""
        let email = txtEmail.text ?? ""
        let mobile = txtMobileNo.text ?? ""
        let age = txtAge.text ?? ""
        let state = txtState.text ?? ""
        let city = txtCity.text ?? ""
        let address1 = txtAddress1.text ?? ""
        let address2 = txtAddress2.text ?? ""
        let pincode = txtPincode.text ?? ""
                
        if firstName.isEmpty {
            UIAlertController.showAlert(title: "Error", message: "Please enter your first name.",viewController: self)
            return
        } else if lastName.isEmpty {
            UIAlertController.showAlert(title: "Error", message: "Please enter your last name.",viewController: self)
            return
        } else if email.isEmpty {
            UIAlertController.showAlert(title: "Error", message: "Please enter your email.",viewController: self)
            return
        } else if !UIAlertController.isValidEmail(txtEmail.text ?? "") {
            UIAlertController.showAlert(
                title: "Invalid Email",
                message: "Please enter a valid email address.",
                viewController: self
            )
            return
        } else if mobile.isEmpty {
            UIAlertController.showAlert(title: "Error", message: "Please enter your mobile number.",viewController: self)
            return
        } else if age.isEmpty {
            UIAlertController.showAlert(title: "Error", message: "Please enter your Age.",viewController: self)
            return
        } else if state.isEmpty {
            UIAlertController.showAlert(title: "Error", message: "Please enter your state.",viewController: self)
            return
        } else if city.isEmpty {
            UIAlertController.showAlert(title: "Error", message: "Please enter your city.",viewController: self)
            return
        } else if address1.isEmpty {
            UIAlertController.showAlert(title: "Error", message: "Please enter address 1.",viewController: self)
            return
        } else if address2.isEmpty {
            UIAlertController.showAlert(title: "Error", message: "Please enter address 2.",viewController: self)
            return
        } else if pincode.isEmpty {
            UIAlertController.showAlert(title: "Error", message: "Please enter your pincode.",viewController: self)
            return
        } else {
            if objAddress != nil{
                objAddress?.strFirstName = txtFirstName.text ?? ""
                objAddress?.strLastName = txtLastName.text ?? ""
                objAddress?.strEmail = txtEmail.text ?? ""
                objAddress?.intAge = Int(txtAge.text ?? "0") ?? 0
                objAddress?.strState = txtState.text ?? ""
                objAddress?.strCity = txtCity.text ?? ""
                objAddress?.strAddress1 = txtAddress1.text ?? ""
                objAddress?.strAddress2 = txtAddress2.text ?? ""
                objAddress?.intPincode = Int(txtPincode.text ?? "0") ?? 0
                objAddress?.intMobile = Int(txtMobileNo.text ?? "0") ?? 0
            } else {
                let address = AddressModel(strFirstName: txtFirstName.text ?? "", strLastName: txtLastName.text ?? "", strEmail: txtEmail.text ?? "", intAge: Int(txtAge.text ?? "0") ?? 0, strState: txtState.text ?? "", strCity: txtCity.text ?? "", strAddress1: txtAddress1.text ?? "", strAddress2: txtAddress2.text ?? "", intPincode: Int(txtPincode.text ?? "0") ?? 0, intMobile: Int(txtMobileNo.text ?? "0") ?? 0)
                
                arrAddressList.append(address)
            }
        }
        self.navigationController?.popViewController(animated: true)
    }
}
