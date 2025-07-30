//
//  RegisterViewController+UITextFieldDelegate.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 10/07/25.
//

import UIKit

class RegisterViewController_UITextFieldDelegate: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
}

extension RegisterViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case txtUsername where textField.returnKeyType == .next:
            txtUsername.resignFirstResponder()
            txtEmail.becomeFirstResponder()
            
        case txtEmail:
            txtEmail.resignFirstResponder()
            txtPassword.becomeFirstResponder()
            
        case txtPassword:
            txtPassword.resignFirstResponder()
            txtConfirmPassword.becomeFirstResponder()
            
        case txtConfirmPassword where textField.returnKeyType == .done:
            txtConfirmPassword.resignFirstResponder()
            
        default:
            textField.resignFirstResponder()
        }
        
        return true
    }
}

extension RegisterViewController: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        imgUser.image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage
        dismiss(animated: true)
    }
}
