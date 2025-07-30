//
//  ContactViewController+UITextFieldDelegate.swift
//  EcommerceApp
//
//  Created by Zeel Shah on 14/07/25.
//

import UIKit

class ContactViewController_UITextFieldDelegate: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
}

extension ContactUsViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        switch textField {
        case txtName where textField.returnKeyType == .next:
            txtName.resignFirstResponder()
            txtEmail.becomeFirstResponder()
            
        case txtEmail:
            txtEmail.resignFirstResponder()
            txtMessage.becomeFirstResponder()
            
        case txtMessage where textField.returnKeyType == .done:
            txtMessage.resignFirstResponder()
            
        default:
            textField.resignFirstResponder()
        }
        return true
    }
}

extension ContactUsViewController: UITextViewDelegate {
    func textViewDidBeginEditing(_ textView: UITextView) {
        if textView.text == placeHolder {
            textView.text = ""
            textView.textColor = .black
        }
    }
    func textViewDidEndEditing(_ textView: UITextView) {
        if textView.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            textView.text = placeHolder
            textView.textColor = .lightGray
        }
    }
}
