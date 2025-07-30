//
//  LoginViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 10/07/25.
//

import UIKit

class LoginViewController: UIViewController {

    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var btnLogIn: UIButton!
    @IBOutlet weak var btnRegister: UIButton!
    @IBOutlet weak var btnForgetPassword: UIButton!
    override func viewDidLoad() {
       
        super.viewDidLoad()
        
        self.navigationItem.hidesBackButton = true
        
        self.title = "Log in"
        self.navigationController?.navigationBar.isHidden = false
        
        txtEmail.applyBorderStyle()
        txtPassword.applyBorderStyle()
        
        btnLogIn.applyBorderStyle()
        
        txtEmail.setPadding(left: 10, right: 10)
        txtPassword.setPadding(left: 10, right: 10)

        // Do any additional setup after loading the view.
    }
    
    func setTextfieldPadding (textField: [UITextField]) {
        for item in textField {
            item.setPadding(left: 10, right: 10)
        }
    }

    @IBAction func btnLoginClick(_ sender: Any) {
        
        let email = txtEmail.text ?? ""
        let password = txtPassword.text ?? ""
        if email.isEmpty && password.isEmpty {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your email and password.", viewController: self)
        } else if email.isEmpty{
            UIAlertController.showAlert(title: "Email Is Missing", message: "Please enter your email", viewController: self)
        } else  if !UIAlertController.isValidEmail(txtEmail.text ?? "") {
            UIAlertController.showAlert(
                title: "Invalid Email",
                message: "Please enter a valid email address.",
                viewController: self
            )
            return
        } else if password.isEmpty{
            UIAlertController.showAlert(title: "Password is Missing", message: "Please enter your password", viewController: self)
        } else if !UIAlertController.isValidPassword(txtPassword.text ?? "") {
            UIAlertController.showAlert(
                title: "Invalid Password",
                message: """
                        Password must be at least 8 characters long, 
                        contain at least 1 uppercase letter, 
                        1 lowercase letter, 1 number, and 1 special character.
                        """,
                viewController: self
            )
            return
        } else {
            KeychainHelper.save(key: "LoginStatus", value: "true")
            let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
            if let pvc = storyboard.instantiateViewController(withIdentifier: "ProductViewController") as? ProductViewController {
                self.navigationController?.pushViewController(pvc, animated: true)
            }
        }
    }
    
    @IBAction func btnRegister(_ sender: Any) {
        
        self.navigationController?.navigationBar.isHidden = true
        let storyboard = UIStoryboard(name: "UserStoryboard", bundle: nil)
            if let rvc = storyboard.instantiateViewController(withIdentifier: "RegisterViewController") as? RegisterViewController {
                self.navigationController?.pushViewController(rvc, animated: true)
        }
    }
    @IBAction func btnForgetPasswordClick(_ sender: Any) {
        let alert = UIAlertController(title: "Forgot Password", message: "Enter your email to reset your password", preferredStyle: .alert)
        /// 2. Add textfield
        alert.addTextField { textField in
            textField.placeholder = "Enter your email"
            textField.keyboardType = .emailAddress
        }
                    
        /// 3. Submit action
        let submitAction = UIAlertAction(title: "Submit", style: .default) { _ in
            if let email = alert.textFields?.first?.text {
                print("Submitted email: \(email)")
                if !UIAlertController.isValidEmail(email) {
                    UIAlertController.showAlert(
                    title: "Invalid Email",
                    message: "Please enter a valid email address.",
                    viewController: self
                    )
                    return
                }
                        
            }
        }
        /// 4. Cancel action with red color
        let cancelAction = UIAlertAction(title: "Cancel", style: .destructive, handler: nil)
        /// 5. Add actions to alert
        alert.addAction(submitAction)
        alert.addAction(cancelAction)
        /// 6. Present alert
        present(alert, animated: true, completion: nil)
    }
}

