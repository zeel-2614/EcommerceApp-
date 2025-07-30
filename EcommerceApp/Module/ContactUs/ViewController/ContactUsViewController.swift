//
//  ContactUsViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 11/07/25.
//

import UIKit

class ContactUsViewController: UIViewController {

    @IBOutlet weak var txtMessage: UITextView!
    @IBOutlet weak var btnSubmit: UIButton!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtName: UITextField!
    
    let placeHolder = "Enter your message here..."

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Contact Us"
        self.navigationController?.navigationBar.isHidden = false
        
        txtName.applyBorderStyle()
        txtEmail.applyBorderStyle()
        txtMessage.applyBorderStyle()
        
        btnSubmit.applyBorderStyle()
        
        txtName.setPadding(left: 10, right: 10)
        txtEmail.setPadding(left: 10, right: 10)
        
        txtMessage.text = placeHolder
        txtMessage.textColor = .lightGray
        txtMessage.textContainerInset = UIEdgeInsets(top: 8, left: 5, bottom: 8, right: 10)


        // Do any additional setup after loading the view.
    }
    
    @IBAction func btnSubmitClick(_ sender: Any) {
        let name = txtName.text ?? ""
        let email = txtEmail.text ?? ""
        let message = txtMessage.text ?? ""
               
        if name.isEmpty {
            UIAlertController.showAlert(title: "Message Info", message: "Please enter your name", viewController: self)
        } else if email.isEmpty {
            UIAlertController.showAlert(title: "Message Info", message: "Please enter your email", viewController: self)
        } else if message.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter the message", viewController: self)
        } else {
            UIAlertController.showAlert(title: "Message Received", message: "We will update you", viewController: self)
        }
               
    }
}
