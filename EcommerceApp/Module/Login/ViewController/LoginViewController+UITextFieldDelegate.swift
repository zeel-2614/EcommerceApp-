//
//  LoginViewController+UITextFieldDelegate.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 10/07/25.
//

import UIKit

class LoginViewController_UITextFieldDelegate: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }

}

extension LoginViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case txtEmail where textField.returnKeyType == .next:
            txtEmail.resignFirstResponder()
            txtPassword.becomeFirstResponder()
            
        case txtPassword:
            txtPassword.resignFirstResponder()
            
        default:
            textField.resignFirstResponder()
        }
        
        return true
    }
}
