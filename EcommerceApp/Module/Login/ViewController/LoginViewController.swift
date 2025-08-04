//
//  LoginViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 10/07/25.
//

import UIKit
import CoreData

class LoginViewController: UIViewController {

    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var btnLogIn: UIButton!
    @IBOutlet weak var btnRegister: UIButton!
    @IBOutlet weak var btnForgetPassword: UIButton!
    
    let keychain = KeychainHelper()
    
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
        
        if txtEmail.text == "" && txtPassword.text == "" {
            UIAlertController.showAlert(title: "Missing Info", message: "Please enter your email and password.", viewController: self)
        }
        
        
        let email = txtEmail.text ?? ""
        let password = txtPassword.text ?? ""
        
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        let context = appDelegate.persistentContainer.viewContext

        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "User")
        fetchRequest.predicate = NSPredicate(format: "email == %@ AND password == %@", email, password)

        do {
               let users = try context.fetch(fetchRequest)
            print("")

               if users.count > 0 {
                   print("Login successful")
                   KeychainHelper.save(key: "LoginStatus", value: "true")

                   let storyboard = UIStoryboard(
                       name: "ProductStoryboard",
                       bundle: nil
                   )
                   if let vc = storyboard.instantiateViewController(
                       withIdentifier: "ProductViewController"
                   ) as? ProductViewController {
                       self.navigationController?.pushViewController(
                           vc,
                           animated: true
                       )
                   }
               }
            else {
                   UIAlertController.showAlert(title: "Error", message: "Invalid Email or Password", viewController: self)
               }
           }
        catch {
               print("Fetch failed: \(error.localizedDescription)")
               UIAlertController.showAlert(title: "Error", message: "Something went wrong.", viewController: self)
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

