//
//  RegisterViewController.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 10/07/25.
//

import UIKit
import CoreData

class RegisterViewController: UIViewController {

    
    @IBOutlet weak var imgUser: UIImageView!
    @IBOutlet weak var txtEmail: UITextField!
    @IBOutlet weak var txtUsername: UITextField!
    @IBOutlet weak var dateView: UIView!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var txtPassword: UITextField!
    @IBOutlet weak var btnSelectDate: UIButton!
    @IBOutlet weak var txtConfirmPassword: UITextField!
    @IBOutlet weak var btnSubmit: UIButton!
    
    var objProfile: PageType = .Register
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        
        if objProfile == .EditProfile {
            self.title = "Edit Profile"
            btnSubmit.setTitle("Update", for: .normal)
        } else {
            self.title = "Register"
            btnSubmit.setTitle("Register", for: .normal)
        }

        self.navigationController?.navigationBar.isHidden = false
        
        txtUsername.applyBorderStyle()
        txtEmail.applyBorderStyle()
        txtPassword.applyBorderStyle()
        txtConfirmPassword.applyBorderStyle()
        dateView.applyBorderStyle()
        
        btnSubmit.applyBorderStyle()
        
        txtUsername.setPadding(left: 10, right: 10)
        txtEmail.setPadding(left: 10, right: 10)
        txtPassword.setPadding(left: 10, right: 10)
        txtConfirmPassword.setPadding(left: 10, right: 10)
        // Do any additional setup after loading the view.
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(imageTap))
        imgUser.addGestureRecognizer(tapGesture)
    }
    
    @objc func imageTap() {
        let pickerController = UIImagePickerController()
        pickerController.delegate = self
        pickerController.allowsEditing = true
        present(pickerController, animated: true)
    }
    
    @IBAction func btnSubmitClick(_ sender: Any) {
        
        let username = txtUsername.text ?? ""
        let email = txtEmail.text ?? ""
        let password = txtPassword.text ?? ""
        let confirmPassword = txtConfirmPassword.text ?? ""
        let dob = lblDate.text ?? ""
        
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        let context = appDelegate.persistentContainer.viewContext
              
        let user = NSEntityDescription.insertNewObject(forEntityName: "User", into: context)
            
        user.setValue(username, forKey: "username")
        user.setValue(email, forKey: "email")
        user.setValue(password, forKey: "password")
        user.setValue(lblDate.text ?? "", forKey: "dob")
              
        // Convert UIImage to Data
        if let image = imgUser.image, let imageData = image.jpegData(compressionQuality: 0.8) {
            user.setValue(imageData, forKey: "profileImage")
        }
              
        do {
            try context.save()
            print("✅ User registered successfully with image.")
        } catch {
            print("❌ Failed to save user: \(error.localizedDescription)")
        }
        
        if username.isEmpty  {
            UIAlertController.showAlert(title: "User Name is Missing", message: "Please enter your username", viewController: self)
        } else if email.isEmpty{
            UIAlertController.showAlert(title: "Email is Missing", message: "Please enter your email", viewController: self)
        } else if !UIAlertController.isValidEmail(txtEmail.text ?? "") {
            UIAlertController.showAlert(
                title: "Invalid Email",
                message: "Please enter a valid email address.",
                viewController: self
            )
            return
        } else if dob.isEmpty{
            UIAlertController.showAlert(title: "Date of birth is Missing", message: "Please select your date of birth", viewController: self)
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
        } else if confirmPassword.isEmpty{
            UIAlertController.showAlert(title: "Confirm Password is Missing", message: "Please enter your confirmpassword", viewController: self)
        } else {
            if confirmPassword != password{
                UIAlertController.showAlert(title: "Password is not Matching", message: "Password and Confirm Password is different", viewController: self)
            } else {
                self.navigationController?.navigationBar.isHidden = true
                        
                let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
                if let pvc = storyboard.instantiateViewController(withIdentifier: "ProductViewController") as? ProductViewController {
                    self.navigationController?.pushViewController(pvc, animated: true)
                }
            }
        }
    }
    
    @IBAction func btnSelectDateClick(_ sender: Any) {
        
        lblDate.textColor = .black
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.maximumDate = Date()
        datePicker.preferredDatePickerStyle = .wheels
        let alert = UIAlertController(title: "Select Date of Birth", message: "\n\n\n\n\n\n\n\n\n", preferredStyle: .actionSheet)
        alert.isModalInPresentation = true
        datePicker.frame = CGRect(x: 0, y: 30, width: alert.view.bounds.width - 20, height: 200)
        alert.view.addSubview(datePicker)
        let ok = UIAlertAction(title: "Done", style: .default) { _ in
            let formatter = DateFormatter()
            formatter.dateFormat = "dd-MM-yyyy"
            self.lblDate.text = formatter.string(from: datePicker.date)
        }
        let cancel = UIAlertAction(title: "Cancel", style: .cancel, handler: nil)
        alert.addAction(ok)
        alert.addAction(cancel)
        self.present(alert, animated: true, completion: nil)
    }
    
    func isValidDOB(_ dobString: String) -> Bool {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        
        guard let dobDate = formatter.date(from: dobString) else {
            return false
        }
        let calendar = Calendar.current
        let now = Date()
        let ageComponents = calendar.dateComponents([.year], from: dobDate, to: now)
        
        if let age = ageComponents.year {
            return age >= 18
        }
        return false
    }
}
