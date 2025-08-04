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
    var placeholderText = "Date of Birth"
    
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
        
        let name = txtUsername.text ?? ""
        let email = txtEmail.text ?? ""
        let password = txtPassword.text ?? ""
        let confirmPassword = txtConfirmPassword.text ?? ""
        let dob = lblDate.text ?? ""
        
        // MARK: - Validation First
        if name.isEmpty && email.isEmpty && dob.isEmpty && password.isEmpty && confirmPassword.isEmpty {
            UIAlertController.showAlert(
                title: "Missing Info",
                message: "Please fill all required fields!",
                viewController: self
            )
            return
        }
        
        if name.isEmpty {
            UIAlertController.showAlert(title: "Name Missing", message: "Please Enter Your Name", viewController: self)
            return
        }
        
        if email.isEmpty {
            UIAlertController.showAlert(title: "Email Missing", message: "Please Enter Your Email", viewController: self)
            return
        }
        
        if !UIAlertController.isValidEmail(email) {
            UIAlertController.showAlert(title: "Invalid Email", message: "Please enter a valid email address.", viewController: self)
            return
        }
        
        if dob.isEmpty {
            UIAlertController.showAlert(title: "DOB Missing", message: "Please Select Your Date of Birth", viewController: self)
            return
        }
        
        if password.isEmpty {
            UIAlertController.showAlert(title: "Password Missing", message: "Please Set Your Password", viewController: self)
            return
        }
        
        if !UIAlertController.isValidPassword(password) {
            UIAlertController.showAlert(
                title: "Invalid Password",
                message: "Password must be at least 8 characters, contain uppercase, lowercase, number, and symbol.",
                viewController: self
            )
            return
        }
        
        if password != confirmPassword {
            UIAlertController.showAlert(
                title: "Passwords Don't Match",
                message: "Password and Confirm Password must be the same.",
                viewController: self
            )
            return
        }
        
        guard let appDelegate = UIApplication.shared.delegate as? AppDelegate else { return }
        let context = appDelegate.persistentContainer.viewContext
        
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "User")
        fetchRequest.predicate = NSPredicate(format: "email == %@", email)
        
        do {
            let existingUsers = try context.fetch(fetchRequest)
            if !existingUsers.isEmpty {
                UIAlertController.showAlert(title: "Email Exists", message: "This email is already registered.", viewController: self)
                return
            }
        } catch {
            print(" Error checking existing email: \(error)")
        }
        
        let user = NSEntityDescription.insertNewObject(forEntityName: "User", into: context)
        user.setValue(name, forKey: "username")
        user.setValue(email, forKey: "email")
        user.setValue(password, forKey: "password")
        user.setValue(dob, forKey: "dob")
        
        if let image = imgUser.image, let imageData = image.jpegData(compressionQuality: 0.8) {
            user.setValue(imageData, forKey: "profileImage")
        }
        
        do {
            try context.save()
            print("User registered successfully.")
        }
        catch {
            print("Failed to save user: \(error.localizedDescription)")
            UIAlertController.showAlert(title: "Error", message: "Something went wrong while saving.", viewController: self)
        }
        
        let storyboard = UIStoryboard(name: "ProductStoryboard", bundle: nil)
        if let registervc = storyboard.instantiateViewController(withIdentifier: "ProductViewController") as? ProductViewController {
            self.navigationController?.pushViewController(registervc, animated: true)
        }

    }
    
    @IBAction func btnSelectDateClick(_ sender: Any) {
        
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.maximumDate = Date()
        datePicker.preferredDatePickerStyle = .wheels
        
        let alert = UIAlertController(
            title: "Select Date of Birth",
            message: "\n\n\n\n\n\n\n\n\n",
            preferredStyle: .actionSheet
        )
        alert.isModalInPresentation = true
        
        datePicker.frame = CGRect(
            x: 0,
            y: 30,
            width: alert.view.bounds.width - 20,
            height: 200
        )
        alert.view.addSubview(datePicker)
        
        let ok = UIAlertAction(title: "Done", style: .default) { _ in
            let formatter = DateFormatter()
            formatter.dateFormat = "dd-MM-yyyy"
            self.lblDate.text = formatter.string(from: datePicker.date)
            self.lblDate.textColor = .black
        }
        
        let cancel = UIAlertAction(title: "Cancel", style: .cancel) { _ in
            if self.lblDate.text == self.placeholderText {
                self.lblDate.textColor = .lightGray
            }
        }
        
        alert.addAction(ok)
        alert.addAction(cancel)
        
        self.present(alert, animated: true, completion: nil)
    }
    
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == placeholderText {
            textView.text = ""
            textView.textColor = .black
        }
    }
    
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        {
            textView.text = placeholderText
            textView.textColor = .systemGray5
        }
    }
}
